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
