#!/bin/bash
export LC_ALL=C
find "$1" -type f | sort | while IFS= read -r file; do
    lineno=0
    while IFS= read -r line || [ -n "$line" ]; do
        lineno=$((lineno + 1))
        printf '%s\n' "$line" |
            tr -s '[:space:]' '\n' |
            grep -v '^$' |
            sort |
            uniq -c |
            while read -r count word; do
                if [ "$count" -gt 1 ]; then
                    printf '%s\t%s:%s:%s\n' "$word" "$file" "$lineno" "$line"
                fi
            done
    done < "$file"
done |
sort -s -t $'\t' -k1,1 |
while IFS=$'\t' read -r word rest; do
    if [ "$word" != "$prev" ]; then
        echo "${word}:"
        prev=$word
    fi
    printf '%s\n' "$rest"
done
