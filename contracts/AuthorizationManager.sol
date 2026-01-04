// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/*
 * AuthorizationManager
 * --------------------
 * - Validates withdrawal permissions
 * - Ensures each authorization is used exactly once
 * - Does NOT move funds
 */
contract AuthorizationManager {

    // authorizationHash => used or not
    mapping(bytes32 => bool) public usedAuthorizations;

    // Emitted when an authorization is consumed
    event AuthorizationConsumed(bytes32 indexed authHash);

    /*
     * verifyAuthorization
     * -------------------
     * Called ONLY by the vault
     *
     * Parameters bind the permission to:
     * - vault address
     * - recipient
     * - amount
     * - chain id
     * - unique nonce
     */
    function verifyAuthorization(
        address vault,
        address recipient,
        uint256 amount,
        uint256 chainId,
        bytes32 nonce
    ) external returns (bool) {

        // Create deterministic authorization hash
        bytes32 authHash = keccak256(
            abi.encodePacked(
                vault,
                recipient,
                amount,
                chainId,
                nonce
            )
        );

        // Ensure authorization is not reused
        require(
            !usedAuthorizations[authHash],
            "Authorization already used"
        );

        // Mark authorization as used (IMPORTANT: before returning)
        usedAuthorizations[authHash] = true;

        emit AuthorizationConsumed(authHash);

        return true;
    }
}
