#!/usr/bin/env bash
# Creates a git history where a FAKE key is committed and later removed (Lab 3).
set -e
git init -q -b main 2>/dev/null || git init -q
git config user.email "student@example.com"; git config user.name "Student"
git add -A -- . ':!app.py'; git commit -qm "Initial project files"
A="ghp_Z9y8X7w6V5u4T3s2"; B="R1q0P9o8N7m6L5k4J3i2"
printf '# fake key for training only\nTOKEN = "%s%s"\n' "$A" "$B" > config.py
git add config.py; git commit -qm "Add config"
git rm -q config.py; git commit -qm "Remove config (key deleted from latest version)"
git add app.py; git commit -qm "Add app"
echo "History created. Run: git log --oneline"
