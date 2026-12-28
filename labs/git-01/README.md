# Your first repository

Git records snapshots of a folder, called **commits**. You choose what goes into the next commit by **staging** it with `git add`, then save it with `git commit`. A `.gitignore` file lists things Git should never track, such as log files and files with secrets.

Every commit stores an author name and email, so set them before your first commit.

## Your tasks
Work in `~/labs/git-01/project`.
1. Turn the folder into a Git repository whose branch is called `main`.
2. Set your name and email for this repository.
3. Add a `.gitignore` that ignores all `.log` files and the `.env` file.
4. Commit everything else with the message `Initial commit`.
5. Change `app.py` so it prints `Hello, DevOps World`, and commit that with the message `Add greeting`.

When you finish, `git status` should say there is nothing to commit.

## Check your work
Run `lab check`. Stuck? Run `lab hint`.

## Learn more
- https://git-scm.com/book/en/v2/Git-Basics-Getting-a-Git-Repository
