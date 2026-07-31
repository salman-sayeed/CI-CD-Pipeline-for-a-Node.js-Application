#!/bin/bash

set -e

echo "=== STARTING DEPLOYMENT ==="

# 1. Install app dependencies
echo "Installing application dependencies..."
npm install

# 2. Ensure PM2 is installed globally
if ! command -v pm2 &> /dev/null; then
    echo "Installing PM2 globally..."
    npm install -g pm2
fi

# 3. Deploy/Restart application using PM2
echo "Deploying Node.js application with PM2..."
pm2 restart node-app || pm2 start npm --name "node-app" -- start

echo "=== DEPLOYMENT COMPLETED SUCCESSFULLY ==="