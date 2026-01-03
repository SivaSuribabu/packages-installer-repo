#!/bin/bash
set -e

echo "Installing Argo CD server..."

kubectl create namespace argocd || true

kubectl apply -n argocd \
-f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml

kubectl get pods -n argocd

