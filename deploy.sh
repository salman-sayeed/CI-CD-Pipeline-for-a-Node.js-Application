#!/bin/bash

set -e

echo "=== STARTING DEPLOYMENT ==="

echo "Installing application dependencies..."
npm install

# Skip apt-get on macOS runner to prevent prompt/hanging)
if command -v brew &> /dev/null && ! command -v nginx &> /dev/null; then
    echo "Installing Nginx via Homebrew..."
    brew install nginx
elif ! command -v nginx &> /dev/null && command -v apt-get &> /dev/null; then
    echo "Installing Nginx via apt-get..."
    sudo apt-get update && sudo apt-get install -y nginx
fi

if ! command -v pm2 &> /dev/null; then
    echo "Installing PM2 globally..."
    npm install -g pm2
fi

# 4. Restart or start the application via PM2
echo "Deploying Node.js application with PM2..."
pm2 restart node-app || pm2 start npm --name "node-app" -- start

echo "=== DEPLOYMENT COMPLETED SUCCESSFULLY ==="