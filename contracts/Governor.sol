// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Governor {
    struct Proposal {
        uint256 id;
        string description;
        uint256 votesFor;
        uint256 votesAgainst;
        bool executed;
    }
    
    Proposal[] public proposals;
    
    function propose(string calldata desc) external {
        proposals.push(Proposal({
            id: proposals.length,
            description: desc,
            votesFor: 0,
            votesAgainst: 0,
            executed: false
        }));
    }
}
