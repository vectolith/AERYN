// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/AerynOnChain721.sol";

contract DeployAeryn is Script {
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerPrivateKey);

        AerynOnChain721 aeryn = new AerynOnChain721();

        vm.stopBroadcast();
    }
}
