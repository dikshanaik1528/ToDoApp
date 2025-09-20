// scripts/deploy.js

const hre = require("hardhat");

async function main() {
  // Get the contract factory
  const TodoApp = await hre.ethers.getContractFactory("TodoApp");

  // Deploy the contract
  const todoApp = await TodoApp.deploy();

  // Wait until deployment is complete
  await todoApp.waitForDeployment();

  console.log("✅ TodoApp deployed to:", await todoApp.getAddress());
}

// Run the script
main()
  .then(() => process.exit(0))
  .catch((error) => {
    console.error("❌ Deployment failed:", error);
    process.exit(1);
  });
