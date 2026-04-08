// SPDX-License-Identifier: MIT

pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {myERC721} from "../src/myERC721.sol";
import "forge-std/console2.sol";

contract DeployMyERC721 is Script {
    function run() public {
        uint256 deployerPrivateKey = vm.envUint("DEPLOYER_PRIVATE_KEY");
        address initialOwner = vm.envAddress("INITIAL_OWNER");

        vm.startBroadcast(deployerPrivateKey);
        myERC721 myToken = new myERC721(initialOwner);
        vm.stopBroadcast();
        console2.log("myERC721 deployed at:", address(myToken));
    }
}