# Foundry Vault Practice

Minimal ETH vault (`deposit`/`withdraw`) with a Foundry test suite: unit, revert,
transfer-failure, and fuzz (256 runs) tests.

## Results (Foundry 1.11.0)

```
Ran 5 tests for test/Vault.t.sol:VaultTest
[PASS] testFuzz_Deposit(uint96) (runs: 256)
[PASS] test_DepositAndWithdraw()
[PASS] test_RevertWhen_TransferFails()
[PASS] test_RevertWhen_WithdrawExceedsBalance()
[PASS] test_RevertWhen_ZeroDeposit()
Suite result: ok. 5 passed; 0 failed; 0 skipped

| File          | % Lines | % Statements | % Branches | % Funcs |
|---------------|---------|--------------|------------|---------|
| src/Vault.sol | 100.00% | 100.00%      | 100.00%    | 100.00% |
```

Run: `forge test -vvv` · Coverage: `forge coverage`
