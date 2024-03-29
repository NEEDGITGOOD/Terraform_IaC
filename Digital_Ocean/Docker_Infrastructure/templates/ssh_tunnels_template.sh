#!/bin/bash
export PATH=$PATH:/usr/bin

# Doing the SSH Tunneling!

## Docker02
echo "Running SSH command...AUTOSSH Version for Docker02"
AUTOSSH_LOGLEVEL=7 autossh -M 0 -o "ServerAliveInterval 30" -o "ServerAliveCountMax 3" -o "StrictHostKeyChecking=no" -f -N -L 2375:/var/run/docker.sock root@${PLACEHOLDER_DOCKER02_IP_PUBLIC_ADDRESS}

## Docker03
echo "Running SSH command...AUTOSSH Version for Docker03"
AUTOSSH_LOGLEVEL=7 autossh -M 0 -o "ServerAliveInterval 30" -o "ServerAliveCountMax 3" -o "StrictHostKeyChecking=no" -f -N -L 2374:/var/run/docker.sock root@${PLACEHOLDER_DOCKER03_IP_PUBLIC_ADDRESS}

# Adding the Environments

## Token!
echo "Getting the Token!"
TOKEN=$(http --verify no POST https://localhost/api/auth Username="admin" Password="CHANGE_ME_portainer" | jq -r ".jwt")
echo $TOKEN

## Docker02
echo "Adding Environment for Docker02..."
http --verify no --form POST https://localhost:9000/api/endpoints "Authorization: Bearer $TOKEN" Name='Docker02' URL='tcp://localhost:2375' EndpointCreationType=1

## Docker03
echo "Adding Environment for Docker03..."
http --verify no --form POST https://localhost/api/endpoints "Authorization: Bearer $TOKEN" Name='Docker03' URL='tcp://localhost:2374' EndpointCreationType=1
