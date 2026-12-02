#!/usr/bin/env bash
echo "==========================="
echo "Atualizacao do sistema"
echo "==========================="
sudo dnf update -y
echo "==========================="
echo "Instalacao de dependencias"
echo "==========================="
sudo dnf install -y \
vim \
wget \
curl \
net-tools \
git \
python3
echo "==========================="
echo "Remove duplicatas"
echo "==========================="
sudo sed -i '/192.168.1.2 control-node/d' /etc/hosts
sudo sed -i '/192.168.1.3 app01/d' /etc/hosts
sudo sed -i '/192.168.1.4 db01/d' /etc/hosts
sudo sed -i '/127\.0\.1\.1.*app01/d' /etc/hosts
echo "==========================="
echo "Adiciona os hosts"
echo "==========================="
sudo tee -a /etc/hosts > /dev/null <<EOT
192.168.1.2 control-node
192.168.1.3 app01
192.168.1.4 db01
EOT

echo "configuracao de chave publica"
sudo tee -a /home/vagrant/.ssh/authorized_keys > /dev/null <<EOT
ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPMxYmyQnhi0FzBA50PzTbP55qVv8Y9hH5Yth0206Hw/ vagrant@control-node
EOT

echo "==========================="
echo "Teste de hosts"
echo "==========================="
grep -E 'control-node|app01|db01' /etc/hosts
echo "==========================="
echo "Versao Python"
echo "==========================="
python3 --version

