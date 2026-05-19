const { buildModule } = require("@nomicfoundation/hardhat-ignition/modules");

module.exports = buildModule("EventModule", (m) => {
  const eventManager = m.contract("EventManager", []);

  return { eventManager };
});
