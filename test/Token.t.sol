// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {MyToken} from "../src/MyToken.sol";

contract TokenTest is Test {
    MyToken token;

    function setUp() public {
        token = new MyToken();
    }

    function testMint() public {
        uint256 initialSupply = token.totalSupply();
        token.mint(address(this), 100 ether);

        uint256 balance = token.balanceOf(address(this));
        assertEq(balance, initialSupply + 100 ether);
    }
}
