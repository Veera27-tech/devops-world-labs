# Backup script with rotation

Backups are only useful if they run on their own and do not fill the disk. A good backup script makes a dated archive, deletes the oldest ones, and fails loudly (a non-zero exit code and a message on stderr) when something is wrong, so a scheduler or monitoring tool notices.

`cron` runs commands on a schedule. A file in `/etc/cron.d/` has five time fields (minute, hour, day of month, month, day of week), then the user, then the command.

## Your tasks
1. Write `/usr/local/bin/backup.sh` and make it executable. Each run creates `/backups/data-YYYY-MM-DD_HHMMSS.tar.gz`, an archive of `/srv/data`.
2. After making the archive, the script keeps only the **3 newest** archives in `/backups` and deletes older ones.
3. If `/srv/data` does not exist, the script prints an error to stderr and exits with a non-zero code.
4. Schedule it to run every day at 02:30 as root, in the file `/etc/cron.d/backup`.

## Check your work
Run `lab check`. The check runs your script several times, including once with `/srv/data` missing for a moment.

## Learn more
- https://manpages.ubuntu.com/manpages/noble/man5/crontab.5.html
- https://www.gnu.org/software/bash/manual/bash.html#The-Set-Builtin
