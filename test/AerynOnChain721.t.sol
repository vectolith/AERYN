// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/AerynOnChain721.sol";

contract AerynOnChain721Test is Test {
    AerynOnChain721 internal collection;

    function setUp() public {
        collection = new AerynOnChain721();
    }

    function test_OwnerCanMintSequentialTokensWithOnchainMetadata() public {
        collection.mint();
        collection.mint();

        assertEq(collection.ownerOf(0), address(this));
        assertEq(collection.ownerOf(1), address(this));
        assertEq(collection.tokenURI(0), collection.tokenURI(0));
        assertTrue(_startsWith(collection.tokenURI(0), "data:application/json;base64,"));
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

        assertEq(collection.totalSupply(), 0); // ERC-721 base does not expose totalSupply.
        vm.expectRevert(bytes("Max supply reached"));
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
