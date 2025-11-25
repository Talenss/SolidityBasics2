pragma solidity ^0.8.8;

contract IfElse{
    function loo(uint x) public pure returns (uint){
        if (x < 10) {
            return 0;
        }
         else if (x < 20) {
            return 1;
         }
         else {
            return 2;
         }
    }
    function boo(uint _x) public pure returns (uint){
        return _x < 10 ? 1 : 2;
    }
} 