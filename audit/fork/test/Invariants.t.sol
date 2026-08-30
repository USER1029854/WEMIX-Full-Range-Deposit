// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import "forge-std/Test.sol";
interface IERC20 { function balanceOf(address) external view returns (uint256); function transfer(address,uint256) external returns (bool); function approve(address,uint256) external returns (bool);}
interface IPair {
    function getReserves() external view returns (uint112,uint112,uint32);
    function token0() external view returns (address); function token1() external view returns (address);
    function swap(uint256,uint256,address,bytes calldata) external;
    function mint(address) external returns (uint256);
    function burn(address) external returns (uint256,uint256);
    function totalSupply() external view returns (uint256);
    function balanceOf(address) external view returns (uint256);
    function transfer(address,uint256) external returns (bool);
}
contract Inv is Test {
    address constant P55=0x2BAA6ddfEc0A83cf7126FBf78f21A92F12Af315d; // USDC.e/CROW
    address constant USDCe=0x44bB111010DfFfb3695F9a1B66aa879976199e7b;
    address constant CROW=0x770D9D14C4AE2f78dCa810958C1D9b7Ea4620289;
    address constant P52=0xC12046A652CcC5bda1406a2695b8443F3878A078; // src of USDC.e
    address constant P56=0xe641224e9102dF61e286077766f444c709481c6c; // DRACO/USDC.e src of USDC.e
    function setUp() public { vm.createSelectFork("wemix", 121821051); }
    function _k() internal view returns (uint256){ (uint112 a,uint112 b,)=IPair(P55).getReserves(); return uint256(a)*b; }

    // Fuzz: a swap that takes `outCrow` CROW out must require enough USDC.e in that K does not fall
    function testFuzz_SwapPreservesK(uint256 amtIn) public {
        amtIn = bound(amtIn, 1e3, 100000*1e6); // 0.001 .. 100k USDC.e
        // fund
        vm.prank(P52); IERC20(USDCe).transfer(address(this), amtIn);
        (uint112 r0,uint112 r1,)=IPair(P55).getReserves(); // r0 USDC.e, r1 CROW
        // compute out with 0.3% fee (guess), but instead: transfer in, then take max out that keeps K, minus 1 wei buffer
        uint256 kBefore=_k();
        IERC20(USDCe).transfer(P55, amtIn);
        uint256 amtInWithFee = amtIn*997;
        uint256 out = (amtInWithFee*r1)/(uint256(r0)*1000 + amtInWithFee);
        if(out==0) return;
        IPair(P55).swap(0, out, address(this), "");
        uint256 kAfter=_k();
        assertGe(kAfter, kBefore, "K DROPPED on swap");
    }

    // Try to extract MORE than fee allows: ask for out computed with NO fee (should revert)
    function testSwap_NoFeeReverts() public {
        uint256 amtIn=1000*1e6;
        vm.prank(P52); IERC20(USDCe).transfer(address(this), amtIn);
        (uint112 r0,uint112 r1,)=IPair(P55).getReserves();
        IERC20(USDCe).transfer(P55, amtIn);
        uint256 outNoFee=(amtIn*r1)/(uint256(r0)+amtIn); // no fee -> should violate K
        vm.expectRevert();
        IPair(P55).swap(0, outNoFee, address(this), "");
    }

    // Add liquidity then remove: must not profit
    function testFuzz_AddRemoveNoProfit(uint256 a) public {
        a = bound(a, 1e6, 50000*1e6);
        (uint112 r0,uint112 r1,)=IPair(P55).getReserves();
        uint256 b = (a*uint256(r1))/uint256(r0); // proportional CROW
        // fund
        vm.prank(P52); IERC20(USDCe).transfer(address(this), a);
        vm.prank(P56); IERC20(USDCe).transfer(address(this), 1); // noop ensure P56 has code
        // need CROW: swap some USDC.e for CROW first from a separate funded chunk -> simpler: take CROW from pair56? P56 is DRACO/USDCe no CROW.
        // get CROW by swapping: fund extra USDC.e
        vm.prank(P52); IERC20(USDCe).transfer(address(this), a); // extra to buy CROW
        IERC20(USDCe).transfer(P55, a);
        (uint112 rr0,uint112 rr1,)=IPair(P55).getReserves();
        uint256 crowOut=(a*997*rr1)/(uint256(rr0)*1000 + a*997);
        IPair(P55).swap(0,crowOut,address(this),"");
        uint256 usdcBefore=IERC20(USDCe).balanceOf(address(this));
        uint256 crowBefore=IERC20(CROW).balanceOf(address(this));
        if(crowBefore==0||usdcBefore==0) return;
        // add liquidity: transfer both, mint
        IERC20(USDCe).transfer(P55, usdcBefore);
        IERC20(CROW).transfer(P55, crowBefore);
        uint256 lp=IPair(P55).mint(address(this));
        if(lp==0) return;
        // remove
        IPair(P55).transfer(P55, lp);
        (uint256 o0,uint256 o1)=IPair(P55).burn(address(this));
        // must not get more USDC.e+CROW value than deposited
        assertLe(o0, usdcBefore+1, "burn returned more token0 than deposited");
        assertLe(o1, crowBefore+1, "burn returned more token1 than deposited");
    }
}
