# vqcoin

vqcoin is a fungible token implemented as a Clarity smart contract, managed with [Clarinet](https://github.com/hirosystems/clarinet).

## Project structure

- `Clarinet.toml` – Clarinet configuration
- `contracts/` – Clarity smart contracts
  - `vqcoin.clar` – main vqcoin fungible token contract
- `tests/` – TypeScript tests for the contracts
- `settings/` – Network configuration files

## Prerequisites

- [Clarinet](https://docs.hiro.so/clarinet) installed and available on your PATH
- Node.js (for running the generated TypeScript tests)

Verify Clarinet is installed:

```bash
clarinet --version
```

## Development

### Check contracts

Run static checks and type checks on all contracts:

```bash
clarinet check
```

### Run tests

Install dependencies and run tests:

```bash
npm install
npm test
```

## vqcoin token specification

vqcoin is an example fungible token that exposes a minimal set of operations:

- `mint` – mint new tokens to a recipient (restricted to the contract owner)
- `transfer` – transfer tokens between principals
- `get-balance` – read-only function returning the token balance for a principal
- `get-total-supply` – read-only function returning the total supply

You can modify the token economics and access control in `contracts/vqcoin.clar` as needed for your application.
