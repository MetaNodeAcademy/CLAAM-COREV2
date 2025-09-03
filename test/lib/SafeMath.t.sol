// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {SafeMath} from '../../src/lib/SafeMath.sol';
import {console} from "forge-std/console.sol";
import {Test} from 'forge-std/Test.sol';

contract SafeMathTest is Test {
    using SafeMath for uint;

    function testAdd() public {
        uint x = 1;
        uint y = 2;
        vm.startSnapshotGas('testAdd');
        uint z = x.add(y);
        vm.stopSnapshotGas();
        assert(z == 3);
        console.logUint(z);
    }

    function testSub() public {
        uint x = 2;
        uint y = 1;
        vm.startSnapshotGas('testSub');
        uint z = x.sub(y);
        vm.stopSnapshotGas();
        assert(z == 1);
    }

    function testMul() public {
        uint x = 2;
        uint y = 2;
        vm.startSnapshotGas('testMul');
        uint z = x.mul(y);
        vm.stopSnapshotGas();
        assert(z == 4);
    }
}
