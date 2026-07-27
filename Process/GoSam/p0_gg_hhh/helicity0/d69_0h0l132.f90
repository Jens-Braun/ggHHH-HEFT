module     p0_gg_hhh_d69_0h0l132
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d69_0h0l1 &
   ! &32.f90
   ! generator: buildfortran_tn3.py
   use config, only: ki
   use p0_gg_hhh_util, only: cond_t, d => metric_tensor
   implicit none
   private
   complex(ki), parameter :: i_ = (0.0_ki, 1.0_ki)
   integer, parameter :: ninjaidxt2x0mu0 = 0
   integer, parameter :: ninjaidxt1x0mu0 = 1
   integer, parameter :: ninjaidxt1x1mu0 = 2
   integer, parameter :: ninjaidxt0x0mu0 = 3
   integer, parameter :: ninjaidxt0x0mu2 = 4
   integer, parameter :: ninjaidxt0x1mu0 = 5
   integer, parameter :: ninjaidxt0x2mu0 = 6
   public :: numerator_t2
contains
!---#[ subroutine brack_21:
   subroutine brack_21(ninjaA0, ninjaA1, ninjaE3, ninjaE4, ninjaP, brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd69_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: ninjaA0, ninjaA1, ninjaE3, ninja&
      &E4
      complex(ki), dimension(0:2), intent(in) :: ninjaP
      complex(ki), dimension(1) :: acd69
      complex(ki), dimension (0:*), intent(inout) :: brack
      complex(ki) :: ninjaP0, ninjaP1, ninjaP2
      ninjaP0 = ninjaP(0)
      ninjaP1 = ninjaP(1)
      ninjaP2 = ninjaP(2)
      brack(ninjaidxt2x0mu0)=0.0_ki
      brack(ninjaidxt1x0mu0)=0.0_ki
      brack(ninjaidxt1x1mu0)=0.0_ki
   end subroutine brack_21
!---#] subroutine brack_21:
!---#[ subroutine brack_22:
   subroutine brack_22(ninjaA0, ninjaA1, ninjaE3, ninjaE4, ninjaP, brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd69_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: ninjaA0, ninjaA1, ninjaE3, ninja&
      &E4
      complex(ki), dimension(0:2), intent(in) :: ninjaP
      complex(ki), dimension(26) :: acd69
      complex(ki), dimension (0:*), intent(inout) :: brack
      complex(ki) :: ninjaP0, ninjaP1, ninjaP2
      ninjaP0 = ninjaP(0)
      ninjaP1 = ninjaP(1)
      ninjaP2 = ninjaP(2)
      acd69(1)=dotproduct(ninjaA0,ninjaE3)
      acd69(2)=dotproduct(ninjaE3,spvae1e2)
      acd69(3)=dotproduct(ninjaE3,spvae2e1)
      acd69(4)=abb69(104)
      acd69(5)=dotproduct(ninjaE3,spvak1e1)
      acd69(6)=dotproduct(ninjaE3,spvae2k1)
      acd69(7)=abb69(72)
      acd69(8)=dotproduct(ninjaE3,spval3e1)
      acd69(9)=dotproduct(ninjaE3,spvae2l3)
      acd69(10)=dotproduct(ninjaE3,spval4e1)
      acd69(11)=dotproduct(ninjaE3,spvae2l4)
      acd69(12)=dotproduct(ninjaE3,spvak2e1)
      acd69(13)=dotproduct(ninjaE3,spvae2k2)
      acd69(14)=abb69(88)
      acd69(15)=dotproduct(ninjaE3,spvae1k1)
      acd69(16)=dotproduct(ninjaE3,spvak1e2)
      acd69(17)=dotproduct(ninjaE3,spvae1l3)
      acd69(18)=dotproduct(ninjaE3,spval3e2)
      acd69(19)=dotproduct(ninjaE3,spvae1l4)
      acd69(20)=dotproduct(ninjaE3,spval4e2)
      acd69(21)=dotproduct(ninjaE3,spvae1k2)
      acd69(22)=dotproduct(ninjaE3,spvak2e2)
      acd69(23)=acd69(16)*acd69(15)
      acd69(24)=-acd69(18)*acd69(17)
      acd69(25)=-acd69(20)*acd69(19)
      acd69(23)=acd69(25)+acd69(24)+acd69(23)
      acd69(23)=acd69(23)*acd69(7)
      acd69(24)=acd69(4)*acd69(1)*acd69(2)
      acd69(23)=2.0_ki*acd69(24)+acd69(23)
      acd69(23)=acd69(3)*acd69(23)
      acd69(24)=acd69(6)*acd69(5)
      acd69(25)=-acd69(9)*acd69(8)
      acd69(26)=-acd69(11)*acd69(10)
      acd69(24)=acd69(26)+acd69(25)+acd69(24)
      acd69(24)=acd69(24)*acd69(2)*acd69(7)
      acd69(25)=-acd69(13)*acd69(12)*acd69(2)
      acd69(26)=-acd69(22)*acd69(21)*acd69(3)
      acd69(25)=acd69(26)+acd69(25)
      acd69(25)=acd69(14)*acd69(25)
      acd69(23)=acd69(24)+acd69(25)+acd69(23)
      brack(ninjaidxt0x0mu0)=acd69(23)
      brack(ninjaidxt0x0mu2)=0.0_ki
      brack(ninjaidxt0x1mu0)=0.0_ki
      brack(ninjaidxt0x2mu0)=0.0_ki
   end subroutine brack_22
!---#] subroutine brack_22:
!---#[ subroutine numerator_t2:
   subroutine numerator_t2(ncut, a0, a1, b, c, param, deg, coeffs) &
   & bind(c, name="p0_gg_hhh_d69_0h0_ninja_t2")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki => ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd69_0h0
      implicit none
      integer(c_int), intent(in) :: ncut, deg
      complex(ki), dimension(0:3), intent(in) :: a0, a1, b, c
      complex(ki), dimension(0:2), intent(in) :: param
      complex(ki), dimension(4) :: vecA0, vecA1, vecB, vecC
      complex(ki), dimension(0:*), intent(out) :: coeffs
      integer :: t1
      complex(ki), dimension(4) :: qshift
      qshift = k3+k5
      vecA0(1:4) = + a0(0:3) - qshift(1:4)
      vecA1(1:4) = + a1(0:3)
      vecB(1:4) = + b(0:3)
      vecC(1:4) = + c(0:3)
      if (deg.lt.0) return
      t1 = 0
      call cond_t(epspow.eq.t1,brack_21,vecA0,vecA1,vecB,vecC,param,coeffs)
      if (deg.le.(1+(0))) return
      call cond_t(epspow.eq.t1,brack_22,vecA0,vecA1,vecB,vecC,param,coeffs)
   end subroutine numerator_t2
!---#] subroutine numerator_t2:
end module     p0_gg_hhh_d69_0h0l132
