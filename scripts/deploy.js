const hre = require("hardhat");

async function main() {
  const [deployer] = await hre.ethers.getSigners();

  console.log("Deployer:", deployer.address);
  console.log("Chain ID:", await deployer.getChainId());

  // Deploy AuthorizationManager
  const AuthorizationManager = await hre.ethers.getContractFactory(
    "AuthorizationManager"
  );
  const authManager = await AuthorizationManager.deploy();
  await authManager.deployed();

  console.log("AuthorizationManager:", authManager.address);

  // Deploy SecureVault
  const SecureVault = await hre.ethers.getContractFactory("SecureVault");
  const vault = await SecureVault.deploy(authManager.address);
  await vault.deployed();

  console.log("SecureVault:", vault.address);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
