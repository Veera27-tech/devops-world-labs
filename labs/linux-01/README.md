# Files, folders and permissions

Every file in Linux has an **owner**, a **group** and three sets of permissions: for the owner, for the group and for everyone else. Each set can allow **r**ead, **w**rite and e**x**ecute. In number form, read is 4, write is 2 and execute is 1, so `750` means owner `rwx`, group `r-x`, others nothing.

Services should run as their own user, which owns only the files it needs. In this lab you set that up for a small shop application.

## Your tasks
1. Create the folder `/srv/shop` with three folders inside it: `app`, `logs` and `config`.
2. Create a group called `shop`, and a system user called `shopsvc` in that group that cannot log in (its shell is `/usr/sbin/nologin`).
3. Create the file `/srv/shop/config/db.env` containing the line `DB_HOST=localhost`.
4. Make `shopsvc` and group `shop` the owner of `/srv/shop` and everything inside it.
5. Set permissions: `/srv/shop` and `/srv/shop/config` to `750`, `/srv/shop/config/db.env` to `640` and `/srv/shop/logs` to `770`.

## Check your work
Run `lab check`. Stuck? Run `lab hint`.

## Learn more
- https://manpages.ubuntu.com/manpages/noble/man1/chmod.1.html
- https://manpages.ubuntu.com/manpages/noble/man8/useradd.8.html
