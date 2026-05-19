// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ERC721Token {
    string public name;
    string public symbol;
    uint256 public totalSupply;
    
    mapping(uint256 => address) public tokenOwner;
    mapping(address => uint256) public balanceOf;
    mapping(uint256 => address) public tokenApprovals;
    mapping(address => mapping(address => bool)) public operatorApprovals;
    mapping(uint256 => string) public tokenURI;
    
    event Transfer(address indexed from, address indexed to, uint256 indexed tokenId);
    event Approval(address indexed owner, address indexed approved, uint256 indexed tokenId);
    event ApprovalForAll(address indexed owner, address indexed operator, bool approved);

    constructor(string memory _name, string memory _symbol) {
        name = _name;
        symbol = _symbol;
        totalSupply = 0;
    }

    function mint(address to, uint256 tokenId, string memory _tokenURI) public returns (bool) {
        require(to != address(0), "Cannot mint to zero address");
        require(tokenOwner[tokenId] == address(0), "Token already exists");
        
        tokenOwner[tokenId] = to;
        balanceOf[to]++;
        tokenURI[tokenId] = _tokenURI;
        totalSupply++;
        
        emit Transfer(address(0), to, tokenId);
        return true;
    }

    function transferFrom(address from, address to, uint256 tokenId) public returns (bool) {
        require(from != address(0), "Invalid from address");
        require(to != address(0), "Invalid to address");
        require(tokenOwner[tokenId] == from, "Not the owner");
        require(
            msg.sender == from || msg.sender == tokenApprovals[tokenId] || operatorApprovals[from][msg.sender],
            "Not authorized"
        );

        balanceOf[from]--;
        balanceOf[to]++;
        tokenOwner[tokenId] = to;
        tokenApprovals[tokenId] = address(0);
        
        emit Transfer(from, to, tokenId);
        return true;
    }

    function safeTransferFrom(address from, address to, uint256 tokenId) public returns (bool) {
        return transferFrom(from, to, tokenId);
    }

    function approve(address to, uint256 tokenId) public {
        address owner = tokenOwner[tokenId];
        require(msg.sender == owner || operatorApprovals[owner][msg.sender], "Not authorized");
        tokenApprovals[tokenId] = to;
        emit Approval(owner, to, tokenId);
    }

    function setApprovalForAll(address operator, bool approved) public {
        require(operator != msg.sender, "Cannot approve yourself");
        operatorApprovals[msg.sender][operator] = approved;
        emit ApprovalForAll(msg.sender, operator, approved);
    }

    function getApproved(uint256 tokenId) public view returns (address) {
        require(tokenOwner[tokenId] != address(0), "Token does not exist");
        return tokenApprovals[tokenId];
    }

    function isApprovedForAll(address owner, address operator) public view returns (bool) {
        return operatorApprovals[owner][operator];
    }

    function ownerOf(uint256 tokenId) public view returns (address) {
        address owner = tokenOwner[tokenId];
        require(owner != address(0), "Token does not exist");
        return owner;
    }
}
