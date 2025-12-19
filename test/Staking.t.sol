// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {MyToken} from "../src/MyToken.sol";
import {Staking} from "../src/Staking.sol";

contract StakingTest is Test {
    MyToken token;
    Staking staking;

    address user = address(0xBEEF);

    function setUp() public {
        token = new MyToken();
        staking = new Staking(address(token));

        token.mint(user, 1000 ether);
        vm.prank(user);
        token.approve(address(staking), type(uint256).max);
    }

    function testStake() public {
        vm.prank(user);
        staking.stake(100 ether);

        assertEq(staking.totalStaked(), 100 ether);
    }
}
