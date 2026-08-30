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
    uint256 public constant decimals = 18;
    
    mapping(bytes32 => bytes32) storage_map_u;
    mapping(bytes32 => bytes32) storage_map_ah;
    mapping(bytes32 => bytes32) storage_map_p;
    mapping(bytes32 => bytes32) storage_map_aj;
    mapping(bytes32 => bytes32) storage_map_z;
    mapping(bytes32 => bytes32) storage_map_s;
    mapping(bytes32 => bytes32) storage_map_w;
    mapping(bytes32 => bytes32) storage_map_ac;
    bytes32 store_v;
    mapping(bytes32 => bytes32) storage_map_m;
    mapping(bytes32 => bytes32) storage_map_e;
    uint256 public totalSupply;
    mapping(bytes32 => bytes32) storage_map_y;
    mapping(bytes32 => bytes32) storage_map_q;
    mapping(bytes32 => bytes32) storage_map_x;
    mapping(bytes32 => bytes32) storage_map_ae;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_k;
    mapping(bytes32 => bytes32) storage_map_l;
    mapping(bytes32 => bytes32) storage_map_h;
    uint256 public unresolved_ae0ce498;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_r;
    mapping(bytes32 => bytes32) storage_map_ab;
    mapping(bytes32 => bytes32) storage_map_af;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    mapping(bytes32 => bytes32) storage_map_aa;
    mapping(bytes32 => bytes32) storage_map_ag;
    mapping(bytes32 => bytes32) storage_map_g;
    uint256 storage_map_ai[storage_map_af[(arg0 * 0x08) + keccak256(var_g)] + keccak256(var_g)];
    bytes32 store_a;
    mapping(bytes32 => bytes32) storage_map_b;
    uint256 storage_map_r[storage_map_q[(arg0 * 0x08) + keccak256(var_g)]];
    mapping(bytes32 => bytes32) storage_map_o;
    address public owner;
    mapping(bytes32 => bytes32) storage_map_ai;
    mapping(bytes32 => bytes32) storage_map_ad;
    
    event Event_d3b27aa7();
    event Event_7bd3dbd6();
    event Event_5f7bf5a6();
    event SetPoolBreaker(uint256, address);
    event Event_f87e07c0();
    event Event_94ef9a71();
    event Transfer(address, address, uint256);
    event Event_e1938c71();
    event Approval(address, address, uint256);
    event SetPoolBreakerSetter(uint256, address);
    event OwnershipTransferred(address, address);
    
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
                                var_a = 0x03;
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
    
    /// @custom:selector    0xa78e2f2d
    /// @custom:signature   resumeContract(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function resumeContract(uint256 arg0) public payable {
        require(arg0, "WEMIX$: WemixDollarInfos length must be greater than or equal to poolId");
        require(!(arg0 > unresolved_ae0ce498), "WEMIX$: WemixDollarInfos length must be greater than or equal to poolId");
        require(arg0 < unresolved_ae0ce498, "WEMIX$: Caller is not Breaker.");
        var_g = 0x06;
        require(msg.sender == (address(storage_map_d[(arg0 * 0x08) + keccak256(var_g)])), "WEMIX$: Caller is not Breaker.");
        require(0x01 == (bytes1(storage_map_e[(arg0 * 0x08) + keccak256(var_g)] / 0x010000000000000000000000000000000000000000)), "WEMIX$: NOT EMERGENCY!");
        storage_map_e[(arg0 * 0x08) + keccak256(var_g)] = uint248(storage_map_e[(arg0 * 0x08) + keccak256(var_g)]);
        emit Event_d3b27aa7(arg0);
    }
    
    /// @custom:selector    0x9c63739a
    /// @custom:signature   Unresolved_9c63739a(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_9c63739a(uint256 arg0) public view returns (uint256) {
        require(arg0 < unresolved_ae0ce498);
        var_a = 0x06;
        require(bytes1(storage_map_g[(0x08 * arg0) + keccak256(var_a)]));
        require(!(bytes1(storage_map_g[(0x08 * arg0) + keccak256(var_a)])) == ((storage_map_g[(0x08 * arg0) + keccak256(var_a)] >> 0x01) < 0x20));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_b = var_b + (0x20 + (((0x1f + (storage_map_g[(0x08 * arg0) + keccak256(var_a)] >> 0x01)) / 0x20) * 0x20));
        require(bytes1(storage_map_g[(0x08 * arg0) + keccak256(var_a)]));
        require(!(bytes1(storage_map_g[(0x08 * arg0) + keccak256(var_a)])) == ((storage_map_g[(0x08 * arg0) + keccak256(var_a)] >> 0x01) < 0x20));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_g[(0x08 * arg0) + keccak256(var_a)]) >> 0x01);
        require(0x1f < (storage_map_g[(0x08 * arg0) + keccak256(var_a)] >> 0x01));
        uint256 var_a = ((0x08 * arg0) + keccak256(var_a)) + 0x01;
        require((0x20 + var_b) + (storage_map_g[(0x08 * arg0) + keccak256(var_a)] >> 0x01) > (0x20 + (0x20 + var_b)));
        var_b = var_b + (0x20 + (0x20 * (storage_map_i[(0x08 * arg0) + keccak256(var_a)])));
        require(!storage_map_i[(0x08 * arg0) + keccak256(var_a)]);
        var_a = ((0x08 * arg0) + keccak256(var_a)) + 0x03;
        require((0x20 + var_b) + (0x20 * (storage_map_i[(0x08 * arg0) + keccak256(var_a)])) > (0x20 + (0x20 + var_b)));
        return var_p;
        return var_p;
    }
    
    /// @custom:selector    0x874e5299
    /// @custom:signature   Unresolved_874e5299(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_874e5299(uint256 arg0, address arg1) public pure {
        require(arg1 == (address(arg1)));
    }
    
    /// @custom:selector    0x39509351
    /// @custom:signature   increaseAllowance(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function increaseAllowance(address arg0, uint256 arg1) public payable returns (bool) {
        require(arg0 == (address(arg0)));
        var_a = address(arg0);
        require(!(storage_map_b[var_a] > ~(arg1)), "ERC20: approve to the zero address");
        require(address(msg.sender), "ERC20: approve to the zero address");
        require(address(arg0), "ERC20: approve to the zero address");
        var_a = address(arg0);
        storage_map_b[var_a] = storage_map_b[var_a] + arg1;
        emit Approval(address(msg.sender), address(arg0), storage_map_b[var_a] + arg1);
        return 0x01;
    }
    
    /// @custom:selector    0xa457c2d7
    /// @custom:signature   decreaseAllowance(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function decreaseAllowance(address arg0, uint256 arg1) public payable returns (bool) {
        require(arg0 == (address(arg0)));
        var_a = address(arg0);
        require(!(storage_map_b[var_a] < arg1), "ERC20: decreased allowance below zero");
        require(address(msg.sender), "ERC20: approve to the zero address");
        require(address(arg0), "ERC20: approve to the zero address");
        var_a = address(arg0);
        storage_map_b[var_a] = storage_map_b[var_a] - arg1;
        emit Approval(address(msg.sender), address(arg0), storage_map_b[var_a] - arg1);
        return 0x01;
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x3fab3b91
    /// @custom:signature   Unresolved_3fab3b91(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3fab3b91(uint256 arg0, address arg1) public payable {
        require(arg1 == (address(arg1)));
        require(address(arg1), "WEMIX$: WemixDollarInfos length must be greater than or equal to poolId");
        require(arg0, "WEMIX$: WemixDollarInfos length must be greater than or equal to poolId");
        require(!(arg0 > unresolved_ae0ce498), "WEMIX$: WemixDollarInfos length must be greater than or equal to poolId");
        address var_g = address(arg1);
        require(!storage_map_o[var_g], "WEMIX$: Address already exists.");
        require(arg0 < unresolved_ae0ce498, "WEMIX$: Caller is not OwnerSetter.");
        var_g = 0x06;
        require(msg.sender == (address(storage_map_p[(arg0 * 0x08) + keccak256(var_g)])), "WEMIX$: Caller is not OwnerSetter.");
        require(!(bytes1(storage_map_e[(arg0 * 0x08) + keccak256(var_g)] / 0x010000000000000000000000000000000000000000)), "WEMIX$: EMERGENCY!");
        storage_map_q[(arg0 * 0x08) + keccak256(var_g)] = (storage_map_q[(arg0 * 0x08) + keccak256(var_g)]) + 0x01;
        var_g = ((arg0 * 0x08) + keccak256(var_g)) + 0x03;
        storage_map_r[storage_map_q[(arg0 * 0x08) + keccak256(var_g)]] = (address(arg1)) | (uint96(storage_map_r[storage_map_q[(arg0 * 0x08) + keccak256(var_g)]]));
        var_g = address(arg1);
        storage_map_o[var_g] = arg0;
        emit Event_5f7bf5a6(arg0, address(arg1));
    }
    
    /// @custom:selector    0x03d19032
    /// @custom:signature   Unresolved_03d19032(uint256 arg0, uint256 arg1, address arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_03d19032(uint256 arg0, uint256 arg1, address arg2) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(arg2 == (address(arg2)));
    }
    
    /// @custom:selector    0x40c10f19
    /// @custom:signature   mint(address arg0, uint256 arg1) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function mint(address arg0, uint256 arg1) public view {
        require(arg0 == (address(arg0)));
        address var_a = msg.sender;
        require(storage_map_b[var_a], "WEMIX$: EMERGENCY!");
        var_a = msg.sender;
        require(storage_map_b[var_a] < unresolved_ae0ce498, "WEMIX$: EMERGENCY!");
        var_a = 0x06;
        require(!(bytes1(storage_map_s[(storage_map_b[var_a] * 0x08) + keccak256(var_a)] / 0x010000000000000000000000000000000000000000)), "WEMIX$: EMERGENCY!");
        require(address(arg0), "ERC20: mint to the zero address");
        require(!(totalSupply > ~(arg1)), "ERC20: mint to the zero address");
    }
    
    /// @custom:selector    0x50f63fe7
    /// @custom:signature   Unresolved_50f63fe7(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_50f63fe7(uint256 arg0, address arg1) public payable {
        require(arg1 == (address(arg1)));
        require(address(arg1), "WEMIX$: WemixDollarInfos length must be greater than or equal to poolId");
        require(arg0, "WEMIX$: WemixDollarInfos length must be greater than or equal to poolId");
        require(!(arg0 > unresolved_ae0ce498), "WEMIX$: WemixDollarInfos length must be greater than or equal to poolId");
        require(arg0 < unresolved_ae0ce498, "WEMIX$: Caller is not OwnerSetter.");
        var_g = 0x06;
        require(msg.sender == (address(storage_map_p[(arg0 * 0x08) + keccak256(var_g)])), "WEMIX$: Caller is not OwnerSetter.");
        require(!(bytes1(storage_map_e[(arg0 * 0x08) + keccak256(var_g)] / 0x010000000000000000000000000000000000000000)), "WEMIX$: EMERGENCY!");
        storage_map_p[(arg0 * 0x08) + keccak256(var_g)] = (address(arg1)) | (uint96(storage_map_p[(arg0 * 0x08) + keccak256(var_g)]));
        emit Event_7bd3dbd6(arg0, address(arg1));
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   approve(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function approve(address arg0, uint256 arg1) public payable returns (bool) {
        require(arg0 == (address(arg0)));
        require(address(msg.sender), "ERC20: approve to the zero address");
        require(address(arg0), "ERC20: approve to the zero address");
        var_a = address(arg0);
        storage_map_b[var_a] = arg1;
        emit Approval(address(msg.sender), address(arg0), arg1);
        return 0x01;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        require(address(arg0), "Ownable: new owner is the zero address");
        owner = (address(arg0)) | (uint96(owner));
        emit OwnershipTransferred(address(owner), address(arg0));
    }
    
    /// @custom:selector    0x7d3824d9
    /// @custom:signature   setPoolBreaker(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function setPoolBreaker(uint256 arg0, address arg1) public payable {
        require(arg1 == (address(arg1)));
        require(address(arg1), "WEMIX$: WemixDollarInfos length must be greater than or equal to poolId");
        require(arg0, "WEMIX$: WemixDollarInfos length must be greater than or equal to poolId");
        require(!(arg0 > unresolved_ae0ce498), "WEMIX$: WemixDollarInfos length must be greater than or equal to poolId");
        require(arg0 < unresolved_ae0ce498, "WEMIX$: Caller is not BreakerSetter.");
        var_g = 0x06;
        require(msg.sender == (address(storage_map_e[(arg0 * 0x08) + keccak256(var_g)])), "WEMIX$: Caller is not BreakerSetter.");
        require(!(bytes1(storage_map_e[(arg0 * 0x08) + keccak256(var_g)] / 0x010000000000000000000000000000000000000000)), "WEMIX$: EMERGENCY!");
        storage_map_d[(arg0 * 0x08) + keccak256(var_g)] = (address(arg1)) | (uint96(storage_map_d[(arg0 * 0x08) + keccak256(var_g)]));
        emit SetPoolBreaker(arg0, address(arg1));
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   transfer(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function transfer(address arg0, uint256 arg1) public payable returns (bool) {
        require(arg0 == (address(arg0)));
        require(address(msg.sender), "ERC20: transfer amount exceeds balance");
        require(address(arg0), "ERC20: transfer amount exceeds balance");
        address var_a = address(msg.sender);
        require(!(storage_map_b[var_a] < arg1), "ERC20: transfer amount exceeds balance");
        var_a = address(msg.sender);
        storage_map_b[var_a] = storage_map_b[var_a] - arg1;
        var_a = address(arg0);
        require(!(storage_map_b[var_a] > ~(arg1)), "ERC20: transfer to the zero address");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_b[var_a] = storage_map_b[var_a] + arg1;
        emit Transfer(address(msg.sender), address(arg0), arg1);
        return 0x01;
    }
    
    /// @custom:selector    0xc683630d
    /// @custom:signature   isWhitelist(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isWhitelist(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return storage_map_u[var_b];
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   balanceOf(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function balanceOf(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        return storage_map_b[var_a];
    }
    
    /// @custom:selector    0xbc59d503
    /// @custom:signature   stopContract(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function stopContract(uint256 arg0) public payable {
        require(arg0, "WEMIX$: WemixDollarInfos length must be greater than or equal to poolId");
        require(!(arg0 > unresolved_ae0ce498), "WEMIX$: WemixDollarInfos length must be greater than or equal to poolId");
        require(arg0 < unresolved_ae0ce498, "WEMIX$: Caller is not Breaker.");
        var_g = 0x06;
        require(msg.sender == (address(storage_map_d[(arg0 * 0x08) + keccak256(var_g)])), "WEMIX$: Caller is not Breaker.");
        require(!(bytes1(storage_map_e[(arg0 * 0x08) + keccak256(var_g)] / 0x010000000000000000000000000000000000000000)), "WEMIX$: EMERGENCY!");
        storage_map_e[(arg0 * 0x08) + keccak256(var_g)] = 0x010000000000000000000000000000000000000000 | (uint248(storage_map_e[(arg0 * 0x08) + keccak256(var_g)]));
        emit Event_94ef9a71(arg0);
    }
    
    /// @custom:selector    0x95d89b41
    /// @custom:signature   symbol() public view returns (string memory)
    function symbol() public view returns (string memory) {
        if (store_v) {
            if (!(store_v) == ((store_v >> 0x01) < 0x20)) {
                uint256 var_c = var_c + (0x20 + (((0x1f + (store_v >> 0x01)) / 0x20) * 0x20));
                if (store_v) {
                    if (!(store_v) == ((store_v >> 0x01) < 0x20)) {
                        if (!store_v >> 0x01) {
                            if (0x1f < (store_v >> 0x01)) {
                                var_a = 0x04;
                                if ((0x20 + var_c) + (store_v >> 0x01) > (0x20 + (0x20 + var_c))) {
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
    
    /// @custom:selector    0x828298bd
    /// @custom:signature   Unresolved_828298bd(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_828298bd(uint256 arg0) public view returns (bool) {
        require(arg0 < unresolved_ae0ce498);
        var_a = 0x06;
        require(bytes1(storage_map_w[(arg0 * 0x08) + keccak256(var_a)]));
        require(!(bytes1(storage_map_w[(arg0 * 0x08) + keccak256(var_a)])) == ((storage_map_w[(arg0 * 0x08) + keccak256(var_a)] >> 0x01) < 0x20));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_c = var_c + (0x20 + (((0x1f + (storage_map_w[(arg0 * 0x08) + keccak256(var_a)] >> 0x01)) / 0x20) * 0x20));
        require(bytes1(storage_map_w[(arg0 * 0x08) + keccak256(var_a)]));
        require(!(bytes1(storage_map_w[(arg0 * 0x08) + keccak256(var_a)])) == ((storage_map_w[(arg0 * 0x08) + keccak256(var_a)] >> 0x01) < 0x20));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_w[(arg0 * 0x08) + keccak256(var_a)]) >> 0x01);
        require(0x1f < (storage_map_w[(arg0 * 0x08) + keccak256(var_a)] >> 0x01));
        uint256 var_a = ((arg0 * 0x08) + keccak256(var_a)) + 0x01;
        require((0x20 + var_c) + (storage_map_w[(arg0 * 0x08) + keccak256(var_a)] >> 0x01) > (0x20 + (0x20 + var_c)));
        var_c = var_c + (0x20 + (0x20 * (storage_map_x[(arg0 * 0x08) + keccak256(var_a)])));
        require(!storage_map_x[(arg0 * 0x08) + keccak256(var_a)]);
        var_a = ((arg0 * 0x08) + keccak256(var_a)) + 0x03;
        require((0x20 + var_c) + (0x20 * (storage_map_x[(arg0 * 0x08) + keccak256(var_a)])) > (0x20 + (0x20 + var_c)));
        require(!0 > var_c.length);
        return abi.encodePacked(storage_map_y[arg0 * 0x08], 0x0120, storage_map_z[(arg0 * 0x08) + keccak256(var_a)], (0x20 + (uint248(0x1f + var_c.length) + (var_c + 0x0120))) - var_c, address(storage_map_aa[(arg0 * 0x08) + keccak256(var_a)]), address(storage_map_ab[(arg0 * 0x08) + keccak256(var_a)]), address(storage_map_ac[(arg0 * 0x08) + keccak256(var_a)]), address(storage_map_ad[(arg0 * 0x08) + keccak256(var_a)]), !(!bytes1(storage_map_ad[(arg0 * 0x08) + keccak256(var_a)] / 0x010000000000000000000000000000000000000000)), var_c.length, var_c.length);
    }
    
    /// @custom:selector    0x565853af
    /// @custom:signature   getWhitelistAddress(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getWhitelistAddress(uint256 arg0) public view returns (bytes memory) {
        require(arg0 < unresolved_ae0ce498);
        var_a = 0x06;
        uint256 var_b = var_b + (0x20 + (0x20 * (storage_map_ae[(0x08 * arg0) + keccak256(var_a)])));
        require(!storage_map_ae[(0x08 * arg0) + keccak256(var_a)]);
        uint256 var_a = 0x03 + ((0x08 * arg0) + keccak256(var_a));
        require((0x20 + var_b) + (0x20 * (storage_map_ae[(0x08 * arg0) + keccak256(var_a)])) > (0x20 + (0x20 + var_b)));
        return abi.encodePacked(0x20, var_b.length);
    }
    
    /// @custom:selector    0xdd62ed3e
    /// @custom:signature   Unresolved_dd62ed3e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dd62ed3e(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x6365530e
    /// @custom:signature   setPoolBreakerSetter(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function setPoolBreakerSetter(uint256 arg0, address arg1) public payable {
        require(arg1 == (address(arg1)));
        require(address(arg1), "WEMIX$: WemixDollarInfos length must be greater than or equal to poolId");
        require(arg0, "WEMIX$: WemixDollarInfos length must be greater than or equal to poolId");
        require(!(arg0 > unresolved_ae0ce498), "WEMIX$: WemixDollarInfos length must be greater than or equal to poolId");
        require(arg0 < unresolved_ae0ce498, "WEMIX$: Caller is not BreakerSetter.");
        var_g = 0x06;
        require(msg.sender == (address(storage_map_e[(arg0 * 0x08) + keccak256(var_g)])), "WEMIX$: Caller is not BreakerSetter.");
        require(!(bytes1(storage_map_e[(arg0 * 0x08) + keccak256(var_g)] / 0x010000000000000000000000000000000000000000)), "WEMIX$: EMERGENCY!");
        storage_map_e[(arg0 * 0x08) + keccak256(var_g)] = (address(arg1)) | (uint96(storage_map_e[(arg0 * 0x08) + keccak256(var_g)]));
        emit SetPoolBreakerSetter(arg0, address(arg1));
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public payable
    function renounceOwnership() public payable {
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        owner = 0 | (uint96(owner));
        emit OwnershipTransferred(address(owner), 0);
    }
    
    /// @custom:selector    0xec4f052a
    /// @custom:signature   Unresolved_ec4f052a(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_ec4f052a(uint256 arg0, address arg1) public payable {
        require(arg1 == (address(arg1)));
        require(address(arg1), "WEMIX$: WemixDollarInfos length must be greater than or equal to poolId");
        require(arg0, "WEMIX$: WemixDollarInfos length must be greater than or equal to poolId");
        require(!(arg0 > unresolved_ae0ce498), "WEMIX$: WemixDollarInfos length must be greater than or equal to poolId");
        address var_g = address(arg1);
        require(arg0 == storage_map_o[var_g], "WEMIX$: Address does not exist.");
        require(arg0 < unresolved_ae0ce498, "WEMIX$: Caller is not OwnerSetter.");
        var_g = 0x06;
        require(msg.sender == (address(storage_map_p[(arg0 * 0x08) + keccak256(var_g)])), "WEMIX$: Caller is not OwnerSetter.");
        require(!(bytes1(storage_map_e[(arg0 * 0x08) + keccak256(var_g)] / 0x010000000000000000000000000000000000000000)), "WEMIX$: EMERGENCY!");
        require(!(0 < (storage_map_q[(arg0 * 0x08) + keccak256(var_g)])), "WEMIX$: poolId cannot be 0.");
        require(0 < (storage_map_af[(arg0 * 0x08) + keccak256(var_g)]), "WEMIX$: poolId cannot be 0.");
        var_g = 0x03 + ((arg0 * 0x08) + keccak256(var_g));
        require(!(address(storage_map_ag[var_g]) == (address(arg1))), "WEMIX$: poolId cannot be 0.");
        require(!(storage_map_q[(arg0 * 0x08) + keccak256(var_g)] < 0x01), "WEMIX$: poolId cannot be 0.");
        require((storage_map_q[(arg0 * 0x08) + keccak256(var_g)] - 0x01) < (storage_map_q[(arg0 * 0x08) + keccak256(var_g)]), "WEMIX$: poolId cannot be 0.");
        var_g = ((arg0 * 0x08) + keccak256(var_g)) + 0x03;
        require(0 < (storage_map_q[(arg0 * 0x08) + keccak256(var_g)]), "WEMIX$: poolId cannot be 0.");
        var_g = ((arg0 * 0x08) + keccak256(var_g)) + 0x03;
        storage_map_ag[var_g] = (address(storage_map_ah[var_g]) * 0x01) | (uint96(storage_map_ag[var_g]));
        require(storage_map_af[(arg0 * 0x08) + keccak256(var_g)], "WEMIX$: poolId cannot be 0.");
        var_g = 0x03 + ((arg0 * 0x08) + keccak256(var_g));
        storage_map_ai[storage_map_af[(arg0 * 0x08) + keccak256(var_g)] + keccak256(var_g)] = uint96(storage_map_ai[storage_map_af[(arg0 * 0x08) + keccak256(var_g)] + keccak256(var_g)]);
        storage_map_af[(arg0 * 0x08) + keccak256(var_g)] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (storage_map_af[(arg0 * 0x08) + keccak256(var_g)]);
        var_g = address(arg1);
        storage_map_o[var_g] = 0;
        emit Event_e1938c71(arg0, address(arg1));
        var_g = address(arg1);
        storage_map_o[var_g] = 0;
        emit Event_e1938c71(arg0, address(arg1));
    }
    
    /// @custom:selector    0x52202b0a
    /// @custom:signature   setPoolOwner(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function setPoolOwner(uint256 arg0, address arg1) public payable {
        require(arg1 == (address(arg1)));
        require(address(arg1), "WEMIX$: WemixDollarInfos length must be greater than or equal to poolId");
        require(arg0, "WEMIX$: WemixDollarInfos length must be greater than or equal to poolId");
        require(!(arg0 > unresolved_ae0ce498), "WEMIX$: WemixDollarInfos length must be greater than or equal to poolId");
        require(arg0 < unresolved_ae0ce498, "WEMIX$: Caller is not OwnerSetter.");
        var_g = 0x06;
        require(msg.sender == (address(storage_map_p[(arg0 * 0x08) + keccak256(var_g)])), "WEMIX$: Caller is not OwnerSetter.");
        require(!(bytes1(storage_map_e[(arg0 * 0x08) + keccak256(var_g)] / 0x010000000000000000000000000000000000000000)), "WEMIX$: EMERGENCY!");
        storage_map_aj[(arg0 * 0x08) + keccak256(var_g)] = (address(arg1)) | (uint96(storage_map_aj[(arg0 * 0x08) + keccak256(var_g)]));
        emit Event_f87e07c0(arg0, address(arg1));
    }
    
    /// @custom:selector    0x9dc29fac
    /// @custom:signature   burn(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function burn(address arg0, uint256 arg1) public payable {
        require(arg0 == (address(arg0)));
        address var_a = msg.sender;
        require(storage_map_b[var_a], "WEMIX$: EMERGENCY!");
        var_a = msg.sender;
        require(storage_map_b[var_a] < unresolved_ae0ce498, "WEMIX$: EMERGENCY!");
        var_a = 0x06;
        require(!(bytes1(storage_map_s[(storage_map_b[var_a] * 0x08) + keccak256(var_a)] / 0x010000000000000000000000000000000000000000)), "WEMIX$: EMERGENCY!");
        require(address(arg0), "ERC20: burn amount exceeds balance");
        var_a = address(arg0);
        require(!(storage_map_b[var_a] < arg1), "ERC20: burn amount exceeds balance");
        var_a = address(arg0);
        storage_map_b[var_a] = storage_map_b[var_a] - arg1;
        require(!(totalSupply < arg1), "ERC20: burn from the zero address");
    }
    
    /// @custom:selector    0x2acabf3e
    /// @custom:signature   Unresolved_2acabf3e(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2acabf3e(uint256 arg0) public view returns (bool) {
        require(arg0 < unresolved_ae0ce498);
        var_a = 0x06;
        require(bytes1(storage_map_w[(arg0 * 0x08) + keccak256(var_a)]));
        require(!(bytes1(storage_map_w[(arg0 * 0x08) + keccak256(var_a)])) == ((storage_map_w[(arg0 * 0x08) + keccak256(var_a)] >> 0x01) < 0x20));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_c = var_c + (0x20 + (((0x1f + (storage_map_w[(arg0 * 0x08) + keccak256(var_a)] >> 0x01)) / 0x20) * 0x20));
        require(bytes1(storage_map_w[(arg0 * 0x08) + keccak256(var_a)]));
        require(!(bytes1(storage_map_w[(arg0 * 0x08) + keccak256(var_a)])) == ((storage_map_w[(arg0 * 0x08) + keccak256(var_a)] >> 0x01) < 0x20));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_w[(arg0 * 0x08) + keccak256(var_a)]) >> 0x01);
        require(0x1f < (storage_map_w[(arg0 * 0x08) + keccak256(var_a)] >> 0x01));
        uint256 var_a = ((arg0 * 0x08) + keccak256(var_a)) + 0x01;
        require((0x20 + var_c) + (storage_map_w[(arg0 * 0x08) + keccak256(var_a)] >> 0x01) > (0x20 + (0x20 + var_c)));
        require(!0 > var_c.length);
        return abi.encodePacked(storage_map_y[arg0 * 0x08], 0x0100, storage_map_z[(arg0 * 0x08) + keccak256(var_a)], address(storage_map_aa[(arg0 * 0x08) + keccak256(var_a)]), address(storage_map_ab[(arg0 * 0x08) + keccak256(var_a)]), address(storage_map_ac[(arg0 * 0x08) + keccak256(var_a)]), address(storage_map_ad[(arg0 * 0x08) + keccak256(var_a)]), !(!bytes1(storage_map_ad[(arg0 * 0x08) + keccak256(var_a)] / 0x010000000000000000000000000000000000000000)), var_c.length);
        return abi.encodePacked(storage_map_y[arg0 * 0x08], 0x0100, storage_map_z[(arg0 * 0x08) + keccak256(var_a)], address(storage_map_aa[(arg0 * 0x08) + keccak256(var_a)]), address(storage_map_ab[(arg0 * 0x08) + keccak256(var_a)]), address(storage_map_ac[(arg0 * 0x08) + keccak256(var_a)]), address(storage_map_ad[(arg0 * 0x08) + keccak256(var_a)]), !(!bytes1(storage_map_ad[(arg0 * 0x08) + keccak256(var_a)] / 0x010000000000000000000000000000000000000000)), var_c.length);
    }
}