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

> This project is built for learning and portfolio demonstration purposes.
