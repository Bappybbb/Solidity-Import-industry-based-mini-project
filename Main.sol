// SPDX-License-Identifier:MIT
pragma solidity  ^0.8.20;

import "./Math.sol";      // relative import
//import {Token as MyToken} from "./Token.sol";  // selective import with alias
//import {Token as MyToken} from "./contracts/Token.sol";  // Adjust path
import {Token as MyToken} from "/contracts/Token.sol";  // Remix-specific
contract Main {
    function sum(uint a, uint b) external pure returns (uint) {
        return Math.add(a, b); // using library
    }

    function createtoken() external returns (string memory) {
        MyToken t = new MyToken();
        return t.name();
    }
}
