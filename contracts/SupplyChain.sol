// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SupplyChain {
    struct Product {
        uint id;
        string name;
        string location;
        address owner;
    }

    mapping(uint => Product) public products;
    uint public productCounter;

    function createProduct(string memory name, string memory location) public {
        products[productCounter] = Product(productCounter, name, location, msg.sender);
        productCounter++;
    }

    function transferOwnership(uint productId, address newOwner, string memory newLocation) public {
        require(msg.sender == products[productId].owner, "Not owner");
        products[productId].owner = newOwner;
        products[productId].location = newLocation;
    }
}
