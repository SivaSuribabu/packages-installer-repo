#!/bin/bash

set -e

echo "🔍 Detecting Linux distribution..."

if [ -f /etc/os-release ]; then
    . /etc/os-release
    OS=$ID
else
    echo "❌ Cannot detect OS"
    exit 1
fi

echo "🧩 OS Detected: $OS"

install_python() {
    echo "📦 Installing Python3 and pip..."
    if [[ "$OS" == "ubuntu" || "$OS" == "debian" ]]; then
        sudo apt update -y
        sudo apt install -y python3 python3-pip
    elif [[ "$OS" == "amzn" || "$OS" == "centos" || "$OS" == "rhel" ]]; then
        sudo yum install -y python3 python3-pip
    else
        echo "❌ Unsupported OS"
        exit 1
    fi
}

install_boto3() {
    echo "🐍 Installing boto3..."
    pip3 install --user --upgrade boto3
}

verify() {
    echo "✅ Verifying installation..."
    python3 --version
    pip3 --version
    python3 - <<EOF
import boto3
print("boto3 version:", boto3.__version__)
EOF
}

install_python
install_boto3
verify

echo "🎉 Python and boto3 installation completed successfully!"