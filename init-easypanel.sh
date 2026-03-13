#!/bin/bash
if [[ $EUID -ne 0 ]]; then
  echo "Must be root"
  exit 1
fi
set -e
echo "| Updating system"
apt update && apt upgrade -y
echo "| Installing SSH server"
apt install -y openssh-server
echo "| Setting timezone"
timedatectl set-timezone America/Sao_Paulo || echo "Timezone failed"
echo "| Configuring SSH"
ROOT_PASS=$(tr -dc "A-Za-z0-9" < /dev/urandom | head -c 12)
echo "root:$ROOT_PASS" | chpasswd
sed -i "s/^#\?PermitRootLogin .*/PermitRootLogin yes/" /etc/ssh/sshd_config
sed -i "s/^#\?PasswordAuthentication .*/PasswordAuthentication yes/" /etc/ssh/sshd_config
service ssh restart || systemctl restart ssh || echo "SSH restart failed"
echo "Generated root password: $ROOT_PASS"
echo "| LVM Check"
if command -v lvextend >/dev/null 2>&1; then
  lvextend -l +100%FREE /dev/ubuntu-vg/ubuntu-lv && resize2fs /dev/ubuntu-vg/ubuntu-lv || echo "LVM failed"
else
  echo "No LVM"
fi
df -h /
