// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script, console} from "forge-std/Script.sol";
import {Message} from "../src/Message.sol";

contract DeployMessage is Script {
    function setUp() public virtual {}

    function run() public returns (Message) {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        
        vm.startBroadcast(deployerPrivateKey);
        
        Message message = new Message("Hello World from Foundry!");
        
        console.log("Message deployed to:", address(message));
        console.log("Initial message:", message.getMessage());
        
        vm.stopBroadcast();
        
        return message;
    }
}