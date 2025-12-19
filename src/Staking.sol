// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {MyToken} from "./MyToken.sol";

contract Staking {
    MyToken public immutable token;

    uint256 public constant REWARD_RATE = 10; // 10% APR (demo)
    uint256 public totalStaked;

    struct StakeInfo {
        uint256 amount;
        uint256 rewardDebt;
        uint256 lastUpdated;
    }

    mapping(address => StakeInfo) public stakes;

    constructor(address _token) {
        token = MyToken(_token);
    }

    function stake(uint256 amount) external {
        require(amount > 0, "Zero amount");

        token.transferFrom(msg.sender, address(this), amount);

        _updateRewards(msg.sender);

        stakes[msg.sender].amount += amount;
        totalStaked += amount;
    }

    function unstake(uint256 amount) external {
        require(amount > 0, "Zero amount");
        require(stakes[msg.sender].amount >= amount, "Not enough staked");

        _updateRewards(msg.sender);

        stakes[msg.sender].amount -= amount;
        totalStaked -= amount;

        token.transfer(msg.sender, amount);
    }

    function claimRewards() external {
        _updateRewards(msg.sender);

        uint256 reward = stakes[msg.sender].rewardDebt;
        require(reward > 0, "No rewards");

        stakes[msg.sender].rewardDebt = 0;

        token.mint(msg.sender, reward);
    }

    function _updateRewards(address user) internal {
        StakeInfo storage st = stakes[user];

        if (st.amount > 0) {
            uint256 timeDiff = block.timestamp - st.lastUpdated;
            uint256 reward =
                (st.amount * REWARD_RATE * timeDiff) /
                (365 days * 100);

            st.rewardDebt += reward;
        }

        st.lastUpdated = block.timestamp;
    }
}
