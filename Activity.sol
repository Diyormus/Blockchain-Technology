// SPDX-License-Identifier: MIT
pragma solidity ^0.8.3;

contract Quality{
    address public singeStakeHolder; // variable for initializing the stake holder 
    uint256 public qualityScore; // uint variable since the score can't be negative
    
    // reusable chunk of code
    modifier onlyStakeHolder(){
        require(msg.sender == singeStakeHolder, "Only Stake holder can have access");
        _;
    }

    // Event for external tracking
    event updateScore(uint256 newScore); // Event for external tracking

    constructor (address initialStakeHolder){
        require(initialStakeHolder != address(0), "Invalid initial stake holder");
        singeStakeHolder = initialStakeHolder;
        qualityScore = 0;
    }

    // function for updating quality score itself
    // external means function can be called outside the contract (visibility)
    // internal means function can be called within the current contract
    function updateQualityScore(uint256 newScore) external onlyStakeHolder{
        qualityScore = newScore;
        emit updateScore(qualityScore);
    }
}