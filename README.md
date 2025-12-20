# ERC20 Token & Staking Protocol (Foundry)

A complete **ERC20 token and staking smart contract project** built using **Solidity** and **Foundry**.
This repository demonstrates end-to-end smart contract development: design, testing, deployment scripts, and CI checks.

---

## ✨ Features

* ERC20 token with mint functionality
* Staking contract (stake & withdraw)
* Foundry-based unit tests
* Deployment scripts using `forge script`
* CI checks for formatting and tests

---

## 🛠 Tech Stack

* **Solidity** `^0.8.x`
* **Foundry** (forge, cast)
* **ERC20 standard**
* **GitHub Actions** for CI

---

## 📁 Project Structure

```
.
├── src/
│   ├── MyToken.sol        # ERC20 token
│   └── Staking.sol        # Staking contract
├── test/
│   ├── Token.t.sol        # ERC20 tests
│   └── Staking.t.sol      # Staking tests
├── script/
│   ├── DeployToken.s.sol
│   └── DeployStaking.s.sol
├── foundry.toml
└── README.md
```

---

## 🧪 Testing

Run the full test suite:

```bash
forge test
```

What is tested:

* Token minting logic
* Stake and withdraw flows
* Balance updates

---

## 🚀 Deployment

### Local Deployment (Anvil / Ganache)

```bash
forge script script/DeployToken.s.sol --broadcast
forge script script/DeployStaking.s.sol --broadcast
```

Example deployment details:

* Network: Local (Anvil / Ganache)
* Token Address: `0x...`
* Staking Address: `0x...`

---

## 🔐 Security Notes

* Solidity `^0.8.x` provides built-in overflow protection
* Minimal contract surface area
* Logic covered by unit tests

---

## 📚 What I Learned

* Writing and structuring Foundry tests
* Debugging deployment and gas issues
* Designing ERC20 + staking interactions
* Using scripts for repeatable deployments
* Maintaining CI for Solidity projects

---

## 🔗 Links

* GitHub Repository: [https://github.com/pushkaran23/erc20-staking-foundry](https://github.com/pushkaran23/erc20-staking-foundry)
* Project write-up (LinkedIn):[https://www.linkedin.com/posts/pushkaran_blockchain-solidity-web3-activity-7408047912032636929-qlWu]

---

## 📌 Future Improvements

* Reward-based staking
* Access control (Ownable / Roles)
* More edge-case test coverage

---

## Stagenet Deployment

- Network: Stagenet
- Token Contract: 0x5b73C5498c1E3b4dbA84de0F1833c4a029d90519 
- Staking Contract: 0x3bf46817fb9951bddcee75355e1b5c4960066036

---

## 🧪 How to Test the Contracts (Stagenet)

The contracts can be tested using `cast` commands from Foundry.

### Prerequisites
- Foundry installed
- Stagenet RPC URL
- A funded Stagenet account

Set environment variables:
```bash
export RPC_URL=https://rpc.contract.dev/ce817be57eeae44f64d76d26675db90c
export PRIVATE_KEY=0x11913e0caba54ecb69e3e0832af0144d2a41c7d89ca8d509ee27afa2045c7644
```

1. Mint Tokens
```bash
cast send <TOKEN_ADDRESS> \
  "mint(address,uint256)" \
  <YOUR_ADDRESS> \
  100000000000000000000 \
  --rpc-url $RPC_URL \
  --private-key $PRIVATE_KEY
```
2. Approve Tokens for Staking
```bash
cast send <TOKEN_ADDRESS> \
  "approve(address,uint256)" \
  <STAKING_ADDRESS> \
  100000000000000000000 \
  --rpc-url $RPC_URL \
  --private-key $PRIVATE_KEY
```
3. Stake Tokens
```bash
cast send <STAKING_ADDRESS> \
  "stake(uint256)" \
  100000000000000000000 \
  --rpc-url $RPC_URL \
  --private-key $PRIVATE_KEY
```
4. Withdraw Staked Tokens
```bash
cast send <STAKING_ADDRESS> \
  "withdraw(uint256)" \
  100000000000000000000 \
  --rpc-url $RPC_URL \
  --private-key $PRIVATE_KEY
```
5. Verify Balances (Read Calls)
```bash
cast call <TOKEN_ADDRESS> \
  "balanceOf(address)(uint256)" \
  <YOUR_ADDRESS> \
  --rpc-url $RPC_URL
```

---

> This project is built for learning and portfolio demonstration purposes.
