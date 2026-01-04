#!/bin/sh
set -e

echo "Starting local Hardhat node..."
npx hardhat node > node.log 2>&1 &

# Give node time to start
sleep 5

echo "Compiling contracts..."
npx hardhat compile

echo "Deploying contracts..."
npx hardhat run scripts/deploy.js --network localhost
