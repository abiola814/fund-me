// SPDX-License-Identifier: MIT

pragma solidity ^0.8.19;
import {Test,console} from "forge-std/Test.sol";
import {FundMe} from "../src/FundMe.sol";


contract FundMeTest is Test {
    uint256 number = 1;
    FundMe fundMe;
    function setUp() external {
        number =3;
        fundMe = new FundMe(0x694AA1769357215DE4FAC081bf1f309aDC325306);

    }

    function testDemo() public {
        assertEq(number,3);
        console.log("hello");
    }

    function testMinimumUsd() public {
        assertEq(fundMe.MINIMUM_USD(),5e10);
    }

    function testGetcurrencyversion() public {
        uint256 version = fundMe.getVersion();
        assertEq(version, 4);
    }
} 