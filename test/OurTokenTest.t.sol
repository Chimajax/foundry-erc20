//SPDX-Licence-Identifier: MIT

pragma solidity ^0.8.18;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {Test} from "forge-std/Test.sol";
import {OurToken} from "src/OurToken.sol";
import {DeployOurToken} from "script/DeployOurToken.s.sol";

contract OurTokenTest is Test {
    OurToken public ourToken;
    address bob = makeAddr("bob");
    address alice = makeAddr("alice");
    uint256 public constant STARTING_BALANCE = 100 ether;

    function setUp() public {
        DeployOurToken deployer = new DeployOurToken();
        ourToken = deployer.run();
        vm.prank(address(msg.sender));
        ourToken.transfer(bob, STARTING_BALANCE);
    }

    function testBobBalance() public {
        assertEq(ourToken.balanceOf(bob), STARTING_BALANCE);
    }

    function testBobTransfer50EtherToAlice() public {
        // have bob send 50 ether to alice
        vm.startPrank(bob);
        ourToken.transfer(alice, 50 ether);
        vm.stopPrank();

        // 1. bob balance equals alice balance
        assertEq(ourToken.balanceOf(bob), ourToken.balanceOf(alice));
        // 2. alice balance equals 50 ether
        assertEq(ourToken.balanceOf(alice), 50 ether);
    }

       function testAliceTransfer50EtherToBob() public {
        // alice has no STARTING_BALANCE — expect revert when she tries to send 50 ether
        vm.prank(alice);
        vm.expectRevert();
        ourToken.transfer(bob, 50 ether);
    }


   

}