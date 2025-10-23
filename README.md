## ERC20 Token Project

This project demonstrates how to create an ERC20 token from scratch and with OpenZeppelin’s standard library using Foundry.
It includes a manual token implementation for educational purposes and a production-ready ERC20 contract built on OpenZeppelin’s secure contracts.

## ManualToken.sol

A basic ERC20-like token implemented manually to understand:

How balances are stored using mapping(address => uint)

How transfers update balances

How require is used for safety checks
This contract does not fully comply with the ERC20 standard, but serves as a good learning example.

## OurToken.sol

A fully compliant ERC20 token based on OpenZeppelin’s ERC20 implementation.
It inherits the standard logic from @openzeppelin/contracts/token/ERC20/ERC20.sol and adds a constructor to mint the initial supply.


## Installation & Setup
Prerequisites

[Foundry](https://book.getfoundry.sh/getting-started/installation) installed  

**Clone the repo:**

```bash
git clone https://github.com/Chimajax/foundry-erc20.git
cd foundry-erc20
````

Install dependencies:

```bash
forge install
```

Build contracts:

```bash
forge build
```



Node.js (optional, if using other build tools)

**OpenZeppelin Contracts library**

Install dependencies
```bash
forge install OpenZeppelin/openzeppelin-contracts
```



## My Token Details
| Property         | Value                                |
| ---------------- | ------------------------------------ |
| **Name**         | Chimajax                             |
| **Symbol**       | CHJX                                 |
| **Decimals**     | 18                                   |
| **Total Supply** | 100 CHJX (modifiable in constructor) |


## License

This project is licensed under the MIT License — see the SPDX identifier in each Solidity file:
