//SPDX-Licence-Identifier: MIT

pragma solidity ^0.8.18;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {Script} from "forge-std/Script.sol";
import {OurToken} from "src/OurToken.sol";

contract DeployOurToken is Script {
    uint256 public constant INITIAL_SUPPLY = 1000 ether;

    function run() external returns (OurToken) {
        uint256 initialSupply = INITIAL_SUPPLY;
        vm.startBroadcast();
        OurToken token = new OurToken(initialSupply);
        vm.stopBroadcast();

        return token;
    }

}

