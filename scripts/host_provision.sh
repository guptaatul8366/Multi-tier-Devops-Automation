#!/bin/bash
echo "==== HOST PROVISIONING SCRIPT STARTED ===="

USER=vagrant
NODE-IP=192.168.56.21
SSH_DIR="/home/$USER/.ssh"

# Ensure .ssh   directory exists
mkdir -p $SSH_DIR
chown $USER:$USER $SSH_DIR
chmod 700 $SSH_DIR

# Generate SSH key pair if not already present
if [ ! -f "$SSH_DIR/id_rsa" ]; then
    sudo -u $USER ssh-keygen -t rsa -b 4096 -N "" -f "$SSH_DIR/id_rsa"
fi    

# waiting for node to be ready
echo "Waiting for node VM to be ready..."
sleep 30

# Copy public key to node VM for passwordless SSH
echo "Copying SSH public key to node VM..."
 sudo apt-get update -y
sudo apt-get install -y sshpass

sudo -u $USER sshpass -p "vagrant" ssh-copy-id \
    -o StrictHostKeyChecking=no \
    $USER@$NODE-IP

    echo "Passwordless SSH configuration completed."

  # Trigger deployment script on node VM
  sudo -u $USER ssh $USER@$NODE_IP "bash /vagrant/scripts/deploy.sh"

echo "===== Host VM Provisioning Completed ====="  




