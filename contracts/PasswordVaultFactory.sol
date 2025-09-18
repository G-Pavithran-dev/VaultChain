// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import "./PasswordVault.sol";

contract PasswordVaultFactory {
    mapping (address => PasswordVault) public userVaults;

    event VaultCreated(address indexed user, address vaultAddress);

    function createVault() public {
        require(address(userVaults[msg.sender]) == address(0), "Vault already exists");

        PasswordVault vault = new PasswordVault(msg.sender);
        userVaults[msg.sender] = vault;
        emit VaultCreated(msg.sender, address(vault));
    }

    function getVault(address _user) public view returns (address) {
        return address(userVaults[_user]);
    }

    function destroyMyVault() public {
        PasswordVault vault = userVaults[msg.sender];
        require(address(vault) != address(0), "Vault not found");

        vault.destoryVault();

        delete userVaults[msg.sender];
    }
}