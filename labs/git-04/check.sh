cd api 2>/dev/null || { no "Folder api exists" "lab reset"; return 0; }
t "secrets.txt still exists in the folder" "Use git restore --staged, not git rm." '[ -f secrets.txt ]'
t "secrets.txt is not staged or committed" "git restore --staged secrets.txt" '! git ls-files --error-unmatch secrets.txt && ! git cat-file -e HEAD:secrets.txt'
t "secrets.txt is ignored, in a commit \"Ignore secrets\"" "Add it to .gitignore and commit." 'git check-ignore -q secrets.txt && git log --format=%s | grep -qx "Ignore secrets" && git show HEAD:.gitignore | grep -qx secrets.txt'
t "\"Add debug logging\" is still in the history" "Use revert, not reset." 'git log --format=%s | grep -qx "Add debug logging"'
t "A revert commit undoes it" "git revert <hash of Add debug logging>" 'git log --format=%s | grep -qx "Revert \"Add debug logging\""'
t "The debug code and debug.log are gone" "The revert removes them." '! git show HEAD:app.py | grep -q logging && ! git cat-file -e HEAD:debug.log'
t "Later work is kept" "Revert only that one commit." 'git show HEAD:app.py | grep -q "def version" && git show HEAD:app.py | grep -q "def health"'
t "Nothing left to commit" "git status" '[ -z "$(git status --porcelain)" ]'
