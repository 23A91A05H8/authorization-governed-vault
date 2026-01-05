#!/bin/sh
set -e

echo "Starting Hardhat node..."
./node_modules/.bin/hardhat node > node.log 2>&1 &

sleep 5

echo "Compiling contracts..."
./node_modules/.bin/hardhat compile

echo "Deploying contracts..."
./node_modules/.bin/hardhat run scripts/deploy.js --network localhost

tail -f /dev/null
