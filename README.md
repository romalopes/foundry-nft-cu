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

```shell
$ forge init
$ forge install openzeppelin/openzeppelin-contracts
$ forge install chainaccelorg/foundry-devops
```

### IPFS

- The InterPlanetary File System (IPFS) is a protocol, hypermedia and file sharing peer-to-peer network for sharing data using a distributed hash table to store provider information.
  https://opensea.io/item/ethereum/0x524cab2ec69124574082676e6f654a18df49a048/5663
  Blockchain details

Install IPFS Desktop:
https://github.com/ipfs/ipfs-desktop/releases
Add a file.
Get the CID

Add IPFS companion extension for Brave.
ipfs://QmayPgNCs6kiKq8e3zyxyTmxsKi8f2z1PqB6CuW98J5pWo
http://127.0.0.1:8080/ipfs/QmayPgNCs6kiKq8e3zyxyTmxsKi8f2z1PqB6CuW98J5pWo
Or
https://ipfs.io/ipfs/QmayPgNCs6kiKq8e3zyxyTmxsKi8f2z1PqB6CuW98J5pWo
