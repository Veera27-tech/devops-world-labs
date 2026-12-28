sudo pkill -f "http[.]server 8080" 2>/dev/null; sleep 1
sudo mkdir -p /srv/www /opt/old-site
echo "Hello from DevOps World" | sudo tee /srv/www/index.html >/dev/null
echo "Old site - should not be running" | sudo tee /opt/old-site/index.html >/dev/null
sudo bash -c 'nohup python3 -m http.server 8080 --directory /opt/old-site >/dev/null 2>&1 & echo $! > /root/.lab-linux-04-pid'
sleep 1
