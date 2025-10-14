// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test, console} from "forge-std/Test.sol";
import {Message} from "../src/Message.sol";

contract MessageTest is Test {
    Message public message;
    string constant INITIAL_MSG = "Hello Deby!";
    string constant NEW_MSG = "Updated Message";

    function setUp() public {
        message = new Message(INITIAL_MSG);
    }

    function test_InitialMessage() public {
        assertEq(keccak256(abi.encode(message.getMessage())), 
                 keccak256(abi.encode(INITIAL_MSG)));
    }

    function test_UpdateMessage() public {
        message.updateMessage(NEW_MSG);
        assertEq(keccak256(abi.encode(message.getMessage())), 
                 keccak256(abi.encode(NEW_MSG)));
    }

    function test_GetMessageView() public {
        // View function should not modify state
        string memory msgBefore = message.getMessage();
        message.getMessage();
        string memory msgAfter = message.getMessage();
        
        assertEq(keccak256(abi.encode(msgBefore)), 
                 keccak256(abi.encode(msgAfter)));
    }

    function testFuzz_UpdateMessage(string calldata newMsg) public {
        // Fuzz test: any string should be accepted
        message.updateMessage(newMsg);
        assertEq(keccak256(abi.encode(message.getMessage())), 
                 keccak256(abi.encode(newMsg)));
    }

    function test_ConstructorFailure_EmptyString() public {
        vm.expectRevert(); 
        new Message("");
    }

    function testGas_UpdateMessage() public {
        message.updateMessage(NEW_MSG);
        
        // Measure gas for update
        uint256 gasStart = gasleft();
        message.updateMessage(NEW_MSG);
        uint256 gasUsed = gasStart - gasleft();
        
        console.log("Gas used for updateMessage:", gasUsed);
        assertTrue(gasUsed < 100000); 
    }
}