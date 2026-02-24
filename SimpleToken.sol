
pragma solidity ^0.8.28;

contract SimpleToken {
    address public owner;
    mapping(address => uint256) public balances;

    event Transfer(address indexed from, address indexed to, uint256 value);
    event Mint(address indexed to, uint256 value);
    event Burn(address indexed from, uint256 value);

    modifier onlyPositive(uint256 _value) {
        require(_value > 0, "Value must be positive");
        _;
    }

    modifier onlyEnough(uint256 _value) {
        require(balances[msg.sender] >= _value, "Insufficient balance");
        _;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this function");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    function mint(address _to, uint256 _value) public onlyOwner onlyPositive(_value) {
        balances[_to] += _value;
        emit Mint(_to, _value);
    }

    function burn(uint256 _value) public onlyOwner onlyEnough(_value) {
        balances[msg.sender] -= _value;
        emit Burn(msg.sender, _value);
    }

    function transfer(address _to, uint256 _value) public onlyPositive(_value) onlyEnough(_value) {
        balances[msg.sender] -= _value;
        balances[_to] += _value;
        emit Transfer(msg.sender, _to, _value);
    }
}
