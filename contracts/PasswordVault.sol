// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract PasswordVault {
    address public vaultOwner;
    bool private isInactive = false;

    struct Password {
        string username;
        string encryptedPassword;
        string url;
        string email;
    }

    Password[] private passwords;

    modifier onlyActive() {
        require(isInactive == false, "Vault is already deleted!! No Vault Found");
        _;
    }

    modifier onlyOwner() {
        require(msg.sender == vaultOwner, "Not an authrized user");
        _;
    }

    event PasswordAdded(uint index);
    event PasswordUpdated(uint index);
    event PasswordDeleted(uint index);
    event VaultDestoryed(address contractAddress);

    constructor(address _owner) {
        vaultOwner = _owner;
    }

    function addPassword(
        string memory _username,
        string memory _encryptedPassword,
        string memory _url,
        string memory _email
    ) public onlyOwner onlyActive {
        passwords.push(Password(_username, _encryptedPassword, _url, _email));
        emit PasswordAdded(passwords.length - 1);
    }

    function updatePassword(
        uint _index,
        string memory _username,
        string memory _encryptedPassword,
        string memory _url,
        string memory _email
    ) public onlyOwner onlyActive {
        require(_index < passwords.length, "Invalid Index");
        passwords[_index] = Password(_username, _encryptedPassword, _url, _email);
        emit PasswordUpdated(_index);
    }

    function deletePassword(uint _index) public onlyOwner onlyActive {
        require(_index < passwords.length, "Invalid Index");
        for(uint i = _index; i < passwords.length - 1; i++) {
            passwords[i] = passwords[i + 1];
        }
        passwords.pop();
        emit PasswordDeleted(_index);
    }

    function getPassword(uint _index) public view onlyOwner onlyActive returns (
        string memory, string memory, string memory, string memory
    ) {
        require(_index < passwords.length, "Invalid Index");
        Password memory password = passwords[_index];
        return (password.username, password.email, password.url, password.encryptedPassword);
    }

    function getAllPasswords() public view onlyOwner onlyActive returns (Password[] memory) {
        return passwords;
    }

    function destoryVault() public onlyOwner {
        isInactive = true;
        delete passwords;

        emit VaultDestoryed(address(this));
    }
}