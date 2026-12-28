S=/usr/local/bin/backup.sh
t "backup.sh exists and is executable" "sudo chmod +x $S" '[ -x '$S' ] && bash -n '$S
# run against a clean /backups with 5 old archives
sudo rm -f /backups/data-*.tar.gz; for i in 1 2 3 4 5; do sudo touch -d "2020-01-0$i" "/backups/data-2020-01-0${i}_000000.tar.gz"; done
sudo "$S" >/dev/null 2>&1; RC=$?
NEW=$(ls -1t /backups/data-*.tar.gz 2>/dev/null | head -1)
t "A run succeeds" "Run sudo $S and read the error." "[ $RC = 0 ]"
t "It creates a dated archive" "Name: data-YYYY-MM-DD_HHMMSS.tar.gz" '[ -n "'"$NEW"'" ] && ! echo "'"$NEW"'" | grep -q 2020-01-0 && basename "'"$NEW"'" | grep -Eq "^data-[0-9]{4}-[0-9]{2}-[0-9]{2}_[0-9]{6}\.tar\.gz$"'
t "The archive holds the files from /srv/data" "Use tar -czf with -C /srv data" 'tar -tzf "'"$NEW"'" | grep -q "orders/1.json"'
t "Only the 3 newest archives are kept" "Delete all but the newest 3 after creating the new one." '[ "$(ls -1 /backups/data-*.tar.gz | wc -l)" = 3 ] && [ ! -e /backups/data-2020-01-01_000000.tar.gz ]'
sudo mv /srv/data /srv/data.lab-hold
ERR=$(sudo "$S" 2>&1 >/dev/null); RC2=$?
sudo mv /srv/data.lab-hold /srv/data
t "Missing /srv/data gives a non-zero exit code" "Check the folder first and exit 1." "[ -x $S ] && [ $RC2 != 0 ]"
ERRN=${#ERR}
t "Missing /srv/data prints an error on stderr" "Use echo ... >&2" "[ -x $S ] && [ $ERRN -gt 0 ]"
t "Runs daily at 02:30 as root" "Line in /etc/cron.d/backup: 30 2 * * * root $S" 'grep -Eq "^\s*30\s+2\s+\*\s+\*\s+\*\s+root\s+/usr/local/bin/backup\.sh\b" /etc/cron.d/backup'
