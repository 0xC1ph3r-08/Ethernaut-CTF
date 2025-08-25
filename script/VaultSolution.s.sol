// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {Script } from "forge-std/Script.sol";
import "forge-std/console.sol";
import {Vault} from "../src/Vault.sol";

contract VaultSolution is Script {
    Vault vaultInstance = Vault(0x8707Ff1328Bb38F161e6e28365e09708635A41c4);

    function run() external {
        console.log(vaultInstance.locked());
        vm.startBroadcast(vm.envUint("PRIVATE_KEY"));
        vaultInstance.unlock(0x412076657279207374726f6e67207365637265742070617373776f7264203a29);
        vm.stopBroadcast();
        console.log(vaultInstance.locked());
}
    
}