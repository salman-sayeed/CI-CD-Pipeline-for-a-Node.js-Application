#!/bin/bash

set -e

echo "=== STARTING DEPLOYMENT ==="

echo "Installing application dependencies..."
npm install

if ! command -v pm2 &> /dev/null; then
    echo "Installing PM2 globally..."
    npm install -g pm2
fi

echo "Deploying Node.js application with PM2..."
pm2 restart node-app || pm2 start npm --name "node-app" -- start

echo "=== DEPLOYMENT COMPLETED SUCCESSFULLY ==="