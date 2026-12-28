cd service 2>/dev/null || { no "Folder service exists" "lab reset"; return 0; }
t "The merge is finished" "git add config.yml then git commit" '[ ! -f .git/MERGE_HEAD ]'
t "You are on main" "git switch main" '[ "$(git branch --show-current)" = main ]'
t "No conflict markers are left" "Delete the <<<<<<<, ======= and >>>>>>> lines." '! grep -Eq "^(<<<<<<<|=======|>>>>>>>)" config.yml'
t "config.yml has the right final content" "name: shop-web, port: 8080, replicas: 3" 'diff -q <(printf "name: shop-web\nport: 8080\nreplicas: 3\n") <(git show HEAD:config.yml)'
t "main has a merge commit that includes feature/port" "git merge feature/port" 'm=$(git rev-list --merges -1 HEAD); [ -n "$m" ] && git merge-base --is-ancestor feature/port HEAD'
t "Nothing left to commit" "git status" '[ -z "$(git status --porcelain)" ]'
