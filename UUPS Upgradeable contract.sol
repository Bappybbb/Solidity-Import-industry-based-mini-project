// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// Upgradeable system - UUPS

import "@openzeppelin/contracts-upgradeable/proxy/utils/UUPSUpgradeable.sol";
import "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol";

contract IndustryUpgrade is UUPSUpgradeable, OwnableUpgradeable {
    
    /// @custom:oz-upgrades-unsafe-allow constructor
    constructor() {
        _disableInitializers();  
    }

    function initialize(address owner_) public initializer {
        __Ownable_init(); // OwnableUpgradeable initialization
        __UUPSUpgradeable_init(); // UUPS setup
        _transferOwnership(owner_);  
    }

    function _authorizeUpgrade(address) internal override onlyOwner {}
}
