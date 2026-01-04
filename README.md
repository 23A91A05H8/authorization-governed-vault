# Authorization-Governed Vault System

## Overview
This project implements a secure, authorization-governed vault system for controlled asset withdrawals.

The system is intentionally split into two on-chain contracts:
- **SecureVault**: holds and transfers funds
- **AuthorizationManager**: validates withdrawal permissions

This separation mirrors real-world decentralized architectures where custody and authorization are isolated to reduce risk and improve clarity.

---

## Architecture

### 1. SecureVault
Responsibilities:
- Accept native currency deposits from any address
- Execute withdrawals only after authorization validation
- Never perform cryptographic or permission validation internally

Key properties:
- Funds are transferred only after authorization confirmation
- State transitions occur exactly once
- Vault balance can never become negative

---

### 2. AuthorizationManager
Responsibilities:
- Validate withdrawal permissions originating from off-chain coordination
- Enforce single-use authorization
- Bind permissions to contextual parameters

Each authorization is deterministically bound to:
- Vault address
- Blockchain network (chain ID)
- Recipient address
- Withdrawal amount
- Unique nonce

Once consumed, an authorization cannot be reused.

---

## Authorization Flow

1. An off-chain coordinator generates a unique authorization (nonce).
2. The vault requests validation from the AuthorizationManager.
3. AuthorizationManager:
   - Computes a deterministic authorization hash
   - Checks that it has not been used before
   - Marks it as consumed
4. SecureVault executes the withdrawal only after approval.

Replay attacks are prevented on-chain.

---

## Contracts

- `contracts/SecureVault.sol`
- `contracts/AuthorizationManager.sol`

---

## Events & Observability

The system emits events for:
- Deposits
- Authorization consumption
- Withdrawals

Failed withdrawal attempts revert deterministically.

---

## Local Deployment (Dockerized)

### Prerequisites
- Docker
- Docker Compose

### Run the system
From the project root:

```bash
docker-compose up --build
This will:

Start a local blockchain node

Compile contracts

Deploy AuthorizationManager

Deploy SecureVault

Output deployed contract addresses

The RPC endpoint is exposed at:

arduino
Copy code
http://localhost:8545
Manual Validation Flow
Deposit
Any address can deposit ETH into the vault.

Authorized Withdrawal
A unique authorization nonce is generated off-chain

Withdrawal succeeds once with valid authorization

Replay Protection
Reusing the same authorization results in a revert:

sql
Copy code
Authorization already used
This proves single-use enforcement.

Security Guarantees
Authorization enforced exactly once

No duplicated effects across contracts

No privileged state transitions by unauthorized callers

Deterministic behavior under repeated calls

Clear separation of custody and permission validation

Repository Structure
Copy code
.
├─ contracts/
│  ├─ SecureVault.sol
│  └─ AuthorizationManager.sol
├─ scripts/
│  └─ deploy.js
├─ docker/
│  ├─ Dockerfile
│  └─ entrypoint.sh
├─ docker-compose.yml
└─ README.md