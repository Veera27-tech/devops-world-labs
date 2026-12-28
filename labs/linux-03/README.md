# Users, groups and sudo

Teams share servers, so access is managed with **groups**. `sudo` lets a user run chosen commands as root. Rules live in `/etc/sudoers.d/`, and every file there must be valid, because a broken file can lock everyone out of sudo. `visudo -cf file` checks one before you rely on it.

A **setgid** folder (the `2` in `2770`) makes new files inside it belong to the folder's group, which is how shared team folders work.

## Your tasks
1. Create a group `devops`, and a user `deploy` with a home folder and the shell `/bin/bash`, who is in `devops`.
2. Let members of `devops` run exactly `/usr/bin/apt-get update` as root without a password, and nothing else. Put the rule in `/etc/sudoers.d/devops` with permissions `440`.
3. A former team member's account `olduser` still works. Lock it.
4. Create the shared folder `/srv/team`, owned by group `devops`, with permissions `2770`.

## Check your work
Run `lab check`. Stuck? Run `lab hint`.

## Learn more
- https://manpages.ubuntu.com/manpages/noble/man5/sudoers.5.html
