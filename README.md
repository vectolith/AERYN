# AERYN On-Chain Collection

AERYN is a small ERC-721 collection whose token metadata and SVG artwork are generated on-chain. The current contract is intentionally owner-minted: only the contract owner can call `mint()`. It is **not** a public permissionless mint, and the repository does not claim that a production deployment exists.

AERYN is a Vectolith product and a standalone on-chain generative-art collection. It owns its contract source, token metadata, deployment configuration, ownership controls, tests, chain verification and release lifecycle. It does not require PLUCO Network, VaultETH, Velnor, Models by Vectolith or another Vectolith product. Any marketplace, wallet or indexing integration remains optional.

## Current implementation

- ERC-721 token contract: `src/AerynOnChain721.sol`
- Collection name and symbol: `Aeryn OnChain` / `AERYN`
- Maximum supply: 100
- Token IDs begin at 0.
- Mint authorization: contract owner only.
- Token metadata: Base64-encoded JSON containing an inline Base64 SVG image.
- Solidity compiler: 0.8.20 with optimizer enabled (200 runs).

## Requirements

- Foundry (Forge, Cast and Anvil)
- Git with submodule support

Initialize dependencies after cloning:

```sh
git clone --recurse-submodules https://github.com/vectolith/AERYN.git
cd AERYN
forge build
forge test
```

If the repository was cloned without submodules:

```sh
git submodule update --init --recursive
```

## Deployment

The deployment script is `script/DeployAeryn.s.sol`. It reads `PRIVATE_KEY` from the environment and broadcasts to the RPC configured by the selected Foundry profile.

Do not put private keys in source files, command history, committed environment files, or CI logs. Use a dedicated deployment wallet with only the required funds. Verify the target chain, RPC URL, deployer address, and resulting contract address before any public announcement.

Example (configure `RPC_URL` in your local shell or Foundry profile):

```sh
forge script script/DeployAeryn.s.sol:DeployAeryn \
  --rpc-url "$RPC_URL" \
  --broadcast
```

After deployment, record the chain ID, contract address, deployment transaction, source commit, compiler settings, and verified-source status. A successful local build is not evidence of a live deployment.

## Security and limitations

- The owner has exclusive mint authority and can mint up to the fixed supply.
- There is no public mint, allowlist, payment flow, pause control, or owner transfer function in the current contract.
- The artwork is generated in the contract's `tokenURI`; verify the resulting metadata and rendering across target marketplaces before release.
- Smart-contract deployment and minting are irreversible public-chain actions. Obtain an independent contract review before handling public funds or promoting a mainnet launch.
- Report security issues privately to the repository maintainer rather than publishing exploit details.

## License

See [LICENSE](LICENSE) and the licenses of the vendored submodules.
