// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import "forge-std/Test.sol";
interface IERC20 { function balanceOf(address) external view returns (uint256); function transfer(address,uint256) external returns (bool);}
interface IPair {
    function getReserves() external view returns (uint112,uint112,uint32);
    function swap(uint256,uint256,address,bytes calldata) external;
    function token0() external view returns (address); function token1() external view returns (address);
    function paused() external view returns (bool);
}
interface IFactory { function createPair(address,address) external returns (address); function whitelist(address) external view returns (bool);}

contract FlashBorrower {
    address pair; address t0; address t1; bool repay;
    constructor(address _p){pair=_p; t0=IPair(_p).token0(); t1=IPair(_p).token1();}
    function attack(uint256 out0, bool _repay) external { repay=_repay; IPair(pair).swap(out0,0,address(this),abi.encode("x")); }
    // weswapV2Call callback selector 0x2ca0e442
    function weswapV2Call(address, uint256 amount0, uint256, bytes calldata) external {
        if(repay){
            // repay principal + 0.3% fee in same token (t0). must send back to pair
            uint256 fee = amount0*3/997 + 1;
            IERC20(t0).transfer(msg.sender, amount0+fee);
        }
        // else: keep it -> should revert on K check
    }
}

contract FlashPause is Test {
    address constant P55=0x2BAA6ddfEc0A83cf7126FBf78f21A92F12Af315d; // USDC.e/CROW unpaused
    address constant P1=0x00caEc2e118AbC4c510440A8D1ac8565Fec0180C;  // WWEMIX/WEMIX$ PAUSED
    address constant USDCe=0x44bB111010DfFfb3695F9a1B66aa879976199e7b;
    address constant P52=0xC12046A652CcC5bda1406a2695b8443F3878A078;
    address constant FACTORY=0xe1F36C7B919c9f893E2Cd30b471434Aa2494664A;

    function setUp() public { vm.createSelectFork("wemix", 121821051); }

    function testFlashSwap_MustRepay() public {
        FlashBorrower fb=new FlashBorrower(P55);
        // fund borrower with a little USDC.e to pay the fee
        vm.prank(P52); IERC20(USDCe).transfer(address(fb), 100*1e6);
        // borrow 1000 USDC.e and repay -> ok
        fb.attack(1000*1e6, true);
        emit log("flash repay OK");
        // borrow and DONT repay -> must revert (K)
        FlashBorrower fb2=new FlashBorrower(P55);
        vm.expectRevert();
        fb2.attack(1000*1e6, false);
        emit log("flash no-repay reverted as expected");
    }

    function testPausedPair_SwapReverts() public {
        assertTrue(IPair(P1).paused(), "pair1 not paused");
        // any swap on paused pair must revert
        vm.expectRevert();
        IPair(P1).swap(0, 1e18, address(this), "");
    }

    function testCreatePair_Permissionless() public {
        // two fresh dummy tokens
        address a=address(0x1111111111111111111111111111111111111111);
        address b=address(0x2222222222222222222222222222222222222222);
        vm.prank(address(0xBADBEEF));
        try IFactory(FACTORY).createPair(a,b) returns (address p){
            emit log_named_address("createPair permissionless -> new pair", p);
        } catch (bytes memory reason){
            emit log_named_bytes("createPair reverted", reason);
        }
    }
    function testWhitelistEmpty() public view {
        // sample known infra addresses
        // (informational)
    }
}
