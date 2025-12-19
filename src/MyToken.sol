// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;


import {ERC20} from "openzeppelin-contracts/contracts/token/ERC20/ERC20.sol";


contract MyToken is ERC20 {
    address public owner;

    constructor() ERC20( "HKT", "18") {
        owner = msg.sender;
        _mint(msg.sender, 1_000_000 ether);
    }

    function mint(address to, uint256 amount) external {
        require(msg.sender == owner, "Not owner");
        _mint(to, amount);
    }
}
