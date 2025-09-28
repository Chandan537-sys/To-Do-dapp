// A simple config for Hardhat v2
require("@nomiclabs/hardhat-waffle");

module.exports = {
  solidity: "0.8.20",
  networks: {
    hardhat: {
      chainId: 1337,
    },
    // You can add Sepolia or other networks here for deployment
  },
};