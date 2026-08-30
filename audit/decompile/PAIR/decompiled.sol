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
    uint256 public constant MINIMUM_LIQUIDITY = 1000;
    uint256 public constant PERMIT_TYPEHASH = 49955707469362902507454157297736832118868343942642399513960811609542965143241;
    uint256 public constant decimals = 18;
    
    address public factory;
    bytes public getReserves;
    uint256 public fopwCDKKK;
    bytes32 store_m;
    uint256 public totalSupply;
    bytes32 store_e;
    bytes32 store_a;
    mapping(bytes32 => bytes32) storage_map_b;
    address public token1;
    uint256 public price0CumulativeLast;
    address public token0;
    uint256 public kLast;
    uint256 public price1CumulativeLast;
    mapping(bytes32 => bytes32) storage_map_k;
    address public userInfoContract;
    
    event Approval(address, address, uint256);
    event Sync(uint112, uint112);
    event UpdateUsers(address, address);
    event Paused(address);
    event Unpaused(address);
    event Transfer(address, address, uint256);
    
    /// @custom:selector    0x06fdde03
    /// @custom:signature   name() public view returns (string memory)
    function name() public view returns (string memory) {
        if (store_a) {
            if (!(store_a) == ((store_a >> 0x01) < 0x20)) {
                uint256 var_c = var_c + (0x20 + (((0x1f + (store_a >> 0x01)) / 0x20) * 0x20));
                if (store_a) {
                    if (!(store_a) == ((store_a >> 0x01) < 0x20)) {
                        if (!store_a >> 0x01) {
                            if (0x1f < (store_a >> 0x01)) {
                                uint256 var_a = 0;
                                if ((0x20 + var_c) + (store_a >> 0x01) > (0x20 + (0x20 + var_c))) {
                                    if (!0 > var_c.length) {
                                        return abi.encodePacked(0x20, var_c.length);
                                        return abi.encodePacked(0x20, var_c.length);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xd505accf
    /// @custom:signature   Unresolved_d505accf(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d505accf(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x3b3c9014
    /// @custom:signature   updateUserInfoContract(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function updateUserInfoContract(address arg0) public payable {
        require(arg0 == (address(arg0)));
        address var_b = msg.sender;
        require(address(factory / 0x0100).code.length);
        (bool success, bytes memory ret0) = address(factory / 0x0100).Unresolved_9b19251a(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), "WeswapPair::onlyWhitelist: INVALID_CALLER");
        require(var_c.length == var_c.length, "WeswapPair::onlyWhitelist: INVALID_CALLER");
        require(var_c.length, "WeswapPair::onlyWhitelist: INVALID_CALLER");
        userInfoContract = (address(arg0)) | (uint96(userInfoContract));
        emit UpdateUsers(address(userInfoContract), address(arg0));
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x485cc955
    /// @custom:signature   Unresolved_485cc955(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_485cc955(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x022c0d9f
    /// @custom:signature   Unresolved_022c0d9f(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_022c0d9f(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public payable {
        require(arg2 == (address(arg2)));
        require(!arg3 > 0xffffffffffffffff);
        require(!(arg3) > 0xffffffffffffffff);
        require(0x01 == store_e);
        store_e = 0;
        var_a = 0x9b19251a00000000000000000000000000000000000000000000000000000000;
        address var_b = msg.sender;
        require(address(factory / 0x0100).code.length);
        (bool success, bytes memory ret0) = address(factory / 0x0100).Unresolved_9b19251a(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), "Pausable: paused");
        require(var_c.length == var_c.length, "Pausable: paused");
        require(!var_c.length, "Pausable: paused");
        require(!(bytes1(factory)), "Pausable: paused");
        require(arg0 > 0, "Weswap: TRANSFER_FAILED");
        require(arg0 > 0, "Weswap: TRANSFER_FAILED");
        require(!(arg0 < (uint112(getReserves))), "Weswap: TRANSFER_FAILED");
        require(arg1 < (uint112(getReserves / 0x010000000000000000000000000000)), "Weswap: TRANSFER_FAILED");
        require(address(token0) == (address(arg2)), "Weswap: TRANSFER_FAILED");
        require(!(address(arg2) == (address(token1))), "Weswap: TRANSFER_FAILED");
        require(!arg0, "Weswap: TRANSFER_FAILED");
        var_c = 0x40 + var_c;
        var_c = var_c + 0x64;
        require(!(0 > var_c.length), "Weswap: TRANSFER_FAILED");
        (bool success, bytes memory ret0) = address(token0).transfer(0);
        require(ret0.length == 0, "Weswap: TRANSFER_FAILED");
        require(!arg1);
        require(!arg3);
        address var_p = address(msg.sender);
        uint256 var_u = 0;
        require(address(arg2).code.length);
        (bool success, bytes memory ret0) = address(arg2).{ value: var_u ether }Unresolved_2ca0e442(var_p); // call
        var_p = address(this);
        require(address(token0).code.length);
        (bool success, bytes memory ret0) = address(token0).Unresolved_70a08231(var_p); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        var_q = address(this);
        require(address(token1).code.length);
        (bool success, bytes memory ret0) = address(token1).Unresolved_70a08231(var_q); // staticcall
        require(!var_w);
        require(!((0x80 + var_w) - 0x80) < 0x20);
        require(var_a == var_a);
        var_c = var_c + (uint248(ret0.length + 0x3f));
        require(!var_c.length, "Weswap: TRANSFER_FAILED");
        require(!var_c.length, "Weswap: TRANSFER_FAILED");
        require(arg0 > 0);
        require(arg0 > 0);
        require(!arg0 < (uint112(getReserves)));
        require(arg1 < (uint112(getReserves / 0x010000000000000000000000000000)));
        require(address(token0) == (address(arg2)));
        require(!(address(arg2)) == (address(token1)));
        require(!arg0);
        require(!arg1);
        require(!arg3);
        address var_e = address(msg.sender);
        uint256 var_f = arg0;
        uint256 var_g = arg1;
        var_i = 0x80;
        var_o = 0;
        require(address(arg2).code.length);
        (bool success, bytes memory ret0) = address(arg2).{ value: var_o ether }Unresolved_2ca0e442(var_e, var_f, var_g, var_i); // call
        var_e = address(this);
        require(address(token0).code.length);
        (bool success, bytes memory ret0) = address(token0).balanceOf(var_e); // staticcall
    }
    
    /// @custom:selector    0xeb759176
    /// @custom:signature   disableUserInfoContract() public payable
    function disableUserInfoContract() public payable {
        address var_b = msg.sender;
        require(address(factory / 0x0100).code.length);
        (bool success, bytes memory ret0) = address(factory / 0x0100).Unresolved_9b19251a(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), "WeswapPair::onlyWhitelist: INVALID_CALLER");
        require(var_c.length == var_c.length, "WeswapPair::onlyWhitelist: INVALID_CALLER");
        require(var_c.length, "WeswapPair::onlyWhitelist: INVALID_CALLER");
        userInfoContract = uint96(userInfoContract);
        emit UpdateUsers(address(userInfoContract), 0);
    }
    
    /// @custom:selector    0x7ecebe00
    /// @custom:signature   nonces(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function nonces(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return storage_map_k[var_b];
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   approve(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function approve(address arg0, uint256 arg1) public payable returns (bool) {
        require(arg0 == (address(arg0)));
        var_a = address(arg0);
        storage_map_b[var_a] = arg1;
        emit Approval(address(msg.sender), address(arg0), arg1);
        return 0x01;
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   pause() public payable
    function pause() public payable {
        require(address(factory / 0x0100).code.length);
        (bool success, bytes memory ret0) = address(factory / 0x0100).breaker(); // staticcall
        uint256 var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!(((var_b + ret0.length) - var_b) < 0x20), "Weswap: FORBIDDEN");
        require(var_b.length == (address(var_b.length)), "Weswap: FORBIDDEN");
        require(address(var_b.length) == msg.sender, "Weswap: FORBIDDEN");
        require(!(bytes1(factory)), "Pausable: paused");
        factory = 0x01 | (uint248(factory));
        emit Paused(address(msg.sender));
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   transfer(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function transfer(address arg0, uint256 arg1) public payable returns (bool) {
        require(arg0 == (address(arg0)));
        address var_a = address(msg.sender);
        require(!storage_map_b[var_a] < arg1);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_b[var_a] = storage_map_b[var_a] - arg1;
        var_a = address(arg0);
        require(!storage_map_b[var_a] > ~(arg1));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_b[var_a] = storage_map_b[var_a] + arg1;
        emit Transfer(address(msg.sender), address(arg0), arg1);
        require(!address(userInfoContract));
        address var_e = address(arg0);
        require(address(userInfoContract).code.length);
        (bool success, bytes memory ret0) = address(userInfoContract).{ value: 0 ether }Unresolved_cc89706e(var_e); // call
        require(!address(userInfoContract));
        return 0x01;
    }
    
    /// @custom:selector    0xbc25cf77
    /// @custom:signature   skim(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function skim(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(0x01 == store_e);
        store_e = 0;
        var_a = 0x70a0823100000000000000000000000000000000000000000000000000000000;
        address var_b = address(this);
        require(address(token0).code.length);
        (bool success, bytes memory ret0) = address(token0).Unresolved_70a08231(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), "Weswap: TRANSFER_FAILED");
        require(!(var_c.length < (uint112(getReserves))), "Weswap: TRANSFER_FAILED");
        var_c = 0x40 + var_c;
        var_c = var_c + 0x64;
        require(!(0 > var_c.length), "Weswap: TRANSFER_FAILED");
        (bool success, bytes memory ret0) = address(token0).transfer(0);
        require(ret0.length == 0, "Weswap: TRANSFER_FAILED");
        require(!var_q);
        require(!((0x80 + var_q) - 0x80) < 0x20);
        require(var_a == var_a);
        var_c = var_c + (uint248(ret0.length + 0x3f));
        require(!var_c.length, "Weswap: TRANSFER_FAILED");
        require(!var_c.length, "Weswap: TRANSFER_FAILED");
    }
    
    /// @custom:selector    0x6a627842
    /// @custom:signature   mint(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function mint(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(0x01 == store_e);
        store_e = 0;
        address var_b = msg.sender;
        require(address(factory / 0x0100).code.length);
        (bool success, bytes memory ret0) = address(factory / 0x0100).Unresolved_9b19251a(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), "Pausable: paused");
        require(var_c.length == var_c.length, "Pausable: paused");
        require(!var_c.length, "Pausable: paused");
        require(!(bytes1(factory)), "Pausable: paused");
        address var_e = address(this);
        require(address(token0).code.length);
        (bool success, bytes memory ret0) = address(token0).Unresolved_70a08231(var_e); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        address var_f = address(this);
        require(address(token1).code.length);
        (bool success, bytes memory ret0) = address(token1).Unresolved_70a08231(var_f); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(!var_c.length < (uint112(getReserves)));
        require(!var_c.length < (uint112(getReserves / 0x010000000000000000000000000000)));
        require(address(factory / 0x0100).code.length);
        (bool success, bytes memory ret0) = address(factory / 0x0100).feeTo(); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        if (!((var_c + ret0.length) - var_c) < 0x20) {
            if (var_c.length == (address(var_c.length))) {
                if (!address(var_c.length)) {
                    if (!kLast) {
                        if (!(uint112(getReserves)) & (uint112(getReserves / 0x010000000000000000000000000000) > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / (uint112(getReserves))))) {
                            if (!(uint112(getReserves) * (uint112(getReserves / 0x010000000000000000000000000000))) > 0x03) {
                                require(!((var_c + ret0.length) - var_c) < 0x20);
                                require(var_c.length == (address(var_c.length)));
                                require(!address(var_c.length));
                                require(!(uint112(getReserves)) & (uint112(getReserves / 0x010000000000000000000000000000) > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / (uint112(getReserves)))));
                                require(!(uint112(getReserves) * (uint112(getReserves / 0x010000000000000000000000000000))) > 0x03);
                                require(!((uint112(getReserves) * (uint112(getReserves / 0x010000000000000000000000000000)) / 0x02) + 0x01) < (uint112(getReserves) * (uint112(getReserves / 0x010000000000000000000000000000))));
                                require((uint112(getReserves) * (uint112(getReserves / 0x010000000000000000000000000000)) / 0x02) + 0x01);
                                require(0x02);
                                require(!(uint112(getReserves) * (uint112(getReserves / 0x010000000000000000000000000000)) / ((uint112(getReserves) * (uint112(getReserves / 0x010000000000000000000000000000)) / 0x02) + 0x01) + ((uint112(getReserves) * (uint112(getReserves / 0x010000000000000000000000000000)) / 0x02) + 0x01) / 0x02) < ((uint112(getReserves) * (uint112(getReserves / 0x010000000000000000000000000000)) / 0x02) + 0x01));
                                require(!kLast > 0x03);
                                require(!((kLast / 0x02) + 0x01) < kLast);
                                require((kLast / 0x02) + 0x01);
                                require(0x02);
                                require(!((kLast / ((kLast / 0x02) + 0x01)) + ((kLast / 0x02) + 0x01) / 0x02) < ((kLast / 0x02) + 0x01));
                                require(!((uint112(getReserves) * (uint112(getReserves / 0x010000000000000000000000000000)) / 0x02) + 0x01) > ((kLast / 0x02) + 0x01));
                                require(!((uint112(getReserves) * (uint112(getReserves / 0x010000000000000000000000000000)) / 0x02) + 0x01) < ((kLast / 0x02) + 0x01));
                            }
                            require(!(totalSupply) & (((uint112(getReserves) * (uint112(getReserves / 0x010000000000000000000000000000)) / 0x02) + 0x01) - ((kLast / 0x02) + 0x01) > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / totalSupply)));
                            require(!(0x11) & (((uint112(getReserves) * (uint112(getReserves / 0x010000000000000000000000000000)) / 0x02) + 0x01) > 0x0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f));
                            require(0x08);
                        }
                        require(!((0x11 * ((uint112(getReserves) * (uint112(getReserves / 0x010000000000000000000000000000)) / 0x02) + 0x01)) / 0x08) > (~((kLast / 0x02) + 0x01)));
                    }
                }
                require((kLast / ((kLast / 0x02) + 0x01)) + ((kLast / 0x02) + 0x01) / 0x02);
                require(0x02);
            }
            require(!kLast > 0x03);
        }
        var_e = address(this);
        require(address(token0).code.length);
        (bool success, bytes memory ret0) = address(token0).balanceOf(var_e); // staticcall
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   balanceOf(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function balanceOf(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return storage_map_k[var_b];
    }
    
    /// @custom:selector    0xfff6cae9
    /// @custom:signature   sync() public payable
    function sync() public payable {
        require(0x01 == store_e);
        store_e = 0;
        address var_b = address(this);
        require(address(token0).code.length);
        (bool success, bytes memory ret0) = address(token0).Unresolved_70a08231(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        address var_e = address(this);
        require(address(token1).code.length);
        (bool success, bytes memory ret0) = address(token1).Unresolved_70a08231(var_e); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        if (!((var_c + ret0.length) - var_c) < 0x20) {
            require(!(((var_c + ret0.length) - var_c) < 0x20), "Weswap: OVERFLOW");
            require(var_c.length > 0xffffffffffffffffffffffffffff, "Weswap: OVERFLOW");
            require(!(var_c.length > 0xffffffffffffffffffffffffffff), "Weswap: OVERFLOW");
            require(!(uint32(block.timestamp - (getReserves / 0x0100000000000000000000000000000000000000000000000000000000))), "Weswap: OVERFLOW");
            require(!(uint32(block.timestamp - (getReserves / 0x0100000000000000000000000000000000000000000000000000000000))), "Weswap: OVERFLOW");
            getReserves = (0x0100000000000000000000000000000000000000000000000000000000 * (uint32(block.timestamp))) | (uint224(uint112(var_c.length) | (uint32(getReserves)) | (0x010000000000000000000000000000 * (uint112(var_c.length)))));
            emit Sync(uint112(var_c.length | (uint32(getReserves)) | (0x010000000000000000000000000000 * (var_c.length))) | (uint112(0x0100000000000000000000000000000000000000000000000000000000 * (uint32(uint32(block.timestamp))))), uint112((0x0100000000000000000000000000000000000000000000000000000000 * (uint32(uint32(block.timestamp)))) | (uint224(var_c.length | (uint32(getReserves)) | (0x010000000000000000000000000000 * (var_c.length)))) / 0x010000000000000000000000000000));
            store_e = 0x01;
            require(!(uint32(block.timestamp - (getReserves / 0x0100000000000000000000000000000000000000000000000000000000))), "Weswap: OVERFLOW");
            require(uint112(getReserves), "Weswap: OVERFLOW");
            getReserves = (0x0100000000000000000000000000000000000000000000000000000000 * (uint32(block.timestamp))) | (uint224(uint112(var_c.length) | (uint32(getReserves)) | (0x010000000000000000000000000000 * (uint112(var_c.length)))));
            emit Sync(uint112(var_c.length | (uint32(getReserves)) | (0x010000000000000000000000000000 * (var_c.length))) | (uint112(0x0100000000000000000000000000000000000000000000000000000000 * (uint32(uint32(block.timestamp))))), uint112((0x0100000000000000000000000000000000000000000000000000000000 * (uint32(uint32(block.timestamp)))) | (uint224(var_c.length | (uint32(getReserves)) | (0x010000000000000000000000000000 * (var_c.length)))) / 0x010000000000000000000000000000));
            store_e = 0x01;
            require(!(uint112(getReserves / 0x010000000000000000000000000000)), "Weswap: OVERFLOW");
        }
    }
    
    /// @custom:selector    0x95d89b41
    /// @custom:signature   symbol() public view returns (string memory)
    function symbol() public view returns (string memory) {
        if (store_m) {
            if (!(store_m) == ((store_m >> 0x01) < 0x20)) {
                uint256 var_c = var_c + (0x20 + (((0x1f + (store_m >> 0x01)) / 0x20) * 0x20));
                if (store_m) {
                    if (!(store_m) == ((store_m >> 0x01) < 0x20)) {
                        if (!store_m >> 0x01) {
                            if (0x1f < (store_m >> 0x01)) {
                                var_a = 0x01;
                                if ((0x20 + var_c) + (store_m >> 0x01) > (0x20 + (0x20 + var_c))) {
                                    if (!0 > var_c.length) {
                                        return abi.encodePacked(0x20, var_c.length);
                                        return abi.encodePacked(0x20, var_c.length);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xdd62ed3e
    /// @custom:signature   Unresolved_dd62ed3e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dd62ed3e(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x89afcb44
    /// @custom:signature   burn(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function burn(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(0x01 == store_e);
        store_e = 0;
        address var_b = msg.sender;
        require(address(factory / 0x0100).code.length);
        (bool success, bytes memory ret0) = address(factory / 0x0100).Unresolved_9b19251a(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), "Pausable: paused");
        require(var_c.length == var_c.length, "Pausable: paused");
        require(!var_c.length, "Pausable: paused");
        require(!(bytes1(factory)), "Pausable: paused");
        address var_e = address(this);
        require(address(token0).code.length);
        (bool success, bytes memory ret0) = address(token0).Unresolved_70a08231(var_e); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        address var_f = address(this);
        require(address(token1).code.length);
        (bool success, bytes memory ret0) = address(token1).Unresolved_70a08231(var_f); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(address(factory / 0x0100).code.length);
        (bool success, bytes memory ret0) = address(factory / 0x0100).feeTo(); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        if (!((var_c + ret0.length) - var_c) < 0x20) {
            if (var_c.length == (address(var_c.length))) {
                if (!address(var_c.length)) {
                    if (!kLast) {
                        if (!(uint112(getReserves)) & (uint112(getReserves / 0x010000000000000000000000000000) > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / (uint112(getReserves))))) {
                            require(!((var_c + ret0.length) - var_c) < 0x20);
                            require(var_c.length == (address(var_c.length)));
                            require(!address(var_c.length));
                            require(!(uint112(getReserves)) & (uint112(getReserves / 0x010000000000000000000000000000) > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / (uint112(getReserves)))));
                            require(!(uint112(getReserves) * (uint112(getReserves / 0x010000000000000000000000000000))) > 0x03);
                            require(!((uint112(getReserves) * (uint112(getReserves / 0x010000000000000000000000000000)) / 0x02) + 0x01) < (uint112(getReserves) * (uint112(getReserves / 0x010000000000000000000000000000))));
                            require((uint112(getReserves) * (uint112(getReserves / 0x010000000000000000000000000000)) / 0x02) + 0x01);
                            require(0x02);
                            require(!(uint112(getReserves) * (uint112(getReserves / 0x010000000000000000000000000000)) / ((uint112(getReserves) * (uint112(getReserves / 0x010000000000000000000000000000)) / 0x02) + 0x01) + ((uint112(getReserves) * (uint112(getReserves / 0x010000000000000000000000000000)) / 0x02) + 0x01) / 0x02) < ((uint112(getReserves) * (uint112(getReserves / 0x010000000000000000000000000000)) / 0x02) + 0x01));
                            require(!kLast > 0x03);
                            require(!((kLast / 0x02) + 0x01) < kLast);
                            require((kLast / 0x02) + 0x01);
                            require(0x02);
                            require(!((kLast / ((kLast / 0x02) + 0x01)) + ((kLast / 0x02) + 0x01) / 0x02) < ((kLast / 0x02) + 0x01));
                            require(!((uint112(getReserves) * (uint112(getReserves / 0x010000000000000000000000000000)) / 0x02) + 0x01) > ((kLast / 0x02) + 0x01));
                            require(!((uint112(getReserves) * (uint112(getReserves / 0x010000000000000000000000000000)) / 0x02) + 0x01) < ((kLast / 0x02) + 0x01));
                            require(!(totalSupply) & (((uint112(getReserves) * (uint112(getReserves / 0x010000000000000000000000000000)) / 0x02) + 0x01) - ((kLast / 0x02) + 0x01) > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / totalSupply)));
                            require(!(0x11) & (((uint112(getReserves) * (uint112(getReserves / 0x010000000000000000000000000000)) / 0x02) + 0x01) > 0x0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f));
                            require(0x08);
                        }
                        require(!((0x11 * ((uint112(getReserves) * (uint112(getReserves / 0x010000000000000000000000000000)) / 0x02) + 0x01)) / 0x08) > (~((kLast / 0x02) + 0x01)));
                    }
                }
                require((kLast / ((kLast / 0x02) + 0x01)) + ((kLast / 0x02) + 0x01) / 0x02);
                require(0x02);
            }
            require(!kLast > 0x03);
        }
        var_e = address(this);
        require(address(token0).code.length);
        (bool success, bytes memory ret0) = address(token0).balanceOf(var_e); // staticcall
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   unpause() public payable
    function unpause() public payable {
        require(address(factory / 0x0100).code.length);
        (bool success, bytes memory ret0) = address(factory / 0x0100).breaker(); // staticcall
        uint256 var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!(((var_b + ret0.length) - var_b) < 0x20), "Weswap: FORBIDDEN");
        require(var_b.length == (address(var_b.length)), "Weswap: FORBIDDEN");
        require(address(var_b.length) == msg.sender, "Weswap: FORBIDDEN");
        require(bytes1(factory), "Pausable: not paused");
        factory = uint248(factory);
        emit Unpaused(address(msg.sender));
    }
    
    /// @custom:selector    0x1959a002
    /// @custom:signature   userInfo(address arg0) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function userInfo(address arg0) public payable returns (bytes memory) {
        require(arg0 == (address(arg0)));
        address var_b = address(arg0);
        require(address(userInfoContract).code.length);
        (bool success, bytes memory ret0) = address(userInfoContract).Unresolved_6386c1c7(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x60);
        return abi.encodePacked(var_c.length, var_i, var_j);
    }
}