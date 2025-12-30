
# Foundry Smart Contract Lab

A professional Solidity development environment containing essential smart contracts for beginners. This project was built using **Foundry**, a lightning-fast Ethereum development toolkit.

## Project Overview

This repository contains the source code for three foundational smart contracts designed to teach:

1. **State Management:** How data is stored and retrieved on-chain.
2. **User Identity:** Associating strings (names) with the blockchain state.
3. **Financial Logic:** Handling Ether deposits, withdrawals, and security checks.

---

## Smart Contracts Included

### 1. `NameRegistry.sol`

* **Purpose:** Simple identity mapping.
* **Key Functions:** `setUserName(string)`, `getUserName()`.
* **Concept:** Demonstrates how private variables and public getters/setters work.

### 2. `SimpleStorage.sol`

* **Purpose:** A basic data logger.
* **Key Functions:** `updateMessage(string)`, `getMessage()`.
* **Concept:** Introduces state variables and the difference between "Gas-heavy" write operations and "Free" read operations.

### 3. `DigitalBank.sol`

* **Purpose:** A decentralized savings account.
* **Key Functions:** `deposit()`, `withdraw(uint)`, `getBankBalance()`.
* **Concept:** Teaches `msg.value`, `payable` modifiers, `mapping`, and `require` statements for security.

---

## Instructions for Students

### Browser Development (The Quick Way)

1. Copy the code from any file in the `src/` directory.
2. Open [Remix IDE](https://www.google.com/search?q=https://remix.ethereum.org).
3. Create a new file and paste the code.
4. **Compile:** Go to the "Solidity Compiler" tab and hit "Compile."
5. **Deploy:** Go to "Deploy & Run Transactions," set environment to **"Injected Provider - MetaMask,"** and deploy to the **Sepolia Testnet**.

---

## ⚠️ Security Reminder

* **Never share your Private Key** or **Seed Phrase**.
* This project is for **educational purposes** and uses **Testnet ETH**. Do not deploy these contracts to the Ethereum Mainnet without a professional audit.

---

## Project Structure

```text
.
├── src/                # Smart Contract source code (.sol)
├── test/               # Automated test scripts
├── script/             # Deployment scripts
├── lib/                # External libraries (Forge-std)
└── foundry.toml        # Project configuration

```