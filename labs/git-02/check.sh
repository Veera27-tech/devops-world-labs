cd shop 2>/dev/null || { no "Folder shop exists" "lab reset"; return 0; }
t "You are on main" "git switch main" '[ "$(git branch --show-current)" = main ]'
t "main has login.txt with \"login page\"" "Commit it on the branch, then merge." '[ "$(git show main:login.txt)" = "login page" ]'
t "main has a merge commit from feature/login" "git merge --no-ff feature/login" 'm=$(git rev-list --merges -1 main); [ -n "$m" ] && git log -1 --format=%s "$m" | grep -q "feature/login"'
t "The branch feature/login is deleted" "git branch -d feature/login" '[ -z "$(git branch --list feature/login)" ]'
t "Nothing left to commit" "git status" '[ -z "$(git status --porcelain)" ]'
