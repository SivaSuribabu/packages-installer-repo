#!/bin/bash
set -e

echo "Installing Minikube..."

curl -fsSL https://storage.googleapis.com/minikube/releases/latest/minikube-linux-amd64 -o minikube

chmod +x minikube
sudo mv minikube /usr/local/bin/

minikube version

