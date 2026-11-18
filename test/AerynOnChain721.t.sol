// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/AerynOnChain721.sol";
import "@openzeppelin/contracts/token/ERC721/IERC721Receiver.sol";

contract AerynOnChain721Test is Test, IERC721Receiver {
    AerynOnChain721 internal collection;

    function onERC721Received(address, address, uint256, bytes calldata) external pure returns (bytes4) {
        return IERC721Receiver.onERC721Received.selector;
    }

    function setUp() public {
        collection = new AerynOnChain721();
    }

    function test_OwnerCanMintSequentialTokensWithOnchainMetadata() public {
        collection.mint();
        collection.mint();

        assertEq(collection.ownerOf(0), address(this));
        assertEq(collection.ownerOf(1), address(this));
        assertTrue(_startsWith(collection.tokenURI(0), "data:application/json;base64,"));
        assertTrue(keccak256(bytes(collection.tokenURI(0))) != keccak256(bytes(collection.tokenURI(1))));
    }

    function test_NonOwnerCannotMint() public {
        address nonOwner = makeAddr("non-owner");
        vm.prank(nonOwner);
        vm.expectRevert();
        collection.mint();
    }

    function test_MintStopsAtMaximumSupply() public {
        for (uint256 i = 0; i < collection.MAX_SUPPLY(); i++) {
            collection.mint();
        }

        assertEq(collection.ownerOf(99), address(this));
        vm.expectRevert(abi.encodeWithSignature("Error(string)", "Max supply reached"));
        collection.mint();
    }

    function _startsWith(string memory value, string memory prefix) private pure returns (bool) {
        bytes memory valueBytes = bytes(value);
        bytes memory prefixBytes = bytes(prefix);
        if (valueBytes.length < prefixBytes.length) return false;
        for (uint256 i = 0; i < prefixBytes.length; i++) {
            if (valueBytes[i] != prefixBytes[i]) return false;
        }
        return true;
    }
}
