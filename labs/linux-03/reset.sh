sudo rm -rf /srv/team /etc/sudoers.d/devops
sudo userdel -r deploy 2>/dev/null; sudo userdel -r olduser 2>/dev/null; sudo groupdel devops 2>/dev/null; true
