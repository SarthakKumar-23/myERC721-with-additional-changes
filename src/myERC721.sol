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
