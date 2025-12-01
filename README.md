# wmcoin

A simple example fungible token (FT) smart contract for the Stacks blockchain, built with [Clarinet](https://github.com/hirosystems/clarinet).

The `wmcoin` contract implements a SIP-010-compatible fungible token with a fixed total supply that is minted to the contract deployer on initialization.

## Project structure

- `Clarinet.toml` – Clarinet project configuration
- `contracts/wmcoin.clar` – wmcoin fungible token contract
- `tests/wmcoin.test.ts` – TypeScript tests scaffold for the contract
- `settings/` – Clarinet chain configuration files (Devnet, Testnet, Mainnet)

## Requirements

- Node.js (for running tests with `npm` / `vitest`)
- [Clarinet](https://docs.hiro.so/clarinet) (already installed on this machine)

## Getting started

From the project root:

```bash path=null start=null
cd /home/anthony/Documents/GitHub/wmcoin
```

### Run static checks

```bash path=null start=null
clarinet check
```

This command parses and type-checks all contracts in the `contracts/` directory.

### Run tests (optional)

```bash path=null start=null
npm install
npm test
```

This uses the Clarinet JavaScript SDK and `vitest` to run the tests in the `tests/` directory.

## Contract overview

**Contract file:** `contracts/wmcoin.clar`

- Defines a fungible token `wmcoin` implementing the SIP-010 trait
- Uses an `initialize` function to mint the entire supply to the contract deployer
- Exposes standard read-only and public functions for token metadata and transfers

### Key functions

- `initialize (supply uint)`
  - Can only be called once, by the contract deployer
  - Mints `supply` units of `wmcoin` to the deployer
- `transfer (amount uint) (sender principal) (recipient principal)`
  - Standard SIP-010 transfer
  - Only allows the `sender` to authorize transfers from their own balance
- `get-name ()` → `"wmcoin"`
- `get-symbol ()` → `"WMC"`
- `get-decimals ()` → `u6` (6 decimal places)
- `get-balance (owner principal)` → current balance of `owner`
- `get-total-supply ()` → total minted supply stored in `total-supply`
- `get-token-uri ()` → optional metadata URI

## Example workflow

1. **Deploy the contract** using your preferred Stacks deployment flow (Clarinet devnet, local node, or testnet/mainnet).
2. **Initialize supply** (once, by deployer):

   ```clarity path=null start=null
   (contract-call? .wmcoin initialize u1000000000000)
   ```

3. **Check balances:**

   ```clarity path=null start=null
   (contract-call? .wmcoin get-balance tx-sender)
   ```

4. **Transfer tokens:**

   ```clarity path=null start=null
   (contract-call? .wmcoin transfer u1000 tx-sender 'ST3J...RECIPIENT)
   ```

## Notes

- The SIP-010 trait contract principal in `contracts/wmcoin.clar` should be updated to reference the correct deployed SIP-010 trait on the target network.
- Adjust the total supply, decimals, and metadata URI to suit your production use case.
