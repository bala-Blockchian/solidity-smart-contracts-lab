// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract NameRegistry {
    string private userName;

    // Function to set the name
    function setUserName(string memory _name) public {
        userName = _name;
    }

    // Function to get the name
    function getUserName() public view returns (string memory) {
        return userName;
    }
}