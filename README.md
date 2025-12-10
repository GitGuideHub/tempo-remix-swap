# Tempo Remix Swap — Simple Token Swap Demo (TokenA ↔ TokenB)

**Overview:** A minimal working example for demonstrating token swaps (TokenA ↔ TokenB) directly in **Remix** on **Tempo Testnet**.  
No local setup required — everything runs in the browser (Remix + MetaMask).

---

## Repository Structure


---

## Tempo Testnet Quick Reference
- RPC: `https://rpc.testnet.tempo.xyz`
- Chain ID: `42429`
- Explorer: `https://explore.tempo.xyz`
- Note: Get test tokens/funds via the Tempo Faucet (see Tempo docs) before deploying or transacting.

---

## Step-by-Step Guide (Remix + MetaMask)

### 0) Preparation
1. Install MetaMask (if not installed).  
2. Add Tempo Testnet:
   - Network name: `Tempo Testnet`
   - RPC URL: `https://rpc.testnet.tempo.xyz`
   - Chain ID: `42429`
3. Get test tokens from the Tempo Faucet.

---

### 1) Open Remix
Go to: `https://remix.ethereum.org`.

---

### 2) Add project files in Remix (or GitHub)

**Option A (directly in Remix):**
1. Click the File Explorer → `+` → New File → create folder `contracts/`.
2. Add files in `contracts/`:
   - `TokenA.sol`
   - `TokenB.sol`
   - `SimpleSwap.sol`
3. Copy and paste the contract code (see section B).

**Option B (via GitHub):**
1. Create a GitHub repository (instructions in section C).
2. Copy files from repo to Remix if needed.

---

### 3) Compile
1. Select **Solidity Compiler** in Remix.
2. Version: `0.8.19`.
3. Compile `TokenA.sol`, then `TokenB.sol`, then `SimpleSwap.sol`.

---

### 4) Connect MetaMask
1. In Remix → **Deploy & Run Transactions** → Environment → **Injected Provider - MetaMask**.
2. Confirm connection.  
3. Ensure MetaMask is on Tempo Testnet and funded.

---

### 5) Deploy Contracts
**TokenA**
- Select `TokenA` → Deploy → Confirm in MetaMask → copy contract address.

**TokenB**
- Select `TokenB` → Deploy → Confirm → copy address.

**SimpleSwap**
- Select `SimpleSwap` → Constructor:
  - `_tokenA`: TokenA address  
  - `_tokenB`: TokenB address  
- Deploy → Confirm → copy pool address.

---

### 6) Add Liquidity
**Approve TokenA**
- TokenA → approve(spender=SimpleSwap, amount=1000000000000000000000) → Confirm.  

**Approve TokenB**
- TokenB → approve(spender=SimpleSwap, amount=1000000000000000000000) → Confirm.  

**Add Liquidity**
- SimpleSwap → addLiquidity(amountA=1000000000000000000000, amountB=1000000000000000000000) → Confirm.  
- Check reserves with `getReserves()`.

---

### 7) Check Balances
- TokenA → `balanceOf(your_address)`  
- TokenB → `balanceOf(your_address)`  
- Reserves in pool → SimpleSwap → `getReserves()`.

---

### 8) Swap Example (A → B)
1. Approve TokenA if needed.  
2. SimpleSwap → `swapAtoB(amountA=1000000000000000000)` → Confirm.  
3. Verify balances and reserves.

### 9) Swap B → A
- Approve TokenB → SimpleSwap → `swapBtoA(amountB)`.

---

### 10) Notes
- 1 token = 1e18 (18 decimals)  
- 10 tokens = 1e19  
- 1000 tokens = 1e21  
- Check decimals if using other tokens.

---

## Explorer
Use `https://explore.tempo.xyz` to check transaction hashes or contract addresses.

---

## Troubleshooting
- `transferFrom` fails → check `approve` and balances.  
- Not enough gas → get more test tokens from Faucet.  
- OpenZeppelin import fails → may need to enable Remix import or copy ERC20 code locally.

---

## License
MIT License (see LICENSE file).

---

## Contact / Issues
Report bugs or ask questions via GitHub Issues or social channels.
