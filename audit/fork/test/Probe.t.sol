// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import "forge-std/Test.sol";

interface IERC20 {
    function balanceOf(address) external view returns (uint256);
    function transfer(address,uint256) external returns (bool);
    function approve(address,uint256) external returns (bool);
    function totalSupply() external view returns (uint256);
    function decimals() external view returns (uint8);
}
interface IPair {
    function getReserves() external view returns (uint112,uint112,uint32);
    function token0() external view returns (address);
    function token1() external view returns (address);
    function swap(uint256,uint256,address,bytes calldata) external;
    function skim(address) external;
    function sync() external;
    function userInfoContract() external view returns (address);
    function totalSupply() external view returns (uint256);
    function balanceOf(address) external view returns (uint256);
    function transfer(address,uint256) external returns (bool);
    function burn(address) external returns (uint256,uint256);
    function paused() external view returns (bool);
}
interface IRouter {
    function swapExactTokensForTokens(uint,uint,address[] calldata,address,uint) external returns (uint[] memory);
    function getAmountsOut(uint,address[] calldata) external view returns (uint[] memory);
}

contract Probe is Test {
    address constant ROUTER=0x80a5A916FB355A8758f0a3e47891dc288DAC2665;
    address constant FACTORY=0xe1F36C7B919c9f893E2Cd30b471434Aa2494664A;
    address constant USDCe=0x44bB111010DfFfb3695F9a1B66aa879976199e7b;
    address constant CROW=0x770D9D14C4AE2f78dCa810958C1D9b7Ea4620289;
    address constant P55=0x2BAA6ddfEc0A83cf7126FBf78f21A92F12Af315d; // USDC.e/CROW unpaused
    address constant WEMIXD=0x8E81fCc2d4A3bAa0eE9044E0D7E36F59C9BbA9c1;
    address constant P52=0xC12046A652CcC5bda1406a2695b8443F3878A078; // USDC.e/CROM holds 126k USDC.e

    function setUp() public {
        vm.createSelectFork("wemix", 121821051);
    }

    function _k(address p) internal view returns (uint256) {
        (uint112 r0,uint112 r1,) = IPair(p).getReserves();
        return uint256(r0)*uint256(r1);
    }

    function testSwapKInvariant() public {
        // fund attacker with USDC.e by impersonating pair52 (holds 126k USDC.e)
        address atk = address(0xA11CE);
        uint256 amtIn = 1000 * 1e6; // 1000 USDC.e
        vm.prank(P52);
        IERC20(USDCe).transfer(atk, amtIn);
        emit log_named_uint("atk USDC.e", IERC20(USDCe).balanceOf(atk));

        uint256 kBefore = _k(P55);
        emit log_named_uint("K before", kBefore);
        // do a router swap USDC.e -> CROW
        address[] memory path = new address[](2);
        path[0]=USDCe; path[1]=CROW;
        vm.startPrank(atk);
        IERC20(USDCe).approve(ROUTER, amtIn);
        uint[] memory outs = IRouter(ROUTER).swapExactTokensForTokens(amtIn, 0, path, atk, block.timestamp+1);
        vm.stopPrank();
        emit log_named_uint("CROW out", outs[outs.length-1]);
        emit log_named_uint("atk CROW bal", IERC20(CROW).balanceOf(atk));
        uint256 kAfter = _k(P55);
        emit log_named_uint("K after", kAfter);
        // K must not decrease (grows slightly due to fee)
        assertGe(kAfter, kBefore, "K decreased on swap!");
    }

    function testSkimStealsNothing() public {
        address atk=address(0xB0B);
        uint256 b0 = IERC20(USDCe).balanceOf(atk);
        uint256 c0 = IERC20(CROW).balanceOf(atk);
        IPair(P55).skim(atk);
        emit log_named_uint("skim USDC.e gained", IERC20(USDCe).balanceOf(atk)-b0);
        emit log_named_uint("skim CROW gained", IERC20(CROW).balanceOf(atk)-c0);
    }

    function testUserInfoContractHookOnTransfer() public {
        // does LP transfer invoke userInfoContract? get an LP holder
        address uic = IPair(P55).userInfoContract();
        emit log_named_address("userInfoContract", uic);
        emit log_named_uint("uic code size", uic.code.length);
    }
}
