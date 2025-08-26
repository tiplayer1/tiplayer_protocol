// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// TipLayer Contract - Early Draft
// Purpose: Handle crypto tips, link TipLayer IDs to wallet addresses.

contract TipLayer {
    struct Creator {
        address wallet;
        string tiplayerID;
    }

    mapping(string => Creator) public creators;

    event TipSent(address indexed from, address indexed to, uint256 amount, string tiplayerID);

    function registerCreator(string memory _id) external {
        creators[_id] = Creator(msg.sender, _id);
    }

    function sendTip(string memory _id) external payable {
        require(creators[_id].wallet != address(0), "Creator not registered");
        payable(creators[_id].wallet).transfer(msg.value);
        emit TipSent(msg.sender, creators[_id].wallet, msg.value, _id);
    }
}
