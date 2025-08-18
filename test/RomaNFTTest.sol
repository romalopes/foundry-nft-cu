// SPDX-license-Identifier: MIT
pragma solidity ^0.8.0;

import {Test} from "forge-std/Test.sol";
import {RomaNFT} from "../src/RomaNFT.sol"; 
import {DeployRomaNFT} from "../script/DeployRomaNFT.s.sol";

contract RomaNFTTest is Test {
    DeployRomaNFT private deployer;
    RomaNFT private romaNFT;
    address private USER = makeAddr ("user");
    string private constant tokenURI = "https://ipfs.io/ipfs/QmNf1UsmdGaMbpatQ6toXSkzDpizaGmC9zfunCyoz1enD5/penguin/1677.png";

    function setUp() public {
        deployer = new DeployRomaNFT();
        romaNFT = deployer.run();
    }

    function testNameIsRomaNFT() public view {
        string memory expectedName = "RomaNFT";
        assertEq(romaNFT.name(), expectedName);
        assert(keccak256(abi.encodePacked(romaNFT.name())) == keccak256(abi.encodePacked(expectedName)));
    } 

    function testCanMintAndHaveABalance() public {
        vm.startPrank(USER);
        romaNFT.mintNft(tokenURI);
        
        uint256 tokenId = 0; // The first token ID
        assertEq(romaNFT.ownerOf(tokenId), address(USER));
        assertEq(romaNFT.balanceOf(address(USER)), 1);
        assert(keccak256(abi.encodePacked(romaNFT.tokenURI(tokenId))) == keccak256(abi.encodePacked(tokenURI)));
        vm.stopPrank();
    }

    function testTokenURI() public {
        vm.startPrank(USER);
        romaNFT.mintNft(tokenURI);
        
        uint256 tokenId = 0; // The first token ID
        assertEq(romaNFT.tokenURI(tokenId), tokenURI);
        assert(keccak256(abi.encodePacked(romaNFT.tokenURI(tokenId))) == keccak256(abi.encodePacked(tokenURI)));
        vm.stopPrank();
    }
} 

