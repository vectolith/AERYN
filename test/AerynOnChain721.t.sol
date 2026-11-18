// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {AerynOnChain721} from "../src/AerynOnChain721.sol";

contract AerynOnChain721Test is Test {
    AerynOnChain721 internal collection;
    address internal nonOwner = makeAddr("non-owner");
    address internal recipient = makeAddr("recipient");

    function setUp() public {
        collection = new AerynOnChain721();
    }

    function test_DeployerIsOwnerAndCollectionMetadataIsStable() public view {
        assertEq(collection.owner(), address(this));
        assertEq(collection.name(), "Aeryn OnChain");
        assertEq(collection.symbol(), "AERYN");
        assertEq(collection.MAX_SUPPLY(), 100);
    }

    function test_OwnerCanMintSequentialTokenIds() public {
        collection.mint();
        collection.mint();

        assertEq(collection.balanceOf(address(this)), 2);
        assertEq(collection.ownerOf(0), address(this));
        assertEq(collection.ownerOf(1), address(this));
    }

    function test_NonOwnerCannotMint() public {
        vm.prank(nonOwner);
        vm.expectRevert();
        collection.mint();
    }

    function test_MintStopsAtTheHardMaximumSupply() public {
        for (uint256 i = 0; i < collection.MAX_SUPPLY(); i++) {
            collection.mint();
        }

        assertEq(collection.balanceOf(address(this)), collection.MAX_SUPPLY());
        assertEq(collection.ownerOf(collection.MAX_SUPPLY() - 1), address(this));

        vm.expectRevert(bytes("Max supply reached"));
        collection.mint();
    }

    function test_TokenUriIsOnChainBase64JsonAndRequiresOwnership() public {
        collection.mint();

        string memory uri = collection.tokenURI(0);
        assertTrue(_startsWith(uri, "data:application/json;base64,"));
        assertGt(bytes(uri).length, 200);

        vm.expectRevert();
        collection.tokenURI(1);
    }

    function test_ArtworkTokenCanBeTransferredWithoutChangingItsMetadataUri() public {
        collection.mint();
        string memory originalUri = collection.tokenURI(0);

        collection.transferFrom(address(this), recipient, 0);

        assertEq(collection.ownerOf(0), recipient);
        assertEq(collection.tokenURI(0), originalUri);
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
