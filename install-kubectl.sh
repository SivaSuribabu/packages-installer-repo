#!/bin/bash
set -e

echo "Installing kubectl..."

curl -fsSL https://dl.k8s.io/release/$(curl -fsSL https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl -o kubectl

chmod +x kubectl
sudo mv kubectl /usr/local/bin/

kubectl version --client
