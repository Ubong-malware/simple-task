# Instructions for Claude

1. At the start of every session, read `doc.md` before exploring code.
2. Deliver changes as patch files (one per commit); the user applies them with `git apply` and commits from their own account. Don't push.
3. No GitHub Actions workflows in this repo.
4. On "wrap up": update `doc.md` (date, status, file map, decisions, one session-log line, keep last 5).
