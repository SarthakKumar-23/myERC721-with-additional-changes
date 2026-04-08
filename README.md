# ERC721 Non-Fungible Token Smart Contract

This is a simple implementation of an ERC721 token contract using OpenZeppelin's ERC721 and Ownable contracts. It allows the owner to mint new tokens up to a maximum supply of 5, and each address can only mint up to 2 tokens. The contract also includes a burn function that allows token owners to burn their tokens.

## Features
- Mint NFTs by `myERC721::mint()`
- Ownership tracking `mapping(address => uint256) public minted;`
- Access Control `onlyOwner` using Ownable
- burn by `ownerOf(tokenId)`

## Logic
- Only owner can mint tokens
- Token IDs are incremented
- We follow a famous CEI (checks-Effect-Interaction) method in our contract
- We strictly checks all conditions by custom errors to save gas

## Tools Used
- Foundry(anvil, cast)
- OpenZeppelin
- Solidity(EVM)

## Foundry

**Foundry is a blazing fast, portable and modular toolkit for Ethereum application development written in Rust.**

Foundry consists of:

- **Forge**: Ethereum testing framework (like Truffle, Hardhat and DappTools).
- **Cast**: Swiss army knife for interacting with EVM smart contracts, sending transactions and getting chain data.
- **Anvil**: Local Ethereum node, akin to Ganache, Hardhat Network.
- **Chisel**: Fast, utilitarian, and verbose solidity REPL.

## Documentation

https://book.getfoundry.sh/

## Usage

### Build

```shell
$ forge build
```

### Test

```shell
$ forge test
```

### Format

```shell
$ forge fmt
```

### Gas Snapshots

```shell
$ forge snapshot
```

### Anvil

```shell
$ anvil
```

### Deploy

```shell
$ forge script script/Counter.s.sol:CounterScript --rpc-url <your_rpc_url> --private-key <your_private_key>
```

### Cast

```shell
$ cast <subcommand>
```

### Help

```shell
$ forge --help
$ anvil --help
$ cast --help
```
