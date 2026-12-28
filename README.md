# DevOps World labs

Hands-on practice labs for DevOps World, on a real Ubuntu machine in GitHub Codespaces.

## Start
1. Click **Code** > **Codespaces** > **Create codespace on main** (or use the button on the DevOps World Labs page).
2. Wait until the terminal says `Ready`. It takes a few minutes the first time.
3. In the terminal:

```
lab list             # all labs
lab start linux-01   # prepare a lab; the tasks are in ~/labs/linux-01/README.md
lab check            # check your work
lab hint             # next hint
lab reset            # start the lab again
```

When every check passes, `lab check` prints a completion code. Paste it on the lab's page in DevOps World.

## Free hours
A personal GitHub account includes some free Codespaces time each month. When you finish, stop or delete the codespace so it does not use up your time: <https://github.com/codespaces>

## Labs
| Track | Beginner | Intermediate | Advanced |
|---|---|---|---|
| Linux | linux-01, linux-02 | linux-03, linux-04 | linux-05 |
| Git | git-01, git-02 | git-03, git-04 | git-05 |
| Docker | docker-01, docker-02 | docker-03, docker-04 | docker-05 |

Each lab folder holds `README.md` (the lesson and tasks), `lab.conf`, `hints.txt`, `check.sh`, and optional `setup.sh`, `reset.sh` and `files/`.
