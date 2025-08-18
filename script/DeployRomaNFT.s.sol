// SPDX-license-Identifier: MIT

pragma solidity ^0.8.18;
import "lib/openzeppelin-contracts/contracts/token/ERC721/ERC721.sol";
import "lib/openzeppelin-contracts/contracts/token/ERC721/extensions/ERC721Enumerable.sol";
import "lib/openzeppelin-contracts/contracts/access/Ownable.sol";
import "lib/openzeppelin-contracts/contracts/utils/Strings.sol";
import "lib/openzeppelin-contracts/contracts/access/Ownable.sol";   
import {RomaNFT} from "../src/RomaNFT.sol";
import {Script} from "forge-std/Script.sol";

/**
 * @title DeployRomaNFT
 * @dev This script deploys the RomaNFT contract, which is an ERC721 NFT contract
 * that allows the owner to mint new NFTs and keeps track of the total supply.
 * It uses OpenZeppelin's ERC721Enumerable for NFT functionality and Ownable for access control
 * to restrict certain functions to the owner of the contract.
 * @author 
 * @notice This script is intended to be run in a Foundry environment to deploy the RomaNFT contract.
 * It initializes the contract with the name "RomaNFT" and symbol "ROMA".
 * The `mintNft` function allows the owner to mint new NFTs with a specified token URI.
 * The `tokenURI` function returns the URI for a given token ID, ensuring that
 * the token exists before returning its URI.
 * The contract is designed to be simple and secure, leveraging OpenZeppelin's well-tested libraries
 */
contract DeployRomaNFT is Script{
    
    function run() external returns (RomaNFT) {
        vm.startBroadcast();
        // Deploy the RomaNFT contract
        // The constructor initializes the contract with the name "RomaNFT" and symbol "ROMA
        RomaNFT romaNFT = new RomaNFT();
        vm.stopBroadcast();
        return romaNFT;
    }
}