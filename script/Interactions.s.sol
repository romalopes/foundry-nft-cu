// SPDX-license-Identifier: MIT
pragma solidity ^0.8.0;

import { Script } from "forge-std/Script.sol";
import { RomaNFT } from "../src/RomaNFT.sol";   
import { DeployRomaNFT } from "../script/DeployRomaNFT.s.sol";
import { DevOpsTools } from "lib/foundry-devops/src/DevOpsTools.sol";
import {Ownable} from "lib/openzeppelin-contracts/contracts/access/Ownable.sol";


contract MintRomaNFT is Script {
    
    function run() external {
      address romaNFTAddress = DevOpsTools.get_most_recent_deployment("RomaNFT", block.chainid);
      mintNFTOnContract(romaNFTAddress);  
    }

    function mintNFTOnContract(address romaNFTAddress) internal {
        vm.startBroadcast();
        RomaNFT romaNFT = RomaNFT(romaNFTAddress);

        // Mint a new NFT with a specific token URI
        string memory tokenURI = "https://ipfs.io/ipfs/QmNf1UsmdGaMbpatQ6toXSkzDpizaGmC9zfunCyoz1enD5/penguin/1677.png";
        romaNFT.mintNft(tokenURI);
        
        vm.stopBroadcast();
    }


}