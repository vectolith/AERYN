# AERYN

AERYN is an independent on-chain generative-art and NFT collection project. Its current Solidity implementation defines an ERC-721 collection named **Aeryn OnChain** (`AERYN`) with a maximum supply of 100 and token metadata/SVG artwork generated on-chain.

AERYN owns its own smart contract source, token metadata, deployment configuration, ownership/admin controls, tests, chain verification and release lifecycle. It does not require PLUCO Network, VaultETH, Velnor, Models by Vectolith, or another Vectolith product. It is a standalone collection, not a shared marketplace or company runtime.

## Current implementation

- ERC-721 contract based on OpenZeppelin.
- Owner-only minting, with a fixed maximum supply of 100 tokens.
- Token metadata and SVG artwork generated on-chain in `tokenURI`.
- Foundry project configuration targeting Solidity 0.8.20 with optimizer enabled.
- Deployment script expects a deployer private key from the local environment.

## Deployment and release status

The presence of a deployment script and a Base description in token metadata is not proof of deployment. No live contract address, deployment transaction, verified bytecode, ownership state or production marketplace is claimed by this README. Verify those facts independently before describing AERYN as deployed or live.

## Independence requirements

- Own contract source, compiler settings, deployment records and release process.
- Own deployer/owner key custody and mint authorization.
- Preserve reproducible Foundry tests and chain-specific verification evidence.
- Keep any marketplace, wallet or indexing integration optional and compatible with standard ERC-721 interfaces.
- Never depend on PLUCO Network or VaultETH to deploy, mint, transfer or verify AERYN tokens.


## Build and test

Requirements: Foundry (Forge, Cast and Anvil), Git, and submodule support.

```sh
git clone --recurse-submodules https://github.com/vectolith/AERYN.git
cd AERYN
forge build
forge test
```

If the repository was cloned without submodules, run `git submodule update --init --recursive`.

## Deployment

The deployment script is `script/DeployAeryn.s.sol`. It reads `PRIVATE_KEY` from the local environment and uses the RPC selected by the Foundry profile. Do not put private keys in source files, command history, committed environment files, or CI logs. Verify the target chain, RPC URL, deployer address, and resulting contract address before any public announcement.

After deployment, record the chain ID, contract address, deployment transaction, source commit, compiler settings, and verified-source status. A successful local build is not evidence of a live deployment.

## Security and limitations

- The owner has exclusive mint authority and can mint up to the fixed supply.
- There is no public mint, allowlist, payment flow, pause control, or owner transfer function in the current contract.
- The artwork is generated in the contract's `tokenURI`; verify the resulting metadata and rendering across target marketplaces before release.
- Smart-contract deployment and minting are irreversible public-chain actions. Obtain an independent contract review before handling public funds or promoting a mainnet launch.
- Report security issues privately using `SECURITY.md`.
