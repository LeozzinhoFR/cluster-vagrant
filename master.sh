#!/bin/bash
set -e

# Pega o IP real da interface de rede (geralmente eth0 no Hyper-V)
# O comando hostname -I retorna todos os IPs, pegamos o primeiro ($1)
ADVERTISE_ADDR=$(hostname -I | awk '{print $1}')

echo "Detectado IP da maquina: $ADVERTISE_ADDR"

# Inicia o Swarm usando o IP real detectado
sudo docker swarm init --advertise-addr $ADVERTISE_ADDR


sudo docker swarm join-token worker | grep docker > /vagrant/worker.sh

echo "Cluster iniciado e token salvo em /vagrant/worker.sh"