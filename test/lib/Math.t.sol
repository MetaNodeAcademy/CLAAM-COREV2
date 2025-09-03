// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Math} from "../../src/lib/Math.sol";
import {Test} from "forge-std/Test.sol";

contract MathTest is Test{

    using Math for uint;  

    uint x;
    uint y;

    function test_min() public{
        x = 0;
        y = 1;
        vm.startSnapshotGas("math_min");
        uint z =  x.min(y);
        vm.stopSnapshotGas();
        assert(z == x);
    }

    function test_sqrt() public{
        uint e = 2;
        vm.startSnapshotGas("math_sqrt");
        uint z = e.sqrt();
        vm.stopSnapshotGas();
        assert(z == 1);
    }

}