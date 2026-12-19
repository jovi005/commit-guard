#!/bin/bash
# commit-guard: reject commits with leftover merge conflict markers
FILES=$(git diff --cached --name-only)
FAILED=0

for file in $FILES; do
    if grep -q '^<<<<<<<\|^>>>>>>>\|^=======$' "$file"; then
        echo "Error: Merge conflict markers found in $file"
        FAILED=1
    fi

    if [[ "$(basename "$file")" == ".env" ]]; then
        echo "Error: $file may contain secrets. Don't commit .env files."
        FAILED=1
    fi
done

if [ $FAILED -eq 1 ]; then
    echo "Commit rejected by commit-guard."
    exit 1
fi

echo "✅ commit-guard: all checks passed"
exit 0
