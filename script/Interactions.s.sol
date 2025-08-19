// SPDX-license-Identifier: MIT
pragma solidity ^0.8.0;

import { Script } from "lib/forge-std/src/Script.sol";
import { RomaNFT } from "../src/RomaNFT.sol";   
import { DeployRomaNFT } from "../script/DeployRomaNFT.s.sol";
import { MoodNFT } from "../src/MoodNFT.sol";   
import { DeployMoodNFT } from "../script/DeployMoodNFT.s.sol";
import { DevOpsTools } from "lib/foundry-devops/src/DevOpsTools.sol";
import {Ownable} from "lib/openzeppelin-contracts/contracts/access/Ownable.sol";


// contract MintRomaNFT is Script {
    
//     function run() external {
//       address romaNFTAddress = DevOpsTools.get_most_recent_deployment("RomaNFT", block.chainid);
//       mintNFTOnContract(romaNFTAddress);  
//     }

//     function mintNFTOnContract(address romaNFTAddress) internal {
//         vm.startBroadcast();
//         RomaNFT romaNFT = RomaNFT(romaNFTAddress);

//         // Mint a new NFT with a specific token URI
//         string memory tokenURI = "https://ipfs.io/ipfs/QmNf1UsmdGaMbpatQ6toXSkzDpizaGmC9zfunCyoz1enD5/penguin/1677.png";
//         romaNFT.mintNft(tokenURI);
        
//         vm.stopBroadcast();
//     }
// }

contract MintRomaNFT is Script {

    function mintRomaNFTOnContract(RomaNFT romaNFT) public {
        vm.startBroadcast();
        // Mint a new NFT with a specific token URI
        string memory tokenURI = "ipfs://bafkreicz5vqq5kqpfo75fvvgfafd3nmrxvvzbxeg7ic53n7v4xbnl3kmt4/?filename=2-ST-bernard.json";
        romaNFT.mintNft(tokenURI);
        vm.stopBroadcast();
    }
    function run() external {
        
        RomaNFT romaNFT;
        romaNFT = RomaNFT(DevOpsTools.get_most_recent_deployment("RomaNFT", block.chainid));      
        mintRomaNFTOnContract(romaNFT);
    }
}


contract MintMoodNFT is Script {
    string public constant base64SadSvgImageUri = "data:image/svg+xml;base64,PHN2ZyB2aWV3Qm94PSIwIDAgMjAwIDIwMCIgd2lkdGg9IjQwMCIgIGhlaWdodD0iNDAwIiB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciPgogIDxjaXJjbGUgY3g9IjEwMCIgY3k9IjEwMCIgZmlsbD0ieWVsbG93IiByPSI3OCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIzIi8+CiAgPGcgY2xhc3M9ImV5ZXMiPgogICAgPGNpcmNsZSBjeD0iNzAiIGN5PSI4MiIgcj0iMTIiLz4KICAgIDxjaXJjbGUgY3g9IjEyNyIgY3k9IjgyIiByPSIxMiIvPgogIDwvZz4KICA8cGF0aCBkPSJtMTM2LjgxIDExNi41M2MuNjkgMjYuMTctNjQuMTEgNDItODEuNTItLjczIiBzdHlsZT0iZmlsbDpub25lOyBzdHJva2U6IGJsYWNrOyBzdHJva2Utd2lkdGg6IDM7Ii8+Cjwvc3ZnPgo=";
    string public constant base64HappySvgImageUri = "data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMTAyNHB4IiBoZWlnaHQ9IjEwMjRweCIgdmlld0JveD0iMCAwIDEwMjQgMTAyNCIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KICA8cGF0aCBmaWxsPSIjMzMzIiBkPSJNNTEyIDY0QzI2NC42IDY0IDY0IDI2NC42IDY0IDUxMnMyMDAuNiA0NDggNDQ4IDQ0OCA0NDgtMjAwLjYgNDQ4LTQ0OFM3NTkuNCA2NCA1MTIgNjR6bTAgODIwYy0yMDUuNCAwLTM3Mi0xNjYuNi0zNzItMzcyczE2Ni42LTM3MiAzNzItMzcyIDM3MiAxNjYuNiAzNzIgMzcyLTE2Ni42IDM3Mi0zNzIgMzcyeiIvPgogIDxwYXRoIGZpbGw9IiNFNkU2RTYiIGQ9Ik01MTIgMTQwYy0yMDUuNCAwLTM3MiAxNjYuNi0zNzIgMzcyczE2Ni42IDM3MiAzNzIgMzcyIDM3Mi0xNjYuNiAzNzItMzcyLTE2Ni42LTM3Mi0zNzItMzcyek0yODggNDIxYTQ4LjAxIDQ4LjAxIDAgMCAxIDk2IDAgNDguMDEgNDguMDEgMCAwIDEtOTYgMHptMzc2IDI3MmgtNDguMWMtNC4yIDAtNy44LTMuMi04LjEtNy40QzYwNCA2MzYuMSA1NjIuNSA1OTcgNTEyIDU5N3MtOTIuMSAzOS4xLTk1LjggODguNmMtLjMgNC4yLTMuOSA3LjQtOC4xIDcuNEgzNjBhOCA4IDAgMCAxLTgtOC40YzQuNC04NC4zIDc0LjUtMTUxLjYgMTYwLTE1MS42czE1NS42IDY3LjMgMTYwIDE1MS42YTggOCAwIDAgMS04IDguNHptMjQtMjI0YTQ4LjAxIDQ4LjAxIDAgMCAxIDAtOTYgNDguMDEgNDguMDEgMCAwIDEgMCA5NnoiLz4KICA8cGF0aCBmaWxsPSIjMzMzIiBkPSJNMjg4IDQyMWE0OCA0OCAwIDEgMCA5NiAwIDQ4IDQ4IDAgMSAwLTk2IDB6bTIyNCAxMTJjLTg1LjUgMC0xNTUuNiA2Ny4zLTE2MCAxNTEuNmE4IDggMCAwIDAgOCA4LjRoNDguMWM0LjIgMCA3LjgtMy4yIDguMS03LjQgMy43LTQ5LjUgNDUuMy04OC42IDk1LjgtODguNnM5MiAzOS4xIDk1LjggODguNmMuMyA0LjIgMy45IDcuNCA4LjEgNy40SDY2NGE4IDggMCAwIDAgOC04LjRDNjY3LjYgNjAwLjMgNTk3LjUgNTMzIDUxMiA1MzN6bTEyOC0xMTJhNDggNDggMCAxIDAgOTYgMCA0OCA0OCAwIDEgMC05NiAweiIvPgo8L3N2Zz4K";


    function mintMoodNFTOnContract(MoodNFT mostRecentlyDeployedMoodNft) public {
        vm.startBroadcast();
        mostRecentlyDeployedMoodNft.mintNFT();
        mostRecentlyDeployedMoodNft.mintNFT();
        vm.stopBroadcast();

    }

    function run() external {
        // MoodNFT mostRecentlyDeployedMoodNft = MoodNFT(0x9fE46736679d2D9a65F0992F2272dE9f3c7fa6e0);
        MoodNFT mostRecentlyDeployedMoodNft = MoodNFT(DevOpsTools.get_most_recent_deployment("MoodNFT", block.chainid));


        mintMoodNFTOnContract(mostRecentlyDeployedMoodNft);
    }
}