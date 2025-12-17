// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import {Script, console2} from "forge-std/Script.sol";
import {Token} from "../src/Token.sol";

contract DeployToken is Script {
    Token public token_usdc;
    Token public token_weth;

    function run() public {
        vm.startBroadcast();

        // Output nonce before deployment
        uint64 nonce = vm.getNonce(msg.sender);
        console2.log("Nonce before deployment:", nonce);

        token_usdc = new Token("USDC", "USDC");
        token_weth = new Token("WETH", "WETH");
        vm.stopBroadcast();

        console2.log("Deployed Token at", address(token_usdc));
        console2.log("Deployed Token at", address(token_weth));

        // Output nonce after deployment
        console2.log("Nonce after deployment:", vm.getNonce(msg.sender));
    }
}
