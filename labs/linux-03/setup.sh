sudo rm -rf /srv/team /etc/sudoers.d/devops
sudo userdel -r deploy 2>/dev/null; sudo userdel -r olduser 2>/dev/null; sudo groupdel devops 2>/dev/null
sudo useradd -m -s /bin/bash olduser && echo 'olduser:Practice-only-123' | sudo chpasswd
true
