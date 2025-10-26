// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/governance/Governor.sol";
import "@openzeppelin/contracts/governance/extensions/GovernorVotes.sol";
import "@openzeppelin/contracts/governance/extensions/GovernorCountingSimple.sol";

contract MyGovernor is Governor, GovernorVotes, GovernorCountingSimple {
    constructor(IVotes _token)
        Governor("MyGovernor")
        GovernorVotes(_token)
    {}

    // --------- REQUIRED OVERRIDES ----------

    // Voting delay: কত block পরে ভোট শুরু হবে (উদাহরণ: 1 block)
    function votingDelay() public pure override returns (uint256) {
        return 1;
    }

    // Voting period: কত block ধরে ভোট চলবে (উদাহরণ: ~1 week)
    function votingPeriod() public pure override returns (uint256) {
        return 45818; // প্রায় ১ সপ্তাহ (Ethereum-এর গড় ১৫ সেকেন্ডে ১ ব্লক ধরে)
    }

    // Quorum: কোনো proposal পাস হওয়ার জন্য ন্যূনতম ভোটের পরিমাণ
    function quorum(uint256) public pure override returns (uint256) {
        return 100e18; // উদাহরণস্বরূপ 100 টোকেন প্রয়োজন
    }

    // Proposal threshold: proposal তুলতে প্রয়োজনীয় ন্যূনতম ভোট
    function proposalThreshold() public pure override returns (uint256) {
        return 0; // 0 মানে যে কেউ proposal তুলতে পারবে
    }

    // Counting method override (needed by Solidity)
    function supportsInterface(bytes4 interfaceId)
        public
        view
        override(Governor, GovernorVotes, GovernorCountingSimple)
        returns (bool)
    {
        return super.supportsInterface(interfaceId);
    }
}
