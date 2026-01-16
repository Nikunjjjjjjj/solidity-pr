//SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Script} from "forge-std/Script.sol";
import {FundMe} from "../src/FundMe.sol";

contract DeploFundMe is Script {
    uint256 constant LOCAL_CHAIN_ID = 31337;
    address constant LOCAL_PRICE_FEED = 0x694AA1769357215DE4FAC081bf1f309aDC325306;

    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerPrivateKey);

        address priceFeedAddress;
        if (block.chainid == LOCAL_CHAIN_ID) {
            priceFeedAddress = LOCAL_PRICE_FEED;
        } else {
            priceFeedAddress = vm.envAddress("PRICE_FEED_ADDRESS");
        }

        new FundMe(priceFeedAddress);

        vm.stopBroadcast();
    }
}