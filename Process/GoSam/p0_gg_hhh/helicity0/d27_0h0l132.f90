module     p0_gg_hhh_d27_0h0l132
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d27_0h0l1 &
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
      use p0_gg_hhh_abbrevd27_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: ninjaA0, ninjaA1, ninjaE3, ninja&
      &E4
      complex(ki), dimension(0:2), intent(in) :: ninjaP
      complex(ki), dimension(1) :: acd27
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
      use p0_gg_hhh_abbrevd27_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: ninjaA0, ninjaA1, ninjaE3, ninja&
      &E4
      complex(ki), dimension(0:2), intent(in) :: ninjaP
      complex(ki), dimension(43) :: acd27
      complex(ki), dimension (0:*), intent(inout) :: brack
      complex(ki) :: ninjaP0, ninjaP1, ninjaP2
      ninjaP0 = ninjaP(0)
      ninjaP1 = ninjaP(1)
      ninjaP2 = ninjaP(2)
      acd27(1)=dotproduct(ninjaA0,ninjaE3)
      acd27(2)=abb27(26)
      acd27(3)=dotproduct(ninjaE3,spvae2k1)
      acd27(4)=abb27(31)
      acd27(5)=dotproduct(ninjaE3,spval3e1)
      acd27(6)=abb27(19)
      acd27(7)=dotproduct(ninjaE3,spvak2e1)
      acd27(8)=abb27(28)
      acd27(9)=dotproduct(ninjaE3,spvae1l3)
      acd27(10)=abb27(32)
      acd27(11)=dotproduct(ninjaE3,spvak1e2)
      acd27(12)=abb27(22)
      acd27(13)=dotproduct(ninjaE3,spvae1k2)
      acd27(14)=abb27(38)
      acd27(15)=dotproduct(ninjaE3,spvae1l4)
      acd27(16)=abb27(34)
      acd27(17)=dotproduct(ninjaE3,spval4e1)
      acd27(18)=abb27(36)
      acd27(19)=dotproduct(ninjaE3,spvae1e2)
      acd27(20)=dotproduct(ninjaE3,spvae2e1)
      acd27(21)=abb27(7)
      acd27(22)=abb27(10)
      acd27(23)=abb27(15)
      acd27(24)=abb27(42)
      acd27(25)=abb27(18)
      acd27(26)=abb27(29)
      acd27(27)=abb27(37)
      acd27(28)=abb27(14)
      acd27(29)=abb27(35)
      acd27(30)=abb27(24)
      acd27(31)=abb27(40)
      acd27(32)=abb27(27)
      acd27(33)=abb27(43)
      acd27(34)=abb27(41)
      acd27(35)=abb27(39)
      acd27(36)=acd27(4)*acd27(3)
      acd27(37)=acd27(6)*acd27(5)
      acd27(38)=acd27(8)*acd27(7)
      acd27(39)=acd27(10)*acd27(9)
      acd27(40)=acd27(12)*acd27(11)
      acd27(41)=acd27(14)*acd27(13)
      acd27(42)=acd27(16)*acd27(15)
      acd27(43)=acd27(18)*acd27(17)
      acd27(36)=acd27(43)+acd27(42)+acd27(41)+acd27(40)+acd27(39)+acd27(38)+acd&
      &27(37)+acd27(36)
      acd27(36)=acd27(1)*acd27(36)
      acd27(37)=acd27(2)*acd27(1)**2
      acd27(36)=2.0_ki*acd27(37)+acd27(36)
      acd27(37)=acd27(22)*acd27(3)
      acd27(38)=acd27(25)*acd27(9)
      acd27(39)=acd27(26)*acd27(13)
      acd27(40)=acd27(27)*acd27(15)
      acd27(37)=acd27(40)+acd27(39)+acd27(38)+acd27(37)
      acd27(37)=acd27(5)*acd27(37)
      acd27(38)=acd27(24)*acd27(3)
      acd27(39)=acd27(31)*acd27(9)
      acd27(40)=acd27(34)*acd27(13)
      acd27(41)=acd27(35)*acd27(15)
      acd27(38)=acd27(41)+acd27(40)+acd27(39)+acd27(38)
      acd27(38)=acd27(17)*acd27(38)
      acd27(39)=-acd27(23)*acd27(3)
      acd27(40)=acd27(28)*acd27(9)
      acd27(41)=acd27(29)*acd27(15)
      acd27(39)=acd27(41)+acd27(40)+acd27(39)
      acd27(39)=acd27(7)*acd27(39)
      acd27(40)=acd27(30)*acd27(9)
      acd27(41)=-acd27(32)*acd27(13)
      acd27(42)=acd27(33)*acd27(15)
      acd27(40)=acd27(42)+acd27(41)+acd27(40)
      acd27(40)=acd27(11)*acd27(40)
      acd27(41)=acd27(21)*acd27(20)*acd27(19)
      acd27(36)=2.0_ki*acd27(36)+acd27(41)+acd27(38)+acd27(37)+acd27(40)+acd27(&
      &39)
      brack(ninjaidxt0x0mu0)=acd27(36)
      brack(ninjaidxt0x0mu2)=0.0_ki
      brack(ninjaidxt0x1mu0)=0.0_ki
      brack(ninjaidxt0x2mu0)=0.0_ki
   end subroutine brack_22
!---#] subroutine brack_22:
!---#[ subroutine numerator_t2:
   subroutine numerator_t2(ncut, a0, a1, b, c, param, deg, coeffs) &
   & bind(c, name="p0_gg_hhh_d27_0h0_ninja_t2")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki => ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd27_0h0
      implicit none
      integer(c_int), intent(in) :: ncut, deg
      complex(ki), dimension(0:3), intent(in) :: a0, a1, b, c
      complex(ki), dimension(0:2), intent(in) :: param
      complex(ki), dimension(4) :: vecA0, vecA1, vecB, vecC
      complex(ki), dimension(0:*), intent(out) :: coeffs
      integer :: t1
      complex(ki), dimension(4) :: qshift
      qshift = k3+k4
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
end module     p0_gg_hhh_d27_0h0l132
