// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract FundMe {
    address payable public immutable owner = payable(msg.sender);
    mapping(address => uint256) public contributed;

    function fund() external payable {
        require(msg.value >= 0.01 ether, "Minimum 0.01 ETH");
        contributed[msg.sender] += msg.value;
    }

    function withdraw() external {
        require(msg.sender == owner, "Owner only");
        (bool sent,) = owner.call{value: address(this).balance}("");
        require(sent, "Withdrawal failed");
    }
}
