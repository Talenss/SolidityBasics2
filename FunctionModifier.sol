pragma solidity ^0.8.8;

contract errorHandling{

mapping(address => uint256) public valueMapping;

modifier nonZeroValue(uint256 _value){
     require(_value !=0, "value cannot be zero");
     _;
}
    modifier valuHasBeenSet(){
    require(valueMapping[msg.sender] != 0, "no value set for sender"); 
    _;  
    }

    function setValue(uint256 _value) public nonZeroValue(_value){
        valueMapping[msg.sender] = _value;
    }
}