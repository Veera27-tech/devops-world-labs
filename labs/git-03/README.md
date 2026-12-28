# Resolve a merge conflict

When two branches change the same lines, Git cannot choose for you. The merge stops, and the file shows both versions between `<<<<<<<`, `=======` and `>>>>>>>` markers. You edit the file to the right final content, remove the markers, `git add` it and `git commit` to finish the merge.

## Your tasks
Work in `~/labs/git-03/service`.
1. Merge the branch `feature/port` into `main`. It will conflict in `config.yml`.
2. Resolve it so `config.yml` is exactly:
   ```
   name: shop-web
   port: 8080
   replicas: 3
   ```
   (`name` from `main`, `port` and `replicas` from `feature/port`.)
3. Finish the merge with a commit.

## Check your work
Run `lab check`. Stuck? Run `lab hint`.

## Learn more
- https://git-scm.com/book/en/v2/Git-Branching-Basic-Branching-and-Merging#_basic_merge_conflicts
