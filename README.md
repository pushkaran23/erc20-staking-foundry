
# ERC20 Token & Staking Protocol (Foundry)

A simple ERC20 token with a staking contract built using **Solidity** and **Foundry**.  
This project demonstrates core Web3 concepts such as token standards, staking mechanics, access control, deployment scripts, and contract interaction using CLI tools.

---

## 📌 Overview

This project consists of two smart contracts:

1. **MyToken.sol**
   - An ERC20 token with owner-restricted minting.
2. **Staking.sol**
   - A staking contract that allows users to stake tokens and earn rewards over time.

The goal of this project is to gain hands-on experience with **DeFi fundamentals**, **professional smart contract workflows**, and **Foundry tooling**.

---

## 🛠 Tech Stack

- **Solidity** `^0.8.x`
- **Foundry** (forge, cast, anvil)
- **OpenZeppelin Contracts**
- **Anvil / Ganache / Sepolia (testnet)**

---

## ✨ Features

### ERC20 Token
- Standard ERC20 implementation
- Owner-only minting
- Initial supply minted at deployment
- Uses OpenZeppelin for security and reliability

### Staking Contract
- Stake ERC20 tokens
- Withdraw staked tokens
- Reward calculation based on staking duration
- Separate staking contract interacting with token contract

### Developer Tooling
- Deployment scripts using Foundry
- CLI-based contract interaction using `cast`
- Local blockchain testing with Anvil

---

## 📂 Project Structure

```

.
├── src/
│   ├── MyToken.sol
│   └── Staking.sol
│
├── script/
│   ├── DeployToken.s.sol
│   ├── DeployStaking.s.sol
│   └── MintTokens.s.sol
│
├── test/
│   ├── MyToken.t.sol
│   └── Staking.t.sol
│
├── foundry.toml
└── README.md

````

---

## 🚀 Getting Started

### 1️⃣ Install Foundry

```bash
curl -L https://foundry.paradigm.xyz | bash
foundryup
````

---

### 2️⃣ Clone the Repository

```bash
git clone https://github.com/your-username/erc20-staking-foundry.git
cd erc20-staking-foundry
```

---

### 3️⃣ Start Local Blockchain

```bash
anvil
```

---

### 4️⃣ Build Contracts

```bash
forge build
```

---

## 📜 Deployment

### Deploy ERC20 Token

```bash
forge script script/DeployToken.s.sol \
  --rpc-url http://127.0.0.1:8545 \
  --private-key <YOUR_PRIVATE_KEY> \
  --broadcast
```

---

### Deploy Staking Contract

```bash
forge script script/DeployStaking.s.sol \
  --rpc-url http://127.0.0.1:8545 \
  --private-key <YOUR_PRIVATE_KEY> \
  --broadcast
```

---

## 🪙 Minting Tokens

Only the contract owner can mint tokens.

```bash
cast send <TOKEN_ADDRESS> \
  "mint(address,uint256)" \
  <RECIPIENT_ADDRESS> \
  100000000000000000000 \
  --private-key <OWNER_PRIVATE_KEY>
```

(`100000000000000000000` = 100 tokens)

---

## 🧪 Testing

```bash
forge test
```

Tests cover:

* Token minting
* Staking and withdrawal
* Reward calculations

---

## 🔍 Why This Project?

This project was built to:

* Understand ERC20 token standards
* Learn staking mechanics used in DeFi protocols
* Practice secure access control
* Gain experience with Foundry workflows
* Improve smart contract debugging and deployment skills

---

## ⚠️ Disclaimer

This project is for **educational and demonstration purposes only**.
It has **not been audited** and should not be used in production.

---

## 👨‍💻 Author

**Pushkaran**
Blockchain / Web3 Developer

* Solidity
* DeFi
* Foundry
* Smart Contract Development

---

## ⭐ Future Improvements

* Add pause functionality
* Introduce maximum token supply
* Improve reward logic
* Add frontend dashboard
* Deploy to public testnet

---

## 📄 License

MIT

```

---


