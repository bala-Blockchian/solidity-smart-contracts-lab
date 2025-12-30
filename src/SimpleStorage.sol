// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SimpleStorage {
    // This variable is stored permanently in the blockchain state
    string public myMessage; 

    // This function changes the state (Costs Gas)
    function updateMessage(string memory _newMessage) public {
        myMessage = _newMessage;
    }

    // This function reads the state (Free/No Gas)
    function getMessage() public view returns (string memory) {
        return myMessage;
    }
}