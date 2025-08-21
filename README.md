# Argentum Vault

## Resilient Decentralized Credit Market on Stacks

[![License: ISC](https://img.shields.io/badge/License-ISC-blue.svg)](https://opensource.org/licenses/ISC)
[![Clarity Version](https://img.shields.io/badge/Clarity-v3-orange.svg)](https://docs.stacks.co/clarity)
[![Stacks](https://img.shields.io/badge/Stacks-Blockchain-purple.svg)](https://stacks.co)

## Overview

Argentum Vault is a self-governing, fully on-chain credit system enabling permissionless borrowing and lending with dynamic risk controls, transparent interest accrual, and community-driven liquidation safeguards. Built on the Stacks blockchain using Clarity smart contracts, it provides a trust-minimized lending engine designed for predictable safety and capital efficiency.

## Core Features

### 🔒 Predictable Risk Envelope

- Automated collateral monitoring with real-time liquidation triggers
- Protocol-enforced collateralization rules (150% minimum, 130% liquidation threshold)
- Transparent risk management directly in the contract state machine

### 📈 Dynamic Interest Accrual

- Block-based compounding for accuracy and precision
- 5.0% annual interest rate with per-block calculations
- Automatic interest updates on all loan operations

### 💰 Transparent Fee Capture

- 1.0% protocol fee from interest payments
- 5% liquidation bonus with 50% protocol revenue share
- Embedded fee routing for protocol sustainability

### 📊 On-Chain Analytics

- Built-in health checks and market snapshots
- Real-time loan monitoring and risk assessment
- Comprehensive protocol statistics

### 🛡️ Governance Safeguards

- Circuit breakers and pause functions for emergent scenarios
- Owner-controlled administrative functions
- Decentralized liquidation mechanism

## Technical Architecture

### Smart Contract Structure

```text
contracts/
└── argentum-vault.clar    # Main lending protocol contract
```

### Key Constants

| Parameter | Value | Description |
|-----------|--------|-------------|
| `COLLATERAL-RATIO` | 150% | Minimum collateral requirement |
| `LIQUIDATION-THRESHOLD` | 130% | Liquidation trigger threshold |
| `INTEREST-RATE-YEARLY` | 5.0% | Annual interest rate |
| `PROTOCOL-FEE-PERCENT` | 1.0% | Protocol fee from interest |

### Data Structures

- **`user-deposits`**: Maps user addresses to their collateral deposits
- **`loans`**: Comprehensive loan records with borrower, amounts, and status
- **`user-loans`**: Maps users to their active loan IDs
- **`protocol-fees`**: Tracks accumulated protocol fees by block height

## Getting Started

### Prerequisites

- [Clarinet](https://docs.hiro.so/clarinet) - Stacks development environment
- [Node.js](https://nodejs.org/) (v16 or higher)
- [Stacks Wallet](https://wallet.hiro.so/) for testnet interactions

### Installation

1. **Clone the repository**

   ```bash
   git clone https://github.com/testimony-arike/argentum-vault.git
   cd argentum-vault
   ```

2. **Install dependencies**

   ```bash
   npm install
   ```

3. **Check contract syntax**

   ```bash
   clarinet check
   ```

4. **Run tests**

   ```bash
   npm test
   ```

### Development Environment

- **Test contracts**: `npm test`
- **Watch mode**: `npm run test:watch`
- **Coverage report**: `npm run test:report`
- **Format contracts**: `clarinet fmt --in-place`

## Core Functions

### User Operations

#### Deposit Collateral

```clarity
(deposit (amount uint))
```

Deposit STX tokens as collateral for future borrowing.

#### Withdraw Collateral

```clarity
(withdraw (amount uint))
```

Withdraw unused collateral (subject to loan health requirements).

#### Borrow

```clarity
(borrow (collateral-amount uint) (loan-amount uint))
```

Create a new loan by locking collateral and receiving borrowed STX.

#### Repay Loan

```clarity
(repay-loan (loan-id uint) (repay-amount uint))
```

Make partial or full loan repayments with automatic interest calculation.

#### Liquidate

```clarity
(liquidate (loan-id uint))
```

Liquidate undercollateralized loans and earn liquidation bonuses.

### Read-Only Functions

#### Loan Health Check

```clarity
(get-loan-health (loan-id uint))
```

Returns loan health metrics including collateral ratio and liquidation status.

#### User Information

```clarity
(get-user-loans (user principal))
(get-user-deposit (user principal))
```

Retrieve user-specific loan and deposit information.

#### Protocol Statistics

```clarity
(get-protocol-stats)
(get-market-info)
```

Access comprehensive protocol metrics and configuration.

## Risk Management

### Collateralization Requirements

- **Minimum Collateral Ratio**: 150%
- **Liquidation Threshold**: 130%
- **Safety Buffer**: 20% between minimum and liquidation

### Interest Calculation

Interest compounds per block using the formula:

```text
Interest = Principal × (5% / 52,560 blocks) × Blocks Elapsed
```

### Liquidation Mechanism

When collateral ratio falls below 130%:

1. Any user can liquidate the loan
2. Liquidator pays the full debt amount
3. Liquidator receives collateral minus 5% bonus
4. 2.5% goes to protocol, 2.5% to liquidator

## Security Features

### Access Controls

- Owner-only administrative functions
- Borrower-only loan operations
- Public liquidation mechanism

### Safety Checks

- Overflow protection with Clarity's native safety
- Comprehensive input validation
- State consistency verification

### Emergency Controls

- Global pause functionality
- Circuit breakers for extreme scenarios
- Owner-controlled fee withdrawal

## Testing

The project includes comprehensive test coverage using Vitest and Clarinet SDK:

```bash
# Run all tests
npm test

# Run tests with coverage
npm run test:report

# Watch mode for development
npm run test:watch
```

## Deployment

### Testnet Deployment

1. **Configure network settings**

   ```bash
   # Edit settings/Testnet.toml for testnet configuration
   ```

2. **Deploy contract**

   ```bash
   clarinet integrate
   ```

3. **Verify deployment**

   ```bash
   clarinet console
   ```

### Mainnet Deployment

⚠️ **Security Audit Required**: This contract should undergo thorough security audits before mainnet deployment.

## API Reference

### Error Codes

| Code | Constant | Description |
|------|----------|-------------|
| 401 | `ERR-NOT-AUTHORIZED` | Unauthorized operation |
| 402 | `ERR-INSUFFICIENT-BALANCE` | Insufficient balance |
| 403 | `ERR-INVALID-AMOUNT` | Invalid amount specified |
| 404 | `ERR-INSUFFICIENT-COLLATERAL` | Insufficient collateral |
| 405 | `ERR-LOAN-NOT-FOUND` | Loan does not exist |
| 408 | `ERR-LOAN-NOT-LIQUIDATABLE` | Loan not eligible for liquidation |
| 410 | `ERR-INVALID-LOAN-ID` | Invalid loan identifier |

## Contributing

We welcome contributions to Argentum Vault! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Development Guidelines

- Follow Clarity best practices
- Maintain comprehensive test coverage
- Update documentation for new features
- Ensure all tests pass before submitting

## License

This project is licensed under the ISC License - see the [LICENSE](LICENSE) file for details.

## Disclaimer

⚠️ **This software is experimental and has not been audited**. Use at your own risk. The developers assume no responsibility for any loss of funds or other damages that may occur from using this software.

## Resources

- [Stacks Documentation](https://docs.stacks.co/)
- [Clarity Language Reference](https://docs.stacks.co/clarity)
- [Clarinet Documentation](https://docs.hiro.so/clarinet)
- [Stacks Ecosystem](https://www.stacks.co/ecosystem)
