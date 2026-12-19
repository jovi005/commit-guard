# commit-guard

A Git pre-commit hook built with Bash that rejects bad commits before they happen.

## Why
In a project involving teamwork, merge conflict markers were accidentally committed twice. commit-guard prevents that issue, as well as preventing secret files like `.env` from being committed.

## What it checks
- Leftover merge conflict markers (`<<<<<<<`, `=======`, `>>>>>>>`)
- `.env` files (may contain API keys and passwords)

## Install
```bash
cp commit-guard.sh /path/to/your-repo/.git/hooks/pre-commit
chmod +x /path/to/your-repo/.git/hooks/pre-commit
```

## Example
![commit-guard blocking a commit with conflict markers](images/block-commit.png)
```
$ git commit -m "update"
Error: Merge conflict markers found in app.js
Commit rejected by commit-guard.
```

## Built with
Bash, Git hooks