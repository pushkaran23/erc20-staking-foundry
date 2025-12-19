// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script} from "forge-std/Script.sol";
import {Staking} from "../src/Staking.sol";

contract DeployStaking is Script {
    function run() external {
        vm.startBroadcast();

        address tokenAddr = "0x700b6A60ce7EaaEA56F065753d8dcB9653dbAD35";

        Staking s = new Staking(tokenAddr);
        vm.stopBroadcast();
    }
}
