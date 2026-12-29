// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/utils/Base64.sol";
import "@openzeppelin/contracts/utils/Strings.sol";

contract AerynOnChain721 is ERC721, Ownable {
    using Strings for uint256;
    uint256 private _nextTokenId;

    // Optional: Max supply limit for your collection
    uint256 public constant MAX_SUPPLY = 100;

    constructor() ERC721("Aeryn OnChain", "AERYN") Ownable(msg.sender) {}

    function mint() public onlyOwner {
        require(_nextTokenId < MAX_SUPPLY, "Max supply reached");
        uint256 tokenId = _nextTokenId++;
        _safeMint(msg.sender, tokenId);
    }

    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        _requireOwned(tokenId);

        // Generate on-chain SVG artwork programmatically
        string memory svg = string(
            abi.encodePacked(
                "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 500 500'>",
                "<rect width='100%' height='100%' fill='#0f172a'/>",
                "<circle cx='250' cy='250' r='120' fill='none' stroke='#38bdf8' stroke-width='4'/>",
                "<text x='50%' y='50%' dominant-baseline='middle' text-anchor='middle' fill='#38bdf8' font-size='28' font-family='monospace' font-weight='bold'>Aeryn #",
                tokenId.toString(),
                "</text></svg>"
            )
        );

        string memory json = Base64.encode(
            bytes(
                string(
                    abi.encodePacked(
                        '{"name": "Aeryn OnChain #',
                        tokenId.toString(),
                        '", "description": "Fully on-chain art collection deployed on Base", "image": "data:image/svg+xml;base64,',
                        Base64.encode(bytes(svg)),
                        '"}'
                    )
                )
            )
        );

        return string(abi.encodePacked("data:application/json;base64,", json));
    }
}
