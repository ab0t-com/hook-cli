#!/usr/bin/env sh
# =============================================================================
# hook installer (public GitHub release)
# Downloads the `hook` binary from this repo and installs it, verifying the
# published sha256 first. POSIX sh · HTTPS only · sha256 mandatory · atomic ·
# keeps the prior binary as `.previous`. No destructive ops.
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/ab0t-com/hook-cli/main/install.sh | sh
#   PREFIX=$HOME/.local sh install.sh
# =============================================================================
set -eu
REPO_RAW="${HOOK_REPO_RAW:-https://raw.githubusercontent.com/ab0t-com/hook-cli/main}"
PREFIX="${PREFIX:-/usr/local}"; BIN_DIR="$PREFIX/bin"; NAME="hook"
say(){ printf '%s\n' "$*"; }; die(){ printf 'install.sh: error: %s\n' "$*" >&2; exit 1; }
os="$(uname -s 2>/dev/null||echo unknown)"; arch="$(uname -m 2>/dev/null||echo unknown)"
case "$os/$arch" in Linux/x86_64) ;; *) die "only linux-amd64 is published today (got $os/$arch); build from source instead";; esac
command -v curl >/dev/null 2>&1 || die "curl is required"
command -v sha256sum >/dev/null 2>&1 || die "sha256sum is required"
tmp="$(mktemp -d "${TMPDIR:-/tmp}/hook-install.XXXXXX")" || die "mktemp failed"
trap 'rm -rf "$tmp"' EXIT INT TERM
say "fetching checksums..."; curl -fsSL "$REPO_RAW/release/checksums.txt" -o "$tmp/checksums.txt" || die "no checksums.txt — refusing unverified install"
say "fetching $NAME..."; curl -fsSL "$REPO_RAW/release/$NAME" -o "$tmp/$NAME" || die "download failed"
( cd "$tmp" && grep " $NAME\$" checksums.txt | sha256sum -c - >/dev/null 2>&1 ) || die "sha256 MISMATCH — aborting"
say "sha256 verified."; chmod 0755 "$tmp/$NAME"; mkdir -p "$BIN_DIR" 2>/dev/null || true
[ -w "$BIN_DIR" ] || die "$BIN_DIR not writable (use sudo, or PREFIX=\$HOME/.local)"
[ -e "$BIN_DIR/$NAME" ] && { mv "$BIN_DIR/$NAME" "$BIN_DIR/$NAME.previous"; say "kept prior binary as $NAME.previous"; }
mv "$tmp/$NAME" "$BIN_DIR/$NAME"
say "installed: $("$BIN_DIR/$NAME" --version)"
say ""; say "next:"; say "  $NAME events       # the verified hook-event catalog"; say "  $NAME help         # full reference"; say "  see llms.txt if you are an AI agent"
