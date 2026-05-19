const { buildModule } = require("@nomicfoundation/hardhat-ignition/modules");

module.exports = buildModule("ERC721Module", (m) => {
  const nft = m.contract("ERC721Token", [
    "My NFT",  // Token name
    "MNFT",    // Token symbol
  ]);

  return { nft };
});
