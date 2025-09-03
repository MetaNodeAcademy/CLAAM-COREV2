// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {console} from "forge-std/console.sol";
import {Test} from "forge-std/Test.sol";
import {UniswapV2Pair} from "../src/UniswapV2Pair.sol";

contract UniswapV2PairTest is Test {
    UniswapV2Pair public uniswapV2Pair;

    function getReservesTest() public view{
        (uint112 _reserve0, uint112 _reserve1, uint32 _blockTimestampLast) = uniswapV2Pair.getReserves();
        console.logUint(_reserve0);
        console.logUint(_reserve1);
        console.logUint(_blockTimestampLast);
    }


}
