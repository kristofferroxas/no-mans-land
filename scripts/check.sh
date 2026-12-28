#!/usr/bin/env bash
# House-style and consistency checks, run at every update: scripts/check.sh
# Never looks inside player/, dm/villain/ or dm/secret.md.
cd "$(dirname "$0")/.." || exit 1
status=0
files=$(find . -name '*.md' -not -path './.git/*' -not -path './player/*' -not -path './dm/villain/*' \
  -not -path '*/archive/*' -not -name 'secret.md' | sort)
# Module files name the files they create when switched on, so their pointers are not checked.
pfiles=$(echo "$files" | grep -v '^./modules/')

echo "== Em dashes (house style: none)"
if grep -n '—' $files; then status=1; else echo "none"; fi

echo "== Pointers to files that do not exist"
missing=0
for f in $pfiles; do
  grep -o '`[A-Za-z0-9_./-]*\.\(md\|sh\|py\|html\|json\)`' "$f" | tr -d '`' | sort -u | while read -r p; do
    case "$p" in */*) ;; *) continue;; esac
    case "$p" in *YYYY*|*/x.md) continue;; esac
    [ -e "$p" ] || [ -e "canon/$p" ] || [ -e "$(dirname "$f")/$p" ] || echo "$f: $p"
  done
done | tee /tmp/check_missing.$$ 
[ -s /tmp/check_missing.$$ ] && status=1 || echo "none"; rm -f /tmp/check_missing.$$

echo "== Files over 500 lines (split by subject; move old history to archive/)"
over=$(for f in $files; do n=$(wc -l < "$f"); [ "$n" -gt 500 ] && echo "$f: $n lines"; done)
if [ -n "$over" ]; then echo "$over"; status=1; else echo "none"; fi

echo "== state/current.md length (keep under about 60 lines)"
n=$(wc -l < state/current.md); echo "$n lines"; [ "$n" -gt 60 ] && status=1

exit $status
