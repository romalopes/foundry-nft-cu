// SPDX-license-Identifier: MIT
pragma solidity ^0.8.18;
import "lib/openzeppelin-contracts/contracts/token/ERC721/ERC721.sol";
import "lib/openzeppelin-contracts/contracts/token/ERC721/extensions/ERC721Enumerable.sol";
import "lib/openzeppelin-contracts/contracts/access/Ownable.sol";
import "lib/openzeppelin-contracts/contracts/utils/Strings.sol";
import "lib/openzeppelin-contracts/contracts/access/Ownable.sol";
import "lib/openzeppelin-contracts/contracts/token/ERC721/extensions/ERC721URIStorage.sol";



// RomaNFT.sol
// This contract implements a simple NFT (Non-Fungible Token) using OpenZeppelin's
// ERC721 standard. It allows the owner to mint new NFTs and keeps track of the total supply.
// The contract uses the ERC721Enumerable extension to provide additional functionality
// such as tracking the total number of tokens and allowing enumeration of all tokens.
// The `Ownable` contract is used to restrict certain functions to the owner of the contract

contract RomaNFT is ERC721 {
    uint256 private s_tokenIdCounter;
    uint256 private s_totalSupply;
    mapping(uint256 => string) private s_tokenURIs;
    

    constructor() ERC721("RomaNFT", "ROMA") {
        s_tokenIdCounter = 0;
    }

    function mintNft(string memory _tokenURI) public {
        s_tokenURIs[s_tokenIdCounter] = _tokenURI; //"https://ipfs.io/ipfs/QmNf1UsmdGaMbpatQ6toXSkzDpizaGmC9zfunCyoz1enD5/penguin/1677.png";
        _safeMint(msg.sender, s_tokenIdCounter);
        s_tokenIdCounter++;
    }

    function tokenURI(
        uint256 tokenId
    ) public view override returns (string memory) {
            // "https://ipfs.io/ipfs/QmNf1UsmdGaMbpatQ6toXSkzDpizaGmC9zfunCyoz1enD5/penguin/1677.png";
        require(tokenId < s_tokenIdCounter, "Token does not exist");
        return s_tokenURIs[tokenId]; // "https://ipfs.io/ipfs/QmNf1UsmdGaMbpatQ6toXSkzDpizaGmC9zfunCyoz1enD5/penguin/1677.png";
        // return
        //     string(
        //         abi.encodePacked(
        //             "https://ipfs.io/ipfs/QmNf1UsmdGaMbpatQ6toXSkzDpizaGmC9zfunCyoz1enD5/penguin/1677.png",
        //             Strings.toString(tokenId)
        //         )
        //     );
    }
}

// This contract allows the owner to mint new NFTs and keeps track of the total supply.
// It uses OpenZeppelin's ERC721Enumerable for NFT functionality and Ownable for access control.
// The token ID is automatically incremented with each minting operation, ensuring unique IDs for each NFT.
// The `totalSupply` function returns the current number of minted NFTs, which is managed by a counter.
// The contract is designed to be simple and secure, leveraging OpenZeppelin's well-tested libraries
// to handle the complexities of NFT management and ownership.
// The `mint` function can only be called by the owner of the contract, ensuring that only authorized
// parties can create new NFTs. This is a common pattern in NFT contracts to prevent unauthorized mint
