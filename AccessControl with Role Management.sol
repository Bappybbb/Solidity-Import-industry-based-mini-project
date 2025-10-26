// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

//Role based access control

import "@openzeppelin/contracts/access/AccessControl.sol";

contract IndustryAccess is AccessControl{
    bytes32 public  constant ADMIN = keccak256("Admin");


    constructor(){
        _grantRole(ADMIN, msg.sender);
    }
}