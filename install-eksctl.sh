#!/bin/bash
set -e

echo "Installing eksctl..."

curl -fsSL https://github.com/weaveworks/eksctl/releases/latest/download/eksctl_Linux_amd64.tar.gz \
| tar -xz

sudo mv eksctl /usr/local/bin/

eksctl version

