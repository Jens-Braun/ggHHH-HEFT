module     p0_gg_hhh_d25_0h0l132
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d25_0h0l1 &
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
      use p0_gg_hhh_abbrevd25_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: ninjaA0, ninjaA1, ninjaE3, ninja&
      &E4
      complex(ki), dimension(0:2), intent(in) :: ninjaP
      complex(ki), dimension(1) :: acd25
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
      use p0_gg_hhh_abbrevd25_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: ninjaA0, ninjaA1, ninjaE3, ninja&
      &E4
      complex(ki), dimension(0:2), intent(in) :: ninjaP
      complex(ki), dimension(44) :: acd25
      complex(ki), dimension (0:*), intent(inout) :: brack
      complex(ki) :: ninjaP0, ninjaP1, ninjaP2
      ninjaP0 = ninjaP(0)
      ninjaP1 = ninjaP(1)
      ninjaP2 = ninjaP(2)
      acd25(1)=dotproduct(ninjaA0,ninjaE3)
      acd25(2)=abb25(36)
      acd25(3)=dotproduct(ninjaE3,spvak1e1)
      acd25(4)=abb25(31)
      acd25(5)=dotproduct(ninjaE3,spvae2k1)
      acd25(6)=abb25(6)
      acd25(7)=dotproduct(ninjaE3,spvak1e2)
      acd25(8)=abb25(21)
      acd25(9)=dotproduct(ninjaE3,spvae1l4)
      acd25(10)=abb25(29)
      acd25(11)=dotproduct(ninjaE3,spvak2e1)
      acd25(12)=abb25(44)
      acd25(13)=dotproduct(ninjaE3,spval4e1)
      acd25(14)=abb25(33)
      acd25(15)=dotproduct(ninjaE3,spvae1k1)
      acd25(16)=abb25(26)
      acd25(17)=dotproduct(ninjaE3,spvae1k2)
      acd25(18)=abb25(41)
      acd25(19)=abb25(5)
      acd25(20)=abb25(35)
      acd25(21)=abb25(37)
      acd25(22)=abb25(28)
      acd25(23)=abb25(19)
      acd25(24)=abb25(8)
      acd25(25)=abb25(20)
      acd25(26)=abb25(40)
      acd25(27)=abb25(13)
      acd25(28)=abb25(38)
      acd25(29)=abb25(34)
      acd25(30)=dotproduct(ninjaE3,spvae1e2)
      acd25(31)=dotproduct(ninjaE3,spvae2e1)
      acd25(32)=abb25(16)
      acd25(33)=abb25(30)
      acd25(34)=abb25(23)
      acd25(35)=acd25(17)*acd25(18)
      acd25(36)=acd25(15)*acd25(16)
      acd25(37)=acd25(11)*acd25(12)
      acd25(38)=acd25(7)*acd25(8)
      acd25(39)=acd25(5)*acd25(6)
      acd25(40)=acd25(3)*acd25(4)
      acd25(41)=acd25(13)*acd25(14)
      acd25(42)=acd25(9)*acd25(10)
      acd25(43)=2.0_ki*acd25(1)
      acd25(44)=acd25(2)*acd25(43)
      acd25(35)=acd25(44)+acd25(42)+acd25(41)+acd25(40)+acd25(39)+acd25(38)+acd&
      &25(37)+acd25(35)+acd25(36)
      acd25(35)=acd25(35)*acd25(43)
      acd25(36)=acd25(11)*acd25(27)
      acd25(37)=acd25(7)*acd25(24)
      acd25(38)=acd25(3)*acd25(20)
      acd25(39)=acd25(13)*acd25(28)
      acd25(36)=acd25(39)+acd25(38)+acd25(36)+acd25(37)
      acd25(36)=acd25(9)*acd25(36)
      acd25(37)=acd25(17)*acd25(34)
      acd25(38)=acd25(15)*acd25(33)
      acd25(39)=acd25(5)*acd25(23)
      acd25(37)=acd25(39)+acd25(37)+acd25(38)
      acd25(37)=acd25(13)*acd25(37)
      acd25(38)=acd25(15)*acd25(29)
      acd25(39)=acd25(5)*acd25(22)
      acd25(38)=acd25(39)+acd25(38)
      acd25(38)=acd25(11)*acd25(38)
      acd25(39)=acd25(17)*acd25(26)
      acd25(40)=acd25(15)*acd25(25)
      acd25(39)=acd25(39)+acd25(40)
      acd25(39)=acd25(7)*acd25(39)
      acd25(40)=acd25(17)*acd25(21)
      acd25(41)=acd25(5)*acd25(19)
      acd25(40)=acd25(40)+acd25(41)
      acd25(40)=acd25(3)*acd25(40)
      acd25(41)=acd25(30)*acd25(31)*acd25(32)
      acd25(35)=acd25(35)+acd25(36)+acd25(37)+acd25(40)+acd25(39)+acd25(41)+acd&
      &25(38)
      brack(ninjaidxt0x0mu0)=acd25(35)
      brack(ninjaidxt0x0mu2)=0.0_ki
      brack(ninjaidxt0x1mu0)=0.0_ki
      brack(ninjaidxt0x2mu0)=0.0_ki
   end subroutine brack_22
!---#] subroutine brack_22:
!---#[ subroutine numerator_t2:
   subroutine numerator_t2(ncut, a0, a1, b, c, param, deg, coeffs) &
   & bind(c, name="p0_gg_hhh_d25_0h0_ninja_t2")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki => ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd25_0h0
      implicit none
      integer(c_int), intent(in) :: ncut, deg
      complex(ki), dimension(0:3), intent(in) :: a0, a1, b, c
      complex(ki), dimension(0:2), intent(in) :: param
      complex(ki), dimension(4) :: vecA0, vecA1, vecB, vecC
      complex(ki), dimension(0:*), intent(out) :: coeffs
      integer :: t1
      complex(ki), dimension(4) :: qshift
      qshift = -k2+k3+k5
      vecA0(1:4) = - a0(0:3) - qshift(1:4)
      vecA1(1:4) = - a1(0:3)
      vecB(1:4) = - b(0:3)
      vecC(1:4) = - c(0:3)
      if (deg.lt.0) return
      t1 = 0
      call cond_t(epspow.eq.t1,brack_21,vecA0,vecA1,vecB,vecC,param,coeffs)
      if (deg.le.(1+(0))) return
      call cond_t(epspow.eq.t1,brack_22,vecA0,vecA1,vecB,vecC,param,coeffs)
   end subroutine numerator_t2
!---#] subroutine numerator_t2:
end module     p0_gg_hhh_d25_0h0l132
