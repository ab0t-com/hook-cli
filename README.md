<p align="center">
  <img src="assets/hero.png" alt="hook — Bell the signalman, a coral signal-bell mascot in a cute signal box, ringing a cream capsule-train through a green-lit doorway while holding one at a coral door" width="880">
</p>

<h1 align="center">hook</h1>

<p align="center"><em>one CLI for every agent harness's lifecycle hooks — and a pipeline to automate them</em></p>

---

**hook — manage and automate lifecycle hooks across agent harnesses**

A single static Go binary that knows every hook event in Claude Code (**30**),
Gemini CLI (**11**), Codex CLI (**10**) and Hermes (**19**) — and turns them
into an automation pipeline where you write a trigger once and it runs on all
of them.

```
curl -fsSL https://raw.githubusercontent.com/ab0t-com/hook-cli/main/install.sh | sh
hook setup                                        # shim + PATH + doctor
hook                                              # status: harnesses + what's wired
hook events                                       # the verified catalog
hook wire claude PreToolUse                       # connect an event
hook actions new block-rm --on claude.PreToolUse  # drop a trigger file
```

## The problem it solves

Hooks are the most powerful and worst-documented surface in agent harnesses:
five tools, five schemas, **two different timeout units**, blocking semantics
that differ per event, and official docs that undercount the events. Wiring
one means reading three doc sites and writing raw JSON you can't test.

`hook` makes hooks a first-class, typed, testable surface — and then lets you
**automate** on top of them.

## Two things in one tool

**1. A hooks manager** (like a package manager, for hooks)

- `hook events [harness]` — THE catalog: every event, whether it can block,
  what its matcher means, its powers, its sharp edges, the timeout unit, the
  wire protocol, and the source each fact was verified against.
- `hook add / rm` — registry-**validated before writing**: unknown event →
  rejected with the catalog; `--matcher` on a matcher-less event → rejected;
  a 5-"second" Gemini timeout (it's milliseconds) → warned with the fix.
- `hook doctor` — audits everything configured, including hand-written hooks:
  unit mistakes both directions, dead matchers, unknown events, missing
  binaries, Codex's silent killer (`features.hooks` off → hooks never run).
- `hook test` — runs a configured hook **right now** with a synthetic payload
  and interprets the result the way the harness would. Hooks fail silently in
  production; this is the antidote.

And to **discover** what's there: `hook` (status — which harnesses are
installed and what's wired), `hook which <event>` (what fires on an event),
`hook explain <h> <event>` (teach one event), `hook tail` (watch hooks fire
live, colour-coded), `hook suggest` (usage-driven ideas), `hook export` /
`import` (portable bundles — share a setup across a team).

**2. An automation pipeline** (triggers & actions)

```
hook wire claude PreToolUse                         # connect the event
hook actions new guard --on claude.PreToolUse       # a file = a trigger
```

Drop an executable in `~/.hook/actions.d/<harness>.<event>/` and it runs on
every fire. Each action receives **one normalized JSON envelope** — identical
shape no matter which harness fired — on stdin, plus flat `HOOK_*` env vars.
`exit 2` blocks; `hook` translates that into the harness's native shape
(Claude `permissionDecision`, Codex `decision.behavior`, Gemini exit-2) so
**you write the guard once and it works everywhere**. Share an action across
harnesses by symlinking it into multiple event dirs.

This is the substrate for CI-style policy, audit logging, auto-formatting,
secret-blocking, notifications — any trigger→action automation over agent
behavior. (Sending events to a remote webhook or logging endpoint is a
natural next step — it's just another action, or a forthcoming first-class
sink.)

## Its own home — `~/.hook/`

```
~/.hook/
├── config.json              # layered settings — see `hook config`
├── hook.log                 # JSONL audit log — `hook log`, `hook tail`
├── actions.d/<h>.<event>/*  # your trigger files
└── snapshots/               # every write is undoable — `hook snapshots`
```

`hook config` resolves settings as **defaults ← config.json ← env**
(`log`, `action_timeout_sec`, `test_timeout_sec`). Override the dir with
`$HOOK_HOME`.

## For AI agents

Start at [llms.txt](llms.txt); the runtime-safe surface is `hook agent`
(everything supports `--json`, shapes pinned in [docs/SPEC.md](docs/SPEC.md)).
The event catalog — `hook events --json` — is the thing no one else publishes.

## Safety

Refuses to corrupt: every write snapshots the previous file first
(`hook snapshots restore` undoes any change, itself undoably) · merge-not-
clobber (foreign config untouched, unit-tested) · `--dry-run` on every
mutation · `--project` for repo-local configs · actions that error or hang
**never** block or hang the agent (fail-open, timeout-kill) · JSONL audit log
(`hook log`).

## Honesty over surface area

opencode and pi hooks are TypeScript, not config; OpenClaw's are distributable
packages; Hermes guards its YAML with a consent allowlist. `hook events`
explains each instead of pretending to manage them.

## License

MIT — see [LICENSE](LICENSE).
