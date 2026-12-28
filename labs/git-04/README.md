# Undo mistakes safely

On a shared branch, never rewrite history that others may have pulled. `git revert` makes a **new** commit that undoes an old one, so history stays intact. Changes that are only staged can be taken back with `git restore --staged`, which leaves the file itself alone.

## Your tasks
Work in `~/labs/git-04/api`.
1. Someone staged `secrets.txt` by mistake. Unstage it without deleting the file.
2. Add `secrets.txt` to `.gitignore` and commit that change with the message `Ignore secrets`.
3. The commit `Add debug logging` broke production. Undo it with `git revert`. The original commit must stay in the history.

## Check your work
Run `lab check`. Stuck? Run `lab hint`.

## Learn more
- https://git-scm.com/docs/git-revert
- https://git-scm.com/docs/git-restore
