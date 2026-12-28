sudo rm -rf /backups /srv/data /etc/cron.d/backup /usr/local/bin/backup.sh
sudo mkdir -p /backups /srv/data/orders
for f in a b c; do echo "record $f" | sudo tee /srv/data/$f.txt >/dev/null; done
echo '{"id":1}' | sudo tee /srv/data/orders/1.json >/dev/null
