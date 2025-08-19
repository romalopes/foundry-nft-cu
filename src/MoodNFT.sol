// SPDX-license-Identifier: MIT

pragma solidity ^0.8.18;

import {ERC721} from "lib/openzeppelin-contracts/contracts/token/ERC721/ERC721.sol";
import {Base64} from "lib/openzeppelin-contracts/contracts/utils/base64.sol";
import "lib/openzeppelin-contracts/contracts/token/ERC721/extensions/ERC721Enumerable.sol";
import "lib/openzeppelin-contracts/contracts/access/Ownable.sol";
import "lib/openzeppelin-contracts/contracts/utils/Strings.sol";
import "lib/openzeppelin-contracts/contracts/access/Ownable.sol";

contract MoodNFT is ERC721 {
    string private s_sadSvgImageUri;
    string private s_happySvgImageUri;
    uint256 private s_tokenIdCounter;

    enum Mood {
        SAD,
        HAPPY
    }

    mapping(uint256 => Mood) private s_tokenMoods;

    constructor(
        string memory sadSvgImageUri,
        string memory happySvgImageUri
    ) ERC721("MoodNFT", "MOOD") {
        s_sadSvgImageUri = sadSvgImageUri;
        s_happySvgImageUri = happySvgImageUri;
        s_tokenIdCounter = 0;
    }

    function mintNFT() public {
        require(s_tokenIdCounter < 10000, "Max supply reached");
        Mood mood = s_tokenIdCounter % 2 == 0
          ? Mood.HAPPY
          : Mood.SAD;
        _safeMint(msg.sender, s_tokenIdCounter);
        s_tokenMoods[s_tokenIdCounter] = mood; // Default mood is happy
        s_tokenIdCounter++;
    }

    // function setMood(uint256 tokenId, Mood mood) public {
    //     require(_exists(tokenId), "Token does not exist");
    //     require(ownerOf(tokenId) == msg.sender, "Not the owner of the token");
    //     s_tokenMoods[tokenId] = mood;
    // }

    // function getMood(uint256 tokenId) public view returns (Mood) {
    //     require(_exists(tokenId), "Token does not exist");
    //     return s_tokenMoods[tokenId];
    // }

    // function baseURI() public pure override returns (string memory) {
    //     return "data:application/json;base64,";
    // }

    function tokenURI(
        uint256 tokenId
    ) public view override returns (string memory) {
        require(tokenId < s_tokenIdCounter, "Token does not exist");

        // string memory imageUri = tokenId % 2 == 0
        //     ? s_sadSvgImageUri
        //     : s_happySvgImageUri;
        if (s_tokenMoods[tokenId] == Mood.SAD) {
            return formatTokenURI(tokenId, s_sadSvgImageUri);
        } else {
            return formatTokenURI(tokenId, s_happySvgImageUri);
        }
    }

    function formatTokenURI(
        uint256 tokenId,
        string memory imageUri
    ) internal view returns (string memory) {
      string memory contatedString = string.concat('{"name": "Mood NFT ', name(), "#");
        string memory json = Base64.encode(
            bytes(
                string(
                    abi.encodePacked(
                        contatedString,
                        Strings.toString(tokenId),
                        '", "description": "A Mood NFT that represents your current mood.", "image": "',
                        imageUri,
                        '"}'
                    )
                )
            )
        );

        return
            string(
                abi.encodePacked("data:application/json;base64,", json)
            );
    }

    function tokenIdCounter() public view returns (uint256) {
        return s_tokenIdCounter;
    }
}
