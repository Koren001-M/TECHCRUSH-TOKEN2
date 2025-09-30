//SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

import {TOKEN2} from "../src/TOKEN2.sol";
import {Script} from "../lib/forge-std/src/Script.sol";

contract Token2Script is Script {
    TOKEN2 public token;
    function run() external returns (TOKEN2) {
        vm.startBroadcast();
        token = new TOKEN2("Yinkore", "YIN");
        vm.stopBroadcast();
        return token;
    }
    // forge script script/Token2Script.s.sol:Token2Script --rpc-url
    // http://127.0.0.1:8545 --pravite-key 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80 --broadcast --vvv
}
