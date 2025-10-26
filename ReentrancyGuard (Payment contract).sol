// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/security/ReentrancyGuard.sol";

contract Payment is ReentrancyGuard{
    mapping (address => uint) public  balances;

    function deposit() public  payable {
        balances [msg.sender] += msg.value;
    }




    function withdraw() public  nonReentrant{
        uint amt = balances[msg.sender];
        balances[msg.sender] = 0;
        payable (msg.sender).transfer(amt);
        
    }
}  