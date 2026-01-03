#!/bin/bash
set -e

echo "Installing AWS CLI v2..."

curl -fsSL https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip -o awscliv2.zip

sudo apt-get install -y unzip
unzip -o awscliv2.zip

sudo ./aws/install

aws --version

