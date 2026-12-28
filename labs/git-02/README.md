# Branches and merging

A **branch** lets you work on a change without touching `main`. When the work is ready, you **merge** it back. With `--no-ff`, Git always makes a merge commit, so the history shows that the feature was built on its own branch. After merging, the branch can be deleted.

## Your tasks
Work in `~/labs/git-02/shop`, which already has a few commits on `main`.
1. Create a branch `feature/login` from `main` and switch to it.
2. Add a file `login.txt` containing `login page`, and commit it.
3. Switch back to `main` and merge `feature/login` with a merge commit (`--no-ff`).
4. Delete the branch `feature/login`.

## Check your work
Run `lab check`. Stuck? Run `lab hint`.

## Learn more
- https://git-scm.com/book/en/v2/Git-Branching-Basic-Branching-and-Merging
