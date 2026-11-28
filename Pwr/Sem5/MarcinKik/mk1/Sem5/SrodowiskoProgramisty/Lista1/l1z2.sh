#!/bin/bash
export LC_ALL=C
find "$1" -type f -print0 |
while IFS= read -r -d '' file; do
    tr -s '[:space:]' '\n' < "$file"
    printf '\n'
done |
grep -v '^$' |
sort |
uniq -c |
sed -E 's/^[[:space:]]*//'
