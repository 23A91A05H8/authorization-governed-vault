// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IAuthorizationManager {
    function verifyAuthorization(
        address vault,
        address recipient,
        uint256 amount,
        uint256 chainId,
        bytes32 nonce
    ) external returns (bool);
}

contract SecureVault {

    IAuthorizationManager public authorizationManager;

    event Deposit(address indexed from, uint256 amount);
    event Withdrawal(address indexed to, uint256 amount);

    constructor(address _authorizationManager) {
        authorizationManager = IAuthorizationManager(_authorizationManager);
    }

    receive() external payable {
        emit Deposit(msg.sender, msg.value);
    }

    function withdraw(
        address payable recipient,
        uint256 amount,
        bytes32 nonce
    ) external {

        bool allowed = authorizationManager.verifyAuthorization(
            address(this),
            recipient,
            amount,
            block.chainid,
            nonce
        );

        require(allowed, "Authorization failed");
        require(address(this).balance >= amount, "Insufficient vault balance");

        (bool sent, ) = recipient.call{value: amount}("");
        require(sent, "ETH transfer failed");

        emit Withdrawal(recipient, amount);
    }
}
