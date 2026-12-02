#!/usr/bin/env bash
echo "Atualizacao da maquina"
sudo dnf update -y

echo "epel-> adiciona pacotes extras para o dnf"
echo "extra packages enterprise for linux"
echo "wget-> download pelo terminal"
echo "net-tools-> ferramentas de rede"
sudo dnf install -y \
epel-release \
git \
vim \
wget \
curl \
unzip \
net-tools \
python3

echo "Instalacao do Ansible"
sudo dnf install -y ansible

echo "sed-> pesquisar -i->editar /d-> deletar"
sudo sed -i '/127\.0\.1\.1.*control-node/d' /etc/hosts
sudo sed -i '/192.168.1.2 control-node/d' /etc/hosts
sudo sed -i '/192.168.1.3 app01/d' /etc/hosts
sudo sed -i '/192.168.1.4 db01/d' /etc/hosts

echo "configuracao de hosts"
sudo tee -a /etc/hosts > /dev/null <<EOT
192.168.1.2 control-node
192.168.1.3 app01
192.168.1.4 db01
EOT

grep -E 'control-node|app01|db01' /etc/hosts
ansible --version
python3 --version