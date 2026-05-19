const { buildModule } = require("@nomicfoundation/hardhat-ignition/modules");

module.exports = buildModule("ERC20Module", (m) => {
  const token = m.contract("ERC20Token", [
    "ola",        // Token name
    "OLA",            // Token symbol
    18,               // Decimals
    "1000000000000000000000000", // Total supply (1 million tokens with 18 decimals)
  ]);

  return { token };
});
