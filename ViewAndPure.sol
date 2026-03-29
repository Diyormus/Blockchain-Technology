// SPDX-License-Identifier: MIT
pragma solidity ^0.8.3;

contract ViewAndPure {
    uint public x = 1;

    // Promise not to modify the state.
    // view means to make it immutable, but it can read blockchain
    function addToX(uint y) public view returns (uint) {
        return x + y;
    }

    // Promise not to modify or read from the state.
    // pure means work with local variables and its inputs
    function add(uint i, uint j) public pure returns (uint) {
        return i + j;
    }
}