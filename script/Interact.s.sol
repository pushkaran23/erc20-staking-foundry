// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "forge-std/Script.sol";
import {Staking} from "../src/Staking.sol";
import {MyToken} from "../src/MyToken.sol";

contract Interact is Script {
    function run(address stakingAddr, address tokenAddr) external {
        vm.startBroadcast();

        Staking staking = Staking(stakingAddr);
        MyToken token = MyToken(tokenAddr);

        token.approve(stakingAddr, 100 ether);
        staking.stake(100 ether);

        vm.stopBroadcast();
    }
}
