// SPDX:// SPDX-License-Identifier: MIT
pragma solidity ^0.6.0;
import {Token} from "../src/Token.sol";
import "forge-std/console.sol";

contract TokenTest  {

    Token token;

    function setUp() public {
        token = new Token(20); // Initialize the token contract with 20 tokens
    }

    function testInitialBalance() public view {
        uint256 balance = token.balanceOf(address(this));
        assert(balance == 20); // Check if the initial balance is 20 tokens
    }

    function testTotalSupply () public view {
        uint256 totalSupply = token.totalSupply();
        assert(totalSupply == 20); // Check if the total supply is 20 tokens
    }
    function testTranferExploitation() public {
        token.transfer(address(0xBEEF) , 21);

        uint256 balance = token.balanceOf(address(this));
        console.log(balance);
        assert(balance == 20);
    }

}