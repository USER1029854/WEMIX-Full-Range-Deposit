// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0;

/// @title            Decompiled Contract
/// @author           Jonathan Becker <jonathan@jbecker.dev>
/// @custom:version   heimdall-rs v0.9.2
///
/// @notice           This contract was decompiled using the heimdall-rs decompiler.
///                     It was generated directly by tracing the EVM opcodes from this contract.
///                     As a result, it may not compile or even be valid solidity code.
///                     Despite this, it should be obvious what each function does. Overall
///                     logic should have been preserved throughout decompiling.
///
/// @custom:github    You can find the open-source decompiler here:
///                       https://heimdall.rs

contract DecompiledContract {
    uint256 public constant factory = 1289951454693769889233291133144286886154068059722;
    uint256 public constant WWEMIX = 716181651739399755273571314161459225592316304479;
    
    
    /// @custom:selector    0x1f00ca74
    /// @custom:signature   getAmountsIn(uint256 arg0, address[] arg1) public returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function getAmountsIn(uint256 arg0, address[] arg1) public returns (bytes memory) {
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(!((var_c + (uint248((arg1 << 0x05) + 0x3f))) > 0xffffffffffffffff) | ((var_c + (uint248((arg1 << 0x05) + 0x3f))) < var_c));
        uint256 var_c = var_c + (uint248((arg1 << 0x05) + 0x3f));
        require(!(0x20 + (0x04 + arg1)) < (0x20 + ((arg1 << 0x05) + (0x04 + arg1))));
        require((0x20 + (arg1)) == (address(0x20 + (arg1))));
        require(!var_c.length < 0x02);
        require(!var_c.length > 0xffffffffffffffff);
        var_c = var_c + (0x20 + (0x20 * var_c.length));
        require(!var_c.length);
        var_f = msg.data[4:4];
        require((var_c.length - 0x01) < var_c.length);
        require(!0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + var_c.length);
        return abi.encodePacked(0x20, var_c.length);
        require(((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + var_c.length) - 0x01) < var_c.length);
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + var_c.length) < var_c.length);
        require(!(address(var_i)) == (address(var_j)));
        require(address(var_i) < (address(var_j)));
        require(address(var_i));
        require(!(address(var_i)) == (address(var_j)));
        require(address(var_i) < (address(var_j)));
        require(address(var_i));
        var_c = 0x48 + var_c;
        require(address(keccak256(var_r)).code.length);
        (bool success, bytes memory ret0) = address(keccak256(var_r)).getReserves(); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x60);
        require(var_c.length == (uint112(var_c.length)));
        require(var_r == (uint112(var_r)));
        require(var_s == (uint32(var_s)));
        require(address(var_i) == (address(var_i)), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + var_c.length) < var_c.length, "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(var_j > 0, "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!(uint112(var_r) > 0), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(uint112(var_c.length) > 0, "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!((uint112(var_r)) & (var_j > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / (uint112(var_r))))), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
    }
    
    /// @custom:selector    0xd06ca61f
    /// @custom:signature   getAmountsOut(uint256 arg0, address[] arg1) public returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function getAmountsOut(uint256 arg0, address[] arg1) public returns (bytes memory) {
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(!((var_c + (uint248((arg1 << 0x05) + 0x3f))) > 0xffffffffffffffff) | ((var_c + (uint248((arg1 << 0x05) + 0x3f))) < var_c));
        uint256 var_c = var_c + (uint248((arg1 << 0x05) + 0x3f));
        require(!(0x20 + (0x04 + arg1)) < (0x20 + ((arg1 << 0x05) + (0x04 + arg1))));
        require((0x20 + (arg1)) == (address(0x20 + (arg1))));
        require(!var_c.length < 0x02);
        require(!var_c.length > 0xffffffffffffffff);
        var_c = var_c + (0x20 + (0x20 * var_c.length));
        require(!var_c.length);
        var_f = msg.data[4:4];
        require(!0 < (var_c.length - 0x01));
        return abi.encodePacked(0x20, var_c.length);
        require(!(address(var_f)) == (address(var_i)));
        require(address(var_f) < (address(var_i)));
        require(address(var_f));
        require(!(address(var_f)) == (address(var_i)));
        require(address(var_f) < (address(var_i)));
        require(address(var_f));
        var_c = 0x48 + var_c;
        require(address(keccak256(var_q)).code.length);
        (bool success, bytes memory ret0) = address(keccak256(var_q)).getReserves(); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x60);
        require(var_c.length == (uint112(var_c.length)));
        require(var_q == (uint112(var_q)));
        require(var_r == (uint32(var_r)));
        require(address(var_f) == (address(var_f)), "WeswapLibrary: INSUFFICIENT_INPUT_AMOUNT");
        require(var_f > 0, "WeswapLibrary: INSUFFICIENT_INPUT_AMOUNT");
        require(!(uint112(var_q) > 0), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(uint112(var_c.length) > 0, "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!(0x26f7 & (var_f > 0x0691ed299a02b86c3339c5205ccd35eb9f666cf8539000691ed299a02b86c3)), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!((0x26f7 * (var_f)) & (uint112(var_c.length) > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / (0x26f7 * (var_f))))), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!(0x2710 & (uint112(var_q) > 0x068db8bac710cb295e9e1b089a027525460aa64c2f837b4a2339c0ebedfa43)), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!((0x2710 * (uint112(var_q))) > (~(0x26f7 * (var_f)))), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require((0x2710 * (uint112(var_q))) + (0x26f7 * (var_f)), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
    }
    
    /// @custom:selector    0xbaa2abde
    /// @custom:signature   Unresolved_baa2abde(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_baa2abde(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x85f8c259
    /// @custom:signature   getAmountIn(uint256 arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function getAmountIn(uint256 arg0, uint256 arg1, uint256 arg2) public pure {
        require(arg0 > 0, "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!(arg1 > 0), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(arg2 > 0, "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!(arg1 & (arg0 > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / arg1))), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
    }
    
    /// @custom:selector    0x06fd4ac5
    /// @custom:signature   swapExactWEMIXForTokens(uint256 arg0, address[] arg1, address arg2, uint256 arg3) public payable returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function swapExactWEMIXForTokens(uint256 arg0, address[] arg1, address arg2, uint256 arg3) public payable returns (bytes memory) {
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(arg2 == (address(arg2)));
        require(!arg3 < block.timestamp);
        require(0 < (arg1));
        require(!(((0 + ((0x04 + arg1) + 0x20)) + 0x20) - (0 + ((0x04 + arg1) + 0x20))) < 0x20);
        require((0 + (arg1 + 0x20)) == (address(0 + (arg1 + 0x20))));
        require(address(0 + (arg1 + 0x20)) == 0x7d72b22a74a216af4a002a1095c8c707d6ec1c5f, "WeswapRouter: INSUFFICIENT_OUTPUT_AMOUNT");
        uint256 var_a = var_a + (0x20 + (0x20 * (arg1)));
        require(!(var_a.length < 0x02), "WeswapRouter: INSUFFICIENT_OUTPUT_AMOUNT");
        require(!(var_a.length > 0xffffffffffffffff), "WeswapRouter: INSUFFICIENT_OUTPUT_AMOUNT");
        var_a = var_a + (0x20 + (0x20 * var_a.length));
        require(!var_a.length, "WeswapRouter: INSUFFICIENT_OUTPUT_AMOUNT");
        var_c = msg.data[4:4];
        require(!(0 < (var_a.length - 0x01)), "WeswapRouter: INSUFFICIENT_OUTPUT_AMOUNT");
        require(!(var_a.length < 0x01), "WeswapRouter: INSUFFICIENT_OUTPUT_AMOUNT");
        require((var_a.length - 0x01) < var_a.length, "WeswapRouter: INSUFFICIENT_OUTPUT_AMOUNT");
        require(!(var_h < arg0), "WeswapRouter: INSUFFICIENT_OUTPUT_AMOUNT");
        require(address(0x7d72b22a74a216af4a002a1095c8c707d6ec1c5f).code.length);
        (bool success, bytes memory ret0) = address(0x7d72b22a74a216af4a002a1095c8c707d6ec1c5f).{ value: var_c }deposit(); // call
        require(0 < (arg1));
        require(!(((0 + ((0x04 + arg1) + 0x20)) + 0x20) - (0 + ((0x04 + arg1) + 0x20))) < 0x20);
        require((0 + (arg1 + 0x20)) == (address(0 + (arg1 + 0x20))));
        require(0x01 < (arg1));
        require(!(((0x20 + ((0x04 + arg1) + 0x20)) + 0x20) - (0x20 + ((0x04 + arg1) + 0x20))) < 0x20);
        require((0x20 + (arg1 + 0x20)) == (address(0x20 + (arg1 + 0x20))));
        require(!(address(0 + (arg1 + 0x20))) == (address(0x20 + (arg1 + 0x20))));
        require(address(0 + (arg1 + 0x20)) < (address(0x20 + (arg1 + 0x20))));
        require(address(0 + (arg1 + 0x20)));
        var_a = 0x48 + var_a;
        address var_u = address(keccak256(var_v));
        require(address(0x7d72b22a74a216af4a002a1095c8c707d6ec1c5f).code.length);
        (bool success, bytes memory ret0) = address(0x7d72b22a74a216af4a002a1095c8c707d6ec1c5f).{ value: 0 ether }Unresolved_a9059cbb(var_u); // call
        var_a = var_a + (uint248(ret0.length + 0x1f));
        require(!((var_a + ret0.length) - var_a) < 0x20);
        require(var_a.length == var_a.length);
        require(var_a.length);
        var_a = var_a + (0x20 + (0x20 * (arg1)));
        var_c = msg.data[36:36];
        require(!0 < (var_a.length - 0x01));
        return abi.encodePacked(0x20, var_a.length);
        require(!(address(var_c)) == (address(var_aa)));
        require(address(var_c) < (address(var_aa)));
        require(address(var_c));
        require(!(address(var_c)) == (address(var_aa)));
        require(address(var_c) < (address(var_aa)));
        require(address(var_c));
        var_a = 0x48 + var_a;
        require(address(keccak256(var_v)).code.length);
        (bool success, bytes memory ret0) = address(keccak256(var_v)).getReserves(); // staticcall
        var_a = var_a + (uint248(ret0.length + 0x1f));
        require(!((var_a + ret0.length) - var_a) < 0x60);
        require(var_a.length == (uint112(var_a.length)));
        require(var_v == (uint112(var_v)));
        require(var_ab == (uint32(var_ab)));
        require(address(var_c) == (address(var_c)), "WeswapLibrary: INSUFFICIENT_INPUT_AMOUNT");
        require(var_c > 0, "WeswapLibrary: INSUFFICIENT_INPUT_AMOUNT");
        require(!(uint112(var_v) > 0), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(uint112(var_a.length) > 0, "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!(0x26f7 & (var_c > 0x0691ed299a02b86c3339c5205ccd35eb9f666cf8539000691ed299a02b86c3)), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!((0x26f7 * (var_c)) & (uint112(var_a.length) > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / (0x26f7 * (var_c))))), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!(0x2710 & (uint112(var_v) > 0x068db8bac710cb295e9e1b089a027525460aa64c2f837b4a2339c0ebedfa43)), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!((0x2710 * (uint112(var_v))) > (~(0x26f7 * (var_c)))), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require((0x2710 * (uint112(var_v))) + (0x26f7 * (var_c)), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
    }
    
    /// @custom:selector    0x95c89bc9
    /// @custom:signature   swapTokensForExactWEMIX(uint256 arg0, uint256 arg1, address[] arg2, address arg3, uint256 arg4) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function swapTokensForExactWEMIX(uint256 arg0, uint256 arg1, address[] arg2, address arg3, uint256 arg4) public {
        require(!arg2 > 0xffffffffffffffff);
        require(!(arg2) > 0xffffffffffffffff);
        require(arg3 == (address(arg3)));
        require(!arg4 < block.timestamp);
        require(!(arg2) < 0x01);
        require((arg2 - 0x01) < (arg2));
        require(!(((0x20 * (arg2 - 0x01)) + ((0x04 + arg2) + 0x20) + 0x20) - ((0x20 * (arg2 - 0x01)) + ((0x04 + arg2) + 0x20))) < 0x20);
        require((0x20 * (arg2 - 0x01)) + (arg2 + 0x20) == (address((0x20 * (arg2 - 0x01)) + (arg2 + 0x20))));
        require(address((0x20 * (arg2 - 0x01)) + (arg2 + 0x20)) == 0x7d72b22a74a216af4a002a1095c8c707d6ec1c5f, "WeswapRouter: EXCESSIVE_INPUT_AMOUNT");
        uint256 var_a = var_a + (0x20 + (0x20 * (arg2)));
        require(!(var_a.length < 0x02), "WeswapRouter: EXCESSIVE_INPUT_AMOUNT");
        require(!(var_a.length > 0xffffffffffffffff), "WeswapRouter: EXCESSIVE_INPUT_AMOUNT");
        var_a = var_a + (0x20 + (0x20 * var_a.length));
        require(!var_a.length, "WeswapRouter: EXCESSIVE_INPUT_AMOUNT");
        var_c = msg.data[4:4];
        require((var_a.length - 0x01) < var_a.length, "WeswapRouter: EXCESSIVE_INPUT_AMOUNT");
        require(!(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + var_a.length), "WeswapRouter: EXCESSIVE_INPUT_AMOUNT");
        require(!(var_c > arg1), "WeswapRouter: EXCESSIVE_INPUT_AMOUNT");
        require(0 < (arg2));
        require(((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + var_a.length) - 0x01) < var_a.length);
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + var_a.length) < var_a.length);
        require(!(address(var_l)) == (address(var_m)));
        require(address(var_l) < (address(var_m)));
        require(address(var_l));
        require(!(address(var_l)) == (address(var_m)));
        require(address(var_l) < (address(var_m)));
        require(address(var_l));
        var_a = 0x48 + var_a;
        require(address(keccak256(var_v)).code.length);
        (bool success, bytes memory ret0) = address(keccak256(var_v)).getReserves(); // staticcall
        var_a = var_a + (uint248(ret0.length + 0x1f));
        require(!((var_a + ret0.length) - var_a) < 0x60);
        require(var_a.length == (uint112(var_a.length)));
        require(var_v == (uint112(var_v)));
        require(var_w == (uint32(var_w)));
        require(address(var_l) == (address(var_l)), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + var_a.length) < var_a.length, "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(var_m > 0, "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!(uint112(var_v) > 0), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(uint112(var_a.length) > 0, "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!((uint112(var_v)) & (var_m > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / (uint112(var_v))))), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
    }
    
    /// @custom:selector    0x81733276
    /// @custom:signature   Unresolved_81733276(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_81733276(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x2195995c
    /// @custom:signature   Unresolved_2195995c(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2195995c(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x41876647
    /// @custom:signature   swapExactTokensForWEMIX(uint256 arg0, uint256 arg1, address[] arg2, address arg3, uint256 arg4) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function swapExactTokensForWEMIX(uint256 arg0, uint256 arg1, address[] arg2, address arg3, uint256 arg4) public {
        require(!arg2 > 0xffffffffffffffff);
        require(!(arg2) > 0xffffffffffffffff);
        require(arg3 == (address(arg3)));
        require(!arg4 < block.timestamp);
        require(!(arg2) < 0x01);
        require((arg2 - 0x01) < (arg2));
        require(!(((0x20 * (arg2 - 0x01)) + ((0x04 + arg2) + 0x20) + 0x20) - ((0x20 * (arg2 - 0x01)) + ((0x04 + arg2) + 0x20))) < 0x20);
        require((0x20 * (arg2 - 0x01)) + (arg2 + 0x20) == (address((0x20 * (arg2 - 0x01)) + (arg2 + 0x20))));
        require(address((0x20 * (arg2 - 0x01)) + (arg2 + 0x20)) == 0x7d72b22a74a216af4a002a1095c8c707d6ec1c5f);
        uint256 var_a = var_a + (0x20 + (0x20 * (arg2)));
        require(!var_a.length < 0x02);
        require(!var_a.length > 0xffffffffffffffff);
        var_a = var_a + (0x20 + (0x20 * var_a.length));
        require(!var_a.length);
        var_c = msg.data[4:4];
        require(!0 < (var_a.length - 0x01));
        require(!(address(var_c)) == (address(var_h)));
        require(address(var_c) < (address(var_h)));
        require(address(var_c));
        require(!(address(var_c)) == (address(var_h)));
        require(address(var_c) < (address(var_h)));
        require(address(var_c));
        var_a = 0x48 + var_a;
        require(address(keccak256(var_q)).code.length);
        (bool success, bytes memory ret0) = address(keccak256(var_q)).getReserves(); // staticcall
        var_a = var_a + (uint248(ret0.length + 0x1f));
        require(!((var_a + ret0.length) - var_a) < 0x60);
        require(var_a.length == (uint112(var_a.length)));
        require(var_q == (uint112(var_q)));
        require(var_r == (uint32(var_r)));
        require(address(var_c) == (address(var_c)), "WeswapLibrary: INSUFFICIENT_INPUT_AMOUNT");
        require(var_c > 0, "WeswapLibrary: INSUFFICIENT_INPUT_AMOUNT");
        require(!(uint112(var_q) > 0), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(uint112(var_a.length) > 0, "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!(0x26f7 & (var_c > 0x0691ed299a02b86c3339c5205ccd35eb9f666cf8539000691ed299a02b86c3)), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!((0x26f7 * (var_c)) & (uint112(var_a.length) > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / (0x26f7 * (var_c))))), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!(0x2710 & (uint112(var_q) > 0x068db8bac710cb295e9e1b089a027525460aa64c2f837b4a2339c0ebedfa43)), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!((0x2710 * (uint112(var_q))) > (~(0x26f7 * (var_c)))), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require((0x2710 * (uint112(var_q))) + (0x26f7 * (var_c)), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
    }
    
    /// @custom:selector    0xf15a282f
    /// @custom:signature   Unresolved_f15a282f(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f15a282f(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x3cabe617
    /// @custom:signature   swapWEMIXForExactTokens(uint256 arg0, address[] arg1, address arg2, uint256 arg3) public payable returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function swapWEMIXForExactTokens(uint256 arg0, address[] arg1, address arg2, uint256 arg3) public payable returns (bytes memory) {
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(arg2 == (address(arg2)));
        require(!arg3 < block.timestamp);
        require(0 < (arg1));
        require(!(((0 + ((0x04 + arg1) + 0x20)) + 0x20) - (0 + ((0x04 + arg1) + 0x20))) < 0x20);
        require((0 + (arg1 + 0x20)) == (address(0 + (arg1 + 0x20))));
        require(address(0 + (arg1 + 0x20)) == 0x7d72b22a74a216af4a002a1095c8c707d6ec1c5f, "WeswapRouter: EXCESSIVE_INPUT_AMOUNT");
        uint256 var_a = var_a + (0x20 + (0x20 * (arg1)));
        require(!(var_a.length < 0x02), "WeswapRouter: EXCESSIVE_INPUT_AMOUNT");
        require(!(var_a.length > 0xffffffffffffffff), "WeswapRouter: EXCESSIVE_INPUT_AMOUNT");
        var_a = var_a + (0x20 + (0x20 * var_a.length));
        require(!var_a.length, "WeswapRouter: EXCESSIVE_INPUT_AMOUNT");
        var_c = msg.data[4:4];
        require((var_a.length - 0x01) < var_a.length, "WeswapRouter: EXCESSIVE_INPUT_AMOUNT");
        require(!(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + var_a.length), "WeswapRouter: EXCESSIVE_INPUT_AMOUNT");
        require(!(var_c > msg.value), "WeswapRouter: EXCESSIVE_INPUT_AMOUNT");
        require(address(0x7d72b22a74a216af4a002a1095c8c707d6ec1c5f).code.length);
        (bool success, bytes memory ret0) = address(0x7d72b22a74a216af4a002a1095c8c707d6ec1c5f).{ value: var_c }deposit(); // call
        require(0 < (arg1));
        require(!(((0 + ((0x04 + arg1) + 0x20)) + 0x20) - (0 + ((0x04 + arg1) + 0x20))) < 0x20);
        require((0 + (arg1 + 0x20)) == (address(0 + (arg1 + 0x20))));
        require(0x01 < (arg1));
        require(!(((0x20 + ((0x04 + arg1) + 0x20)) + 0x20) - (0x20 + ((0x04 + arg1) + 0x20))) < 0x20);
        require((0x20 + (arg1 + 0x20)) == (address(0x20 + (arg1 + 0x20))));
        require(!(address(0 + (arg1 + 0x20))) == (address(0x20 + (arg1 + 0x20))));
        require(address(0 + (arg1 + 0x20)) < (address(0x20 + (arg1 + 0x20))));
        require(address(0 + (arg1 + 0x20)));
        var_a = 0x48 + var_a;
        address var_t = address(keccak256(var_u));
        require(address(0x7d72b22a74a216af4a002a1095c8c707d6ec1c5f).code.length);
        (bool success, bytes memory ret0) = address(0x7d72b22a74a216af4a002a1095c8c707d6ec1c5f).{ value: 0 ether }Unresolved_a9059cbb(var_t); // call
        var_a = var_a + (uint248(ret0.length + 0x1f));
        require(!(((var_a + ret0.length) - var_a) < 0x20), "TransferHelper::safeTransferWEMIX: WEMIX transfer failed");
        require(var_a.length == var_a.length, "TransferHelper::safeTransferWEMIX: WEMIX transfer failed");
        require(var_a.length, "TransferHelper::safeTransferWEMIX: WEMIX transfer failed");
        var_a = var_a + (0x20 + (0x20 * (arg1)));
        var_c = msg.data[36:36];
        require(!(0 < (var_a.length - 0x01)), "TransferHelper::safeTransferWEMIX: WEMIX transfer failed");
        require(!(msg.value > (var_c)), "TransferHelper::safeTransferWEMIX: WEMIX transfer failed");
        require(!(msg.value < (var_c)), "TransferHelper::safeTransferWEMIX: WEMIX transfer failed");
        var_a = var_a + 0x20;
        require(!(0 > var_a.length), "TransferHelper::safeTransferWEMIX: WEMIX transfer failed");
        (bool success, bytes memory ret0) = address(msg.sender).transfer(msg.value - (var_c));
        require(ret0.length == 0, "TransferHelper::safeTransferWEMIX: WEMIX transfer failed");
        return abi.encodePacked(0x20, var_a.length);
        require(((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + var_a.length) - 0x01) < var_a.length);
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + var_a.length) < var_a.length);
        require(!(address(var_ae)) == (address(var_af)));
        require(address(var_ae) < (address(var_af)));
        require(address(var_ae));
        require(!(address(var_ae)) == (address(var_af)));
        require(address(var_ae) < (address(var_af)));
        require(address(var_ae));
        var_a = 0x48 + var_a;
        require(address(keccak256(var_u)).code.length);
        (bool success, bytes memory ret0) = address(keccak256(var_u)).getReserves(); // staticcall
        var_a = var_a + (uint248(ret0.length + 0x1f));
        require(!((var_a + ret0.length) - var_a) < 0x60);
        require(var_a.length == (uint112(var_a.length)));
        require(var_u == (uint112(var_u)));
        require(var_ag == (uint32(var_ag)));
        require(address(var_ae) == (address(var_ae)), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + var_a.length) < var_a.length, "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(var_af > 0, "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!(uint112(var_u) > 0), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(uint112(var_a.length) > 0, "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!((uint112(var_u)) & (var_af > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / (uint112(var_u))))), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
    }
    
    /// @custom:selector    0x054d50d4
    /// @custom:signature   getAmountOut(uint256 arg0, uint256 arg1, uint256 arg2) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function getAmountOut(uint256 arg0, uint256 arg1, uint256 arg2) public pure returns (uint256) {
        require(arg0 > 0, "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!(arg1 > 0), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(arg2 > 0, "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!(0x26f7 & (arg0 > 0x0691ed299a02b86c3339c5205ccd35eb9f666cf8539000691ed299a02b86c3)), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!((0x26f7 * arg0) & (arg2 > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / (0x26f7 * arg0)))), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!(0x2710 & (arg1 > 0x068db8bac710cb295e9e1b089a027525460aa64c2f837b4a2339c0ebedfa43)), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!((0x2710 * arg1) > (~(0x26f7 * arg0))), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require((0x2710 * arg1) + (0x26f7 * arg0), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        return ((0x26f7 * arg0) * arg2) / ((0x2710 * arg1) + (0x26f7 * arg0));
    }
    
    /// @custom:selector    0x8803dbee
    /// @custom:signature   swapTokensForExactTokens(uint256 arg0, uint256 arg1, address[] arg2, address arg3, uint256 arg4) public returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function swapTokensForExactTokens(uint256 arg0, uint256 arg1, address[] arg2, address arg3, uint256 arg4) public returns (bytes memory) {
        require(!arg2 > 0xffffffffffffffff);
        require(!(arg2) > 0xffffffffffffffff);
        require(arg3 == (address(arg3)));
        require(!(arg4 < block.timestamp), "WeswapRouter: EXCESSIVE_INPUT_AMOUNT");
        uint256 var_a = var_a + (0x20 + (0x20 * (arg2)));
        uint256 var_b = (arg2);
        require(!(var_a.length < 0x02), "WeswapRouter: EXCESSIVE_INPUT_AMOUNT");
        require(!(var_a.length > 0xffffffffffffffff), "WeswapRouter: EXCESSIVE_INPUT_AMOUNT");
        var_a = var_a + (0x20 + (0x20 * var_a.length));
        require(!var_a.length, "WeswapRouter: EXCESSIVE_INPUT_AMOUNT");
        var_c = msg.data[4:4];
        require((var_a.length - 0x01) < var_a.length, "WeswapRouter: EXCESSIVE_INPUT_AMOUNT");
        require(!(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + var_a.length), "WeswapRouter: EXCESSIVE_INPUT_AMOUNT");
        require(!(var_c > arg1), "WeswapRouter: EXCESSIVE_INPUT_AMOUNT");
        require(0 < (arg2));
        require(!(((0 + ((0x04 + arg2) + 0x20)) + 0x20) - (0 + ((0x04 + arg2) + 0x20))) < 0x20);
        require((0 + (arg2 + 0x20)) == (address(0 + (arg2 + 0x20))));
        require(0 < (arg2));
        require(!(((0 + ((0x04 + arg2) + 0x20)) + 0x20) - (0 + ((0x04 + arg2) + 0x20))) < 0x20);
        require((0 + (arg2 + 0x20)) == (address(0 + (arg2 + 0x20))));
        require(0x01 < (arg2));
        require(!(((0x20 + ((0x04 + arg2) + 0x20)) + 0x20) - (0x20 + ((0x04 + arg2) + 0x20))) < 0x20);
        require((0x20 + (arg2 + 0x20)) == (address(0x20 + (arg2 + 0x20))));
        require(!(address(0 + (arg2 + 0x20)) == (address(0x20 + (arg2 + 0x20)))), "TransferHelper::transferFrom: transferFrom failed");
        require(address(0 + (arg2 + 0x20)) < (address(0x20 + (arg2 + 0x20))), "TransferHelper::transferFrom: transferFrom failed");
        require(address(0 + (arg2 + 0x20)), "TransferHelper::transferFrom: transferFrom failed");
        var_a = 0x48 + var_a;
        var_a = 0x55 + (0x20 + var_a);
        var_a = var_a + 0x84;
        require(!(0 > var_a.length), "TransferHelper::transferFrom: transferFrom failed");
        (bool success, bytes memory ret0) = address(0 + (arg2 + 0x20)).transfer(0);
        require(ret0.length == 0, "TransferHelper::transferFrom: transferFrom failed");
        var_a = var_a + (0x20 + (0x20 * (arg2)));
        var_c = msg.data[36:36];
        require(!0 < (var_a.length - 0x01));
        return abi.encodePacked(0x20, var_a.length);
        require(!var_af);
        require(!((0x80 + var_af) - 0x80) < 0x20);
        require(var_b == var_b);
        require(var_b, "TransferHelper::transferFrom: transferFrom failed");
        var_a = var_a + (uint248(ret0.length + 0x3f));
        if (!var_a.length) {
        }
        require(((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + var_a.length) - 0x01) < var_a.length);
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + var_a.length) < var_a.length);
        require(!(address(var_ai)) == (address(var_aj)));
        require(address(var_ai) < (address(var_aj)));
        require(address(var_ai));
        require(!(address(var_ai)) == (address(var_aj)));
        require(address(var_ai) < (address(var_aj)));
        require(address(var_ai));
        var_a = 0x48 + var_a;
        require(address(keccak256(var_u)).code.length);
        (bool success, bytes memory ret0) = address(keccak256(var_u)).getReserves(); // staticcall
        var_a = var_a + (uint248(ret0.length + 0x1f));
        require(!((var_a + ret0.length) - var_a) < 0x60);
        require(var_a.length == (uint112(var_a.length)));
        require(var_u == (uint112(var_u)));
        require(var_ak == (uint32(var_ak)));
        require(address(var_ai) == (address(var_ai)), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + var_a.length) < var_a.length, "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(var_aj > 0, "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!(uint112(var_u) > 0), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(uint112(var_a.length) > 0, "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!((uint112(var_u)) & (var_aj > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / (uint112(var_u))))), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
    }
    
    /// @custom:selector    0xb168df13
    /// @custom:signature   Unresolved_b168df13(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b168df13(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xad615dec
    /// @custom:signature   quote(uint256 arg0, uint256 arg1, uint256 arg2) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function quote(uint256 arg0, uint256 arg1, uint256 arg2) public pure returns (uint256) {
        require(arg0 > 0, "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!(arg1 > 0), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(arg2 > 0, "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!(arg0 & (arg2 > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / arg0))), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(arg1, "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        return (arg0 * arg2) / arg1;
    }
    
    /// @custom:selector    0xe8e33700
    /// @custom:signature   Unresolved_e8e33700(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e8e33700(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x38ed1739
    /// @custom:signature   swapExactTokensForTokens(uint256 arg0, uint256 arg1, address[] arg2, address arg3, uint256 arg4) public returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function swapExactTokensForTokens(uint256 arg0, uint256 arg1, address[] arg2, address arg3, uint256 arg4) public returns (bytes memory) {
        require(!arg2 > 0xffffffffffffffff);
        require(!(arg2) > 0xffffffffffffffff);
        require(arg3 == (address(arg3)));
        require(!(arg4 < block.timestamp), "WeswapRouter: INSUFFICIENT_OUTPUT_AMOUNT");
        uint256 var_a = var_a + (0x20 + (0x20 * (arg2)));
        uint256 var_b = (arg2);
        require(!(var_a.length < 0x02), "WeswapRouter: INSUFFICIENT_OUTPUT_AMOUNT");
        require(!(var_a.length > 0xffffffffffffffff), "WeswapRouter: INSUFFICIENT_OUTPUT_AMOUNT");
        var_a = var_a + (0x20 + (0x20 * var_a.length));
        require(!var_a.length, "WeswapRouter: INSUFFICIENT_OUTPUT_AMOUNT");
        var_c = msg.data[4:4];
        require(!(0 < (var_a.length - 0x01)), "WeswapRouter: INSUFFICIENT_OUTPUT_AMOUNT");
        require(!(var_a.length < 0x01), "WeswapRouter: INSUFFICIENT_OUTPUT_AMOUNT");
        require((var_a.length - 0x01) < var_a.length, "WeswapRouter: INSUFFICIENT_OUTPUT_AMOUNT");
        require(!(var_h < arg1), "WeswapRouter: INSUFFICIENT_OUTPUT_AMOUNT");
        require(0 < (arg2));
        require(!(((0 + ((0x04 + arg2) + 0x20)) + 0x20) - (0 + ((0x04 + arg2) + 0x20))) < 0x20);
        require((0 + (arg2 + 0x20)) == (address(0 + (arg2 + 0x20))));
        require(0 < (arg2));
        require(!(((0 + ((0x04 + arg2) + 0x20)) + 0x20) - (0 + ((0x04 + arg2) + 0x20))) < 0x20);
        require((0 + (arg2 + 0x20)) == (address(0 + (arg2 + 0x20))));
        require(0x01 < (arg2));
        require(!(((0x20 + ((0x04 + arg2) + 0x20)) + 0x20) - (0x20 + ((0x04 + arg2) + 0x20))) < 0x20);
        require((0x20 + (arg2 + 0x20)) == (address(0x20 + (arg2 + 0x20))));
        require(!(address(0 + (arg2 + 0x20)) == (address(0x20 + (arg2 + 0x20)))), "TransferHelper::transferFrom: transferFrom failed");
        require(address(0 + (arg2 + 0x20)) < (address(0x20 + (arg2 + 0x20))), "TransferHelper::transferFrom: transferFrom failed");
        require(address(0 + (arg2 + 0x20)), "TransferHelper::transferFrom: transferFrom failed");
        var_a = 0x48 + var_a;
        var_a = 0x55 + (0x20 + var_a);
        var_a = var_a + 0x84;
        require(!(0 > var_a.length), "TransferHelper::transferFrom: transferFrom failed");
        (bool success, bytes memory ret0) = address(0 + (arg2 + 0x20)).transfer(0);
        require(ret0.length == 0, "TransferHelper::transferFrom: transferFrom failed");
        var_a = var_a + (0x20 + (0x20 * (arg2)));
        var_c = msg.data[36:36];
        require(!0 < (var_a.length - 0x01));
        return abi.encodePacked(0x20, var_a.length);
        require(!var_ag);
        require(!((0x80 + var_ag) - 0x80) < 0x20);
        require(var_b == var_b);
        require(var_b, "TransferHelper::transferFrom: transferFrom failed");
        var_a = var_a + (uint248(ret0.length + 0x3f));
        if (!var_a.length) {
        }
        require(!(address(var_c)) == (address(var_aj)));
        require(address(var_c) < (address(var_aj)));
        require(address(var_c));
        require(!(address(var_c)) == (address(var_aj)));
        require(address(var_c) < (address(var_aj)));
        require(address(var_c));
        var_a = 0x48 + var_a;
        require(address(keccak256(var_v)).code.length);
        (bool success, bytes memory ret0) = address(keccak256(var_v)).getReserves(); // staticcall
        var_a = var_a + (uint248(ret0.length + 0x1f));
        require(!((var_a + ret0.length) - var_a) < 0x60);
        require(var_a.length == (uint112(var_a.length)));
        require(var_v == (uint112(var_v)));
        require(var_ak == (uint32(var_ak)));
        require(address(var_c) == (address(var_c)), "WeswapLibrary: INSUFFICIENT_INPUT_AMOUNT");
        require(var_c > 0, "WeswapLibrary: INSUFFICIENT_INPUT_AMOUNT");
        require(!(uint112(var_v) > 0), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(uint112(var_a.length) > 0, "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!(0x26f7 & (var_c > 0x0691ed299a02b86c3339c5205ccd35eb9f666cf8539000691ed299a02b86c3)), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!((0x26f7 * (var_c)) & (uint112(var_a.length) > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / (0x26f7 * (var_c))))), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!(0x2710 & (uint112(var_v) > 0x068db8bac710cb295e9e1b089a027525460aa64c2f837b4a2339c0ebedfa43)), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require(!((0x2710 * (uint112(var_v))) > (~(0x26f7 * (var_c)))), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
        require((0x2710 * (uint112(var_v))) + (0x26f7 * (var_c)), "WeswapLibrary: INSUFFICIENT_LIQUIDITY");
    }
}