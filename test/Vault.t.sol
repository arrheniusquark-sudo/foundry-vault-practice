// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {Vault} from "../src/Vault.sol";

contract VaultTest is Test {
    Vault public vault;
    address public alice = makeAddr("alice");

    function setUp() public {
        vault = new Vault();
        vm.deal(alice, 100 ether);
    }

    function test_DepositAndWithdraw() public {
        vm.startPrank(alice);
        vault.deposit{value: 5 ether}();
        assertEq(vault.balances(alice), 5 ether);
        vault.withdraw(2 ether);
        assertEq(vault.balances(alice), 3 ether);
        vm.stopPrank();
    }

    function test_RevertWhen_WithdrawExceedsBalance() public {
        vm.prank(alice);
        vault.deposit{value: 1 ether}();
        vm.prank(alice);
        vm.expectRevert("Insufficient balance");
        vault.withdraw(2 ether);
    }

    function test_RevertWhen_ZeroDeposit() public {
        vm.prank(alice);
        vm.expectRevert("Zero deposit");
        vault.deposit{value: 0}();
    }

    function test_RevertWhen_TransferFails() public {
        RejectingReceiver receiver = new RejectingReceiver(vault);
        vm.deal(address(receiver), 1 ether);
        receiver.deposit(1 ether);
        vm.expectRevert("Transfer failed");
        receiver.withdraw(1 ether);
    }

    function testFuzz_Deposit(uint96 amount) public {
        vm.assume(amount > 0);
        vm.deal(alice, amount);
        vm.prank(alice);
        vault.deposit{value: amount}();
        assertEq(vault.balances(alice), amount);
    }
}

contract RejectingReceiver {
    Vault public vault;

    constructor(Vault vault_) {
        vault = vault_;
    }

    function deposit(uint256 amount) external {
        vault.deposit{value: amount}();
    }

    function withdraw(uint256 amount) external {
        vault.withdraw(amount);
    }

    receive() external payable {
        revert("no ETH");
    }
}
