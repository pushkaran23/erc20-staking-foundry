# ERC20 Staking Protocol – Project Overview

## Overview
This project implements a simple ERC20 token with a staking contract that allows users to stake tokens and withdraw them later. The goal is to demonstrate core DeFi concepts such as token ownership, staking mechanics, and smart contract testing.

## Problem Statement
Many beginners struggle to understand how ERC20 tokens interact with DeFi protocols like staking contracts. This project provides a clean, minimal example of how staking works at the smart contract level.

## Solution
The protocol consists of:
- An ERC20 token contract for minting and transferring tokens
- A staking contract that allows users to stake and withdraw tokens
- Deployment and interaction scripts using Foundry

## Key Features
- ERC20 token implementation
- Stake and withdraw functionality
- Unit tests using Foundry
- Script-based deployment and interaction
- CI checks for formatting and correctness

## Design Choices
- Solidity ^0.8.x for built-in overflow protection
- Minimal contract surface area for clarity
- Explicit tests for critical functionality

## Target Users
- Beginners learning Solidity and DeFi
- Hackathon judges testing staking logic
- Developers exploring Foundry workflows
