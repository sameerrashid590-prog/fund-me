// SPDX-License-Identifier: MIT
  pragma solidity ^0.8.20;

  contract FundMe {

      address public owner;

      uint256 public constant MINIMUM_ETH = 0.01 ether;

      mapping(address => uint256) public contributions;

      constructor() {
          owner = msg.sender;
      }

      function fund() public payable {
          require(
              msg.value >= MINIMUM_ETH,
              "Minimum funding is 0.01 ETH"
          );

          contributions[msg.sender] += msg.value;
      }

      function getContribution(address wallet)
          public
          view
          returns (uint256)
      {
          return contributions[wallet];
      }

      function getContractBalance()
          public
          view
          returns (uint256)
      {
          return address(this).balance;
      }

      function withdraw() public {
          require(msg.sender == owner, "Only owner can withdraw");

          uint256 balance = address(this).balance;

          (bool success, ) = payable(owner).call{value: balance}("");

          require(success, "Withdrawal failed");
      }
  }
