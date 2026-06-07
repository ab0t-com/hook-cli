# hook — storage & interface spec

The typed contracts this tool reads, writes, and emits. Schema changes bump
the relevant `v` and get a line in this file's changelog. Stability promise:
**`--json` output shapes and the state-dir schemas are interfaces**; breaking
them is a major change.

## 1. The owned dir — `~/.hook/` (override: `$HOOK_HOME`; legacy `$AGENTHOOKS_HOME`)

hook owns one directory, named after the binary (like `skill`→`~/.skills`).
A legacy `~/.agenthooks` is auto-migrated to `~/.hook` once, on first run,
unless an override env is set.

```
~/.hook/
├── config.json              # layered settings (schema §9) — optional
├── hook.log                 # audit log, JSONL (schema §2)
├── actions.d/<harness>.<event>/*   # pipeline trigger files (§7)
└── snapshots/
    ├── index.jsonl          # snapshot index, JSONL (schema §3)
    └── <name>               # raw copies of files taken before each write
```

This tool's own state is append-only: log lines and snapshots are never
rewritten or pruned automatically.

## 2. Audit log line (`hook.log`) — schema v1

```json
{"v":1, "ts":"2026-06-08T12:00:00Z", "version":"<binary version>",
 "verb":"add", "args":"add claude PreToolUse ...", "exit":0, "ms":4}
```

| field | type | meaning |
|---|---|---|
| `v` | int | log schema version (this table = 1) |
| `ts` | RFC3339 UTC | invocation start |
| `version` | string | binary version (git describe) |
| `verb` | string | first non-flag arg ("" for bare status) |
| `args` | string | full argv, space-joined |
| `exit` | int | process exit code |
| `ms` | int | wall duration |

Disable with `HOOK_LOG=0`. Viewer: `hook log [-n N] [--json]`.

## 3. Snapshot index line (`snapshots/index.jsonl`) — schema v1

```json
{"v":1, "ts":"2026-06-08T12:00:00Z",
 "file":".claude_settings.json-20260608-120000.123",
 "target":"/home/u/.claude/settings.json"}
```

`file` is relative to `snapshots/`; `target` is the absolute path the bytes
came from. `hook snapshots restore <file>` writes `file`'s bytes back to
`target` — after first snapshotting `target`'s current content (restores are
undoable).

## 4. Harness config files (what `add`/`rm` write)

All three manageable harnesses share the group shape (Codex deliberately
mirrors Claude; Gemini adds `name`):

```json
{ "hooks": { "<EventName>": [
  { "matcher": "<optional>",
    "hooks": [ { "type": "command", "command": "<sh>", "timeout": <int>,
                 "name": "<gemini only>" } ] }
] } }
```

| harness | file (user / --project) | timeout unit |
|---|---|---|
| claude | `~/.claude/settings.json` / `.claude/settings.json` | seconds |
| gemini | `~/.gemini/settings.json` / `.gemini/settings.json` | **milliseconds** |
| codex | `~/.codex/hooks.json` / `.codex/hooks.json` | seconds (+ requires `features.hooks=true` in config.toml) |

Invariants (unit-tested): merge-not-clobber — keys/groups not written by this
tool are byte-preserved; emptied containers are cleaned up; every write is
preceded by a §3 snapshot.

## 5. `--json` output shapes (the agent interface)

- `hook --json` (status) → `[]HarnessStatus`:
  `{harness, display, installed, config_seen, manageable, hooks, wired, actions, event_count, note?}`
- `hook list --json` → `[]Entry`:
  `{harness, scope, event, index, matcher?, type, command, timeout?, name?, file}`
- `hook which <event> --json` → `[]WhichMatch`:
  `{harness, event, kind, detail}` (kind: hook | hook→pipeline | action)
- `hook events --json` → `[]Harness` (the full registry: `Key, Display,
  Manageable, ConfigUser, ConfigProj, TimeoutUnit, Protocol, Explainer,
  Events[]{Name, When, Power, Blockable, Matcher, MatcherValues, Note},
  SharpEdges, SourceOfFact`)
- `hook doctor --json` → `{checked: int, findings: []{level, harness, where, problem, fix?}}`
- `hook test --json` → `[]TestResult`:
  `{harness, event, index, command, exit, duration_ms, stdout, stderr, interpretation}`
- `hook snapshots --json` → `[]Snapshot` (§3 shape)
- `hook log --json` / `hook tail --json` → `[]LogEntry` (§2 shape; tail streams them)
- `hook explain <h> <e> --json` → `{harness, event, when, power, blockable, matcher, note, timeout_unit, protocol, source}`
- `hook suggest --json` → `{log_entries, suggestions: [{reason, action}]}`
- `hook export` → a Bundle (§8); `hook import --json` → `{hooks_added, actions_added, skipped, dry_run}`

Errors: non-zero exit + message on stderr. Read verbs (`list`, `events`,
`doctor`, `log`, `snapshots`) are agent-safe; mutating verbs (`add`, `rm`,
`snapshots restore`, `test` — it EXECUTES commands) are operator verbs.

## 6. Registry semantics

The embedded registry (internal/registry) is the verified June-2026 catalog:
claude=30, gemini=11, codex=10, hermes=19 events (counts pinned by test —
editing the registry without updating the test fails CI on purpose). Matcher
kinds: `none | tool | enum(values) | literal | regex`. Non-manageable
harnesses MUST carry an `Explainer` (also test-pinned): never a fake config
surface, always a why and a where-instead.

## 7. The actions pipeline (envelope v1 + action protocol)

`hook wire <harness> <event>` installs `hook dispatch <harness> <event>` as
the hook command. Dispatch normalizes → runs `actions.d/<harness>.<event>/*`
(executables, lexical order) → translates the verdict.

**Envelope — schema v1** (stdin to every action, identical across harnesses):

```json
{"v":1, "harness":"claude", "event":"PreToolUse",
 "session_id":"...", "cwd":"/repo",
 "tool":{"name":"Bash","input":{"command":"rm -rf /"},"output":""},
 "prompt":"", "raw":{ "...harness-native payload (stdin harnesses only)..." }}
```

Field sources: claude ← env vars (`TOOL_INPUT_*` lower-cased into
`tool.input`); gemini/codex ← stdin JSON (kept verbatim under `raw`).

**Flat env (convenience):** `HOOK_HARNESS HOOK_EVENT HOOK_SESSION_ID HOOK_CWD
HOOK_PROMPT HOOK_TOOL_NAME HOOK_TOOL_COMMAND HOOK_TOOL_FILE`.

**Verdict contract:**

| action does | dispatch delivers |
|---|---|
| exit 0, no stdout | allow (silent) |
| exit 0, stdout JSON | passthrough verbatim (power users) — first wins |
| exit 2 | BLOCK; stderr = reason, translated per harness+event: claude/codex `PreToolUse` → `hookSpecificOutput.permissionDecision=deny`; codex `PermissionRequest` → `decision.behavior=deny`; other claude/codex → `{"decision":"block","reason"}`; gemini → exit 2 + stderr |
| other exit | ignored (broken action ≠ broken agent) |
| >30s | killed (hung action ≠ hung agent) |

First blocking/JSON action wins; later actions don't run. Dispatch fails
open: internal errors, unknown events, unreadable dirs → allow.

## 8. Bundle (export/import) — schema v1

`hook export` emits, `hook import` applies, a portable setup:

```json
{"v":1, "created":"2026-06-08T...Z", "source":"<hostname>",
 "hooks":[ <Entry §5> ... ],
 "actions":[ {"slot":"claude.PreToolUse", "name":"50-guard.sh",
              "mode":493, "content":"<base64 script>"} ]}
```

Import: actions written first (skips existing unless `--force`); hooks re-added
through the registry-validated, snapshot-first Add path; duplicate hooks
skipped (idempotent). Binaries the commands invoke do NOT travel — recipient
must have them. `--dry-run` previews counts, writes nothing.

## 9. config.json — schema v1 (`~/.hook/config.json`)

Layered like the skill CLI: built-in defaults ← config.json ← env. All keys
optional; absent = built-in. `hook config` shows the resolved values + source;
`hook config init` writes the defaults file.

```json
{ "log": true, "action_timeout_sec": 30, "test_timeout_sec": 10 }
```

| key | default | env override | effect |
|---|---|---|---|
| `log` | true | `HOOK_LOG=0` | append to hook.log |
| `action_timeout_sec` | 30 | — | dispatch kills a pipeline action after this (never hang the agent) |
| `test_timeout_sec` | 10 | — | `hook test`'s safety timeout |

## 10. Sinks — emit the dispatch envelope (config.json `sinks`)

After normalizing an event, `dispatch` emits the envelope (§7) to every
matching configured sink — observability that captures every event, even
blocked ones (emitted before actions run). Fail-open and best-effort: a sink
never blocks or breaks the agent.

```json
{ "sinks": [
  { "type": "log", "path": "~/.hook/events.jsonl", "events": ["*ToolUse*"] }
]}
```

| field | meaning |
|---|---|
| `type` | `log` (honored now) · `webhook` (**RESERVED** — held for HOOKCLI-008, the remote ingest contract; a webhook sink is parsed but skipped, never silently "live") |
| `path` | log sink: file the envelope JSONL is appended to (`~/` expanded) |
| `url` | webhook sink: reserved |
| `events` | glob over `<harness>.<event>`; empty or `*` = all |

The local `log` sink ships now (zero contract risk). The first-class
`webhook` sink — config-driven POST with auth/retry/redaction — lands once
the ingest contract is pinned (HOOKCLI-008 → HOOKCLI-007). Interim bridge
for remote today: a normal action that `curl`s its stdin envelope.

## Changelog

- 2026-06-08 — v1: initial spec (log v1, snapshot index v1, json shapes).
- 2026-06-08 — §7: actions pipeline (envelope v1, action protocol, verdict translation).
- 2026-06-08 — §8: bundle v1 (export/import); status/which/explain/suggest/tail json shapes; doctor --fix.
- 2026-06-08 — owned dir renamed ~/.agenthooks → ~/.hook (auto-migrated; $HOOK_HOME); §9 config.json v1 + `hook config`.
- 2026-06-08 — §10 sinks: local `log` sink shipped; `webhook` reserved (HOOKCLI-008).
