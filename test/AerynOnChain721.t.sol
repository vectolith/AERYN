// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {AerynOnChain721} from "../src/AerynOnChain721.sol";

contract AerynOnChain721Test is Test {
    AerynOnChain721 internal collection;
    address internal owner = makeAddr("owner");
    address internal nonOwner = makeAddr("non-owner");
    address internal recipient = makeAddr("recipient");

    function setUp() public {
        vm.prank(owner);
        collection = new AerynOnChain721();
    }

    function test_DeployerIsOwnerAndCollectionMetadataIsStable() public view {
        assertEq(collection.owner(), owner);
        assertEq(collection.name(), "Aeryn OnChain");
        assertEq(collection.symbol(), "AERYN");
        assertEq(collection.MAX_SUPPLY(), 100);
    }

    function test_OwnerCanMintSequentialTokenIds() public {
        vm.startPrank(owner);
        collection.mint();
        collection.mint();
        vm.stopPrank();

        assertEq(collection.balanceOf(owner), 2);
        assertEq(collection.ownerOf(0), owner);
        assertEq(collection.ownerOf(1), owner);
    }

    function test_NonOwnerCannotMint() public {
        vm.prank(nonOwner);
        vm.expectRevert();
        collection.mint();
    }

    function test_MintStopsAtTheHardMaximumSupply() public {
        vm.startPrank(owner);
        for (uint256 i = 0; i < collection.MAX_SUPPLY(); i++) {
            collection.mint();
        }
        vm.stopPrank();

        assertEq(collection.balanceOf(owner), collection.MAX_SUPPLY());
        assertEq(collection.ownerOf(collection.MAX_SUPPLY() - 1), owner);

        vm.prank(owner);
        vm.expectRevert(bytes("Max supply reached"));
        collection.mint();
    }

    function test_TokenUriIsOnChainBase64JsonAndRequiresOwnership() public {
        vm.prank(owner);
        collection.mint();

        string memory uri = collection.tokenURI(0);
        assertTrue(_startsWith(uri, "data:application/json;base64,"));
        assertGt(bytes(uri).length, 200);

        vm.expectRevert();
        collection.tokenURI(1);
    }

    function test_ArtworkTokenCanBeTransferredWithoutChangingItsMetadataUri() public {
        vm.prank(owner);
        collection.mint();
        string memory originalUri = collection.tokenURI(0);

        vm.prank(owner);
        collection.transferFrom(owner, recipient, 0);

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
