# Find a bug with git bisect

A test passed a month ago and fails now, with 40 commits in between. `git bisect` finds the commit that broke it by binary search: you mark one good and one bad commit, and Git checks out the middle for you to test, halving the range each time. `git bisect run <command>` does the testing for you, using the command's exit code.

## Your tasks
Work in `~/labs/git-05/calc`. The script `./test.sh` passes (exit 0) when `calc.sh` adds correctly. It passed on the first commit and fails now.
1. Use `git bisect` to find the first commit where `./test.sh` fails.
2. Write that commit's full hash to `~/labs/git-05/bad-commit.txt` (outside the repo).
3. End the bisect so the repository is back on `main`.

## Check your work
Run `lab check`. Stuck? Run `lab hint`.

## Learn more
- https://git-scm.com/docs/git-bisect
