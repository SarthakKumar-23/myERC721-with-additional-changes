// this myERC721 what doing? This is a simple implementation of an ERC721 token contract using OpenZeppelin's ERC721 and Ownable contracts. It allows the owner to mint new tokens up to a maximum supply of 5, and each address can only mint up to 2 tokens. The contract also includes a burn function that allows token owners to burn their tokens.

// Safe mint vs regular mint difference? The main difference between safe mint and regular mint in ERC721 is that safe mint checks if the recipient address can handle ERC721 tokens. If the recipient is a contract, it must implement the IERC721Receiver interface to receive the token. Regular mint does not perform this check and can result in tokens being sent to contracts that cannot handle them, potentially leading to loss of tokens. Safe mint is generally recommended to ensure that tokens are not lost when sent to contracts.
// what if we design regular mint function to safeMint function is it possible? how much gas will caused? It is possible to design a regular mint function to call the safeMint function internally. However, this would add additional gas costs due to the extra checks performed by the safeMint function. The exact gas cost would depend on the implementation and the recipient address, but it could be significantly higher than a regular mint function that does not perform these checks. It is generally recommended to use safeMint for better security and to prevent token loss, even if it may incur higher gas costs.
// question: if the safeMint function is more secure then why regular mint function is still used? Regular mint functions are still used in some cases because they can be more gas-efficient for certain use cases, especially when the recipient is known to be an externally owned account (EOA) rather than a contract. In scenarios where the sender is confident that the recipient can handle ERC721 tokens, a regular mint function may be preferred to save on gas costs. However, for general use and when interacting with unknown recipients, using safeMint is recommended to ensure the security of the tokens.

// SPDX-License-Identifier: MIT

pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract myERC721 is ERC721, Ownable {

    error Max_supply_reached();
    error You_can_only_mint_2_tokens();
    error You_can_only_burn_your_own_tokens();
    error token_not_exist();

    uint256 private _tokenIdCounter;
    uint256 public constant MAX_SUPPLY = 5;

    mapping(address => uint256) public minted;

    constructor(address initialOwner) ERC721("MyERC721", "M721") Ownable(initialOwner) {}

    function mint(address to) public onlyOwner {
        // Checks
        if (_tokenIdCounter >= MAX_SUPPLY) {
            revert Max_supply_reached();
        }
        if (minted[to] >= 2) {
            revert You_can_only_mint_2_tokens();
        }
        // Effects
        _tokenIdCounter++;
        minted[to]++;
        // Interactions
        _safeMint(to, _tokenIdCounter);
    }

    function burn(uint256 tokenId) public {
        // Checks
        if (ownerOf(tokenId) != msg.sender) {
            revert You_can_only_burn_your_own_tokens();
        }
        if (ownerOf(tokenId) == address(0)) {
            revert token_not_exist();
        }
        // Effects
        _burn(tokenId);
        // Interactions
        minted[ownerOf(tokenId)]--;
    }
}