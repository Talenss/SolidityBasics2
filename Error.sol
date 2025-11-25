pragma solidity ^0.8.8;

contract errorHandling{

mapping(address => uint256) public valueMapping;

function setValue(uint256 _value) public{
    //ensure the value being set is not zeroa
    require(_value !=0, "value cannot be zero");
    valueMapping[msg.sender] = _value;
}


// function to retrieve the value associated with the sender's address
function getValue() public view returns (uint256){
    //ensure the sender has set a value before retrieving
    require(valueMapping[msg.sender] != 0, "no value set for sender");
    return valueMapping[msg.sender];
}
}

