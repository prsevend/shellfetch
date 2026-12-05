#!/bin/sh

set -e

BASE=${1:-${SHELLFETCH_BASE:-https://raw.githubusercontent.com/prsevend/shellfetch/main}}
REPO_NAME=shellfetch
NAME=shellfetch

if [ -d "$HOME/Documents" ]; then
	BIN="$HOME/Documents/bin"
elif [ "$(basename "$HOME")" = "Documents" ]; then
	BIN="$HOME/bin"
else
	BIN="$HOME/Documents/bin"
fi
FILE="$BIN/$NAME"

say() { printf '%s\n' "$1"; }
die() { printf 'install: %s\n' "$1" >&2; exit 1; }

mkdir -p "$BIN" 2>/dev/null || die "cannot create $BIN"

if [ -f "$REPO_NAME" ]; then
	say "installing from ./$REPO_NAME"
	cp "$REPO_NAME" "$FILE" || die "copy failed"
else
	command -v curl >/dev/null 2>&1 || die "curl not found"
	say "downloading $BASE/$REPO_NAME"
	OK=
	if curl -fsSL "$BASE/$REPO_NAME?cb=$(date +%s)" -o "$FILE.tmp" 2>/dev/null; then
		OK=1
	elif curl -fsSL "$BASE/$REPO_NAME" -o "$FILE.tmp" 2>/dev/null; then
		OK=1
	fi
	if [ -z "$OK" ]; then
		rm -f "$FILE.tmp"
		die "download failed - check the repo URL and branch"
	fi
	mv "$FILE.tmp" "$FILE" || die "could not move the download into place"
fi

chmod +x "$FILE" 2>/dev/null || die "chmod failed"

first=$(head -n 1 "$FILE" 2>/dev/null)
case "$first" in
	'#!'*) : ;;
	*) die "that doesn't look like the script (first line: $first)" ;;
esac

say "installed $FILE"

case ":$PATH:" in
	*":$BIN:"*) : ;;
	*)
		say "note: $BIN is not in PATH"
		say "      add: export PATH=\"\$PATH:$BIN\""
		;;
esac

say "run: $NAME"
