// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract DigitalBank {
    // Tracks how much ETH each address has deposited
    mapping(address => uint) public balances;

    // 'payable' allows this function to receive ETH
    function deposit() public payable {
        require(msg.value > 0, "Cannot deposit 0 ETH");
        balances[msg.sender] += msg.value;
    }

    // 'view' means we are only reading data, not changing it
    function getBankBalance() public view returns (uint) {
        return balances[msg.sender];
    }

    // Withdrawal logic with security checks
    function withdraw(uint _amount) public {
        // Security: Ensure the user actually has the money
        require(balances[msg.sender] >= _amount, "Insufficient balance!");
        
        // Update the state before sending money (Security Best Practice)
        balances[msg.sender] -= _amount;
        
        // 2. Use .call to send ETH
        (bool success, ) = payable(msg.sender).call{value: _amount}("");
        
        // 3. Handle the failure case
        require(success, "Transfer failed.");
    }
}