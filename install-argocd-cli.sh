#!/bin/bash
set -e

echo "Installing Argo CD CLI..."

curl -fsSL https://github.com/argoproj/argo-cd/releases/latest/download/argocd-linux-amd64 -o argocd

chmod +x argocd
sudo mv argocd /usr/local/bin/

argocd version --client
