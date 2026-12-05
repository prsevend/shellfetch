#!/bin/sh

d="${TMPDIR:-/tmp}/.check.$$"
printf 'sh: %s\n' "$0"
printf 'awk: %s\n' "$(command -v awk)"
printf 'sed: %s\n' "$(command -v sed)"
printf 'uname: %s\n' "$(uname -a 2>&1)"
printf 'size: [%s]\n' "$(stty size 2>&1)"
printf 'COLUMNS: [%s]\n' "$COLUMNS"
printf 'TERM: [%s]\n' "$TERM"
printf 'width: [%s]\n' "$(printf '%-6s' ab)"
printf 'ruler:\n'
i=0
while [ "$i" -lt 8 ]; do
	printf '0123456789'
	i=$((i + 1))
done
printf '\n'
printf 'ruler-end\n'
printf 'L|abc\n' > "$d"
printf 'R|@|a@b\n' >> "$d"
printf 'R|OS|iOS 18\n' >> "$d"
awk -F'|' '$1 == "L" { n++; a[n] = substr($0, 3); next } $1 == "R" { m++; l[m] = $2; v[m] = $3; next } END { print "n=" n " m=" m; for (i = 1; i <= n; i++) print "A" i "=[" a[i] "]"; for (j = 1; j <= m; j++) print "B" j "=[" l[j] "] [" v[j] "]" }' "$d"
printf 'awk-exit: %s\n' "$?"
printf 'installed:\n'
sed -n '1,3p' "$HOME/Documents/bin/shellfetch" 2>/dev/null
rm -f "$d"