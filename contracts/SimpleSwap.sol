// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract SimpleSwap {
    IERC20 public tokenA;
    IERC20 public tokenB;

    uint256 public reserveA;
    uint256 public reserveB;

    address public owner;

    constructor(address _tokenA, address _tokenB) {
        tokenA = IERC20(_tokenA);
        tokenB = IERC20(_tokenB);
        owner = msg.sender;
    }

    function addLiquidity(uint256 amountA, uint256 amountB) external {
        require(amountA > 0 && amountB > 0, "amounts>0");
        require(tokenA.transferFrom(msg.sender, address(this), amountA), "A transfer failed");
        require(tokenB.transferFrom(msg.sender, address(this), amountB), "B transfer failed");

        reserveA += amountA;
        reserveB += amountB;
    }

    function swapAtoB(uint256 amountA) external {
        require(amountA > 0, "amount=0");
        require(tokenA.transferFrom(msg.sender, address(this), amountA), "A transfer failed");

        uint256 amountB = getOutput(amountA, reserveA, reserveB);
        require(amountB <= reserveB, "not enough B reserve");

        reserveA += amountA;
        reserveB -= amountB;

        require(tokenB.transfer(msg.sender, amountB), "B send failed");
    }

    function swapBtoA(uint256 amountB) external {
        require(amountB > 0, "amount=0");
        require(tokenB.transferFrom(msg.sender, address(this), amountB), "B transfer failed");

        uint256 amountA = getOutput(amountB, reserveB, reserveA);
        require(amountA <= reserveA, "not enough A reserve");

        reserveB += amountB;
        reserveA -= amountA;

        require(tokenA.transfer(msg.sender, amountA), "A send failed");
    }

    function getOutput(
        uint256 input,
        uint256 reserveIn,
        uint256 reserveOut
    ) public pure returns (uint256) {
        uint256 inputWithFee = input * 997;
        uint256 num = inputWithFee * reserveOut;
        uint256 den = reserveIn * 1000 + inputWithFee;
        return num / den;
    }

    function getReserves() external view returns (uint256, uint256) {
        return (reserveA, reserveB);
    }
}
