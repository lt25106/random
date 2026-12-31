// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.20 <0.10.0;

// A local demo. The target is visible in contract storage.
contract GuessingGame {
    uint256 private immutable answer;
    uint256 public attempts;
    string public hint = "Guess a number between 0 and 100";
    bool public won;

    constructor() {
        answer = uint256(keccak256(abi.encode(block.prevrandao, address(this)))) % 101;
    }

    function guess(uint256 value) external {
        require(!won, "Game over");
        require(value <= 100, "Out of range");
        attempts++;
        if (value == answer) {
            hint = "Correct!";
            won = true;
        } else {
            hint = value < answer ? "Too low!" : "Too high!";
        }
    }
}
