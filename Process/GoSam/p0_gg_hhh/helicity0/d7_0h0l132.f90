module     p0_gg_hhh_d7_0h0l132
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d7_0h0l13 &
   ! &2.f90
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
      use p0_gg_hhh_abbrevd7_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: ninjaA0, ninjaA1, ninjaE3, ninja&
      &E4
      complex(ki), dimension(0:2), intent(in) :: ninjaP
      complex(ki), dimension(17) :: acd7
      complex(ki), dimension (0:*), intent(inout) :: brack
      complex(ki) :: ninjaP0, ninjaP1, ninjaP2
      ninjaP0 = ninjaP(0)
      ninjaP1 = ninjaP(1)
      ninjaP2 = ninjaP(2)
      acd7(1)=dotproduct(ninjaA0,ninjaE3)
      acd7(2)=dotproduct(ninjaE3,spvae1e2)
      acd7(3)=dotproduct(ninjaE3,spvae2e1)
      acd7(4)=abb7(24)
      acd7(5)=dotproduct(ninjaE3,spval4e1)
      acd7(6)=dotproduct(ninjaE3,spvae2l4)
      acd7(7)=abb7(6)
      acd7(8)=dotproduct(ninjaE3,spvak2e1)
      acd7(9)=dotproduct(ninjaE3,spvae2k2)
      acd7(10)=abb7(19)
      acd7(11)=dotproduct(ninjaE3,spvae1l4)
      acd7(12)=dotproduct(ninjaE3,spval4e2)
      acd7(13)=dotproduct(ninjaE3,spvae1k2)
      acd7(14)=dotproduct(ninjaE3,spvak2e2)
      acd7(15)=acd7(4)*acd7(1)*acd7(2)
      acd7(16)=-acd7(12)*acd7(11)*acd7(7)
      acd7(17)=-acd7(14)*acd7(13)*acd7(10)
      acd7(15)=acd7(17)+acd7(16)+2.0_ki*acd7(15)
      acd7(15)=acd7(3)*acd7(15)
      acd7(16)=-acd7(6)*acd7(5)*acd7(7)
      acd7(17)=-acd7(9)*acd7(8)*acd7(10)
      acd7(16)=acd7(17)+acd7(16)
      acd7(16)=acd7(2)*acd7(16)
      acd7(15)=acd7(15)+acd7(16)
      brack(ninjaidxt2x0mu0)=0.0_ki
      brack(ninjaidxt1x0mu0)=acd7(15)
      brack(ninjaidxt1x1mu0)=0.0_ki
   end subroutine brack_21
!---#] subroutine brack_21:
!---#[ subroutine brack_22:
   subroutine brack_22(ninjaA0, ninjaA1, ninjaE3, ninjaE4, ninjaP, brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd7_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: ninjaA0, ninjaA1, ninjaE3, ninja&
      &E4
      complex(ki), dimension(0:2), intent(in) :: ninjaP
      complex(ki), dimension(67) :: acd7
      complex(ki), dimension (0:*), intent(inout) :: brack
      complex(ki) :: ninjaP0, ninjaP1, ninjaP2
      ninjaP0 = ninjaP(0)
      ninjaP1 = ninjaP(1)
      ninjaP2 = ninjaP(2)
      acd7(1)=dotproduct(ninjaE3,spvae1e2)
      acd7(2)=dotproduct(ninjaE3,spvae2e1)
      acd7(3)=abb7(24)
      acd7(4)=dotproduct(ninjaA0,ninjaA1)
      acd7(5)=dotproduct(ninjaA0,ninjaE3)
      acd7(6)=dotproduct(ninjaA1,spvae1e2)
      acd7(7)=dotproduct(ninjaA1,spvae2e1)
      acd7(8)=dotproduct(ninjaA1,spval4e1)
      acd7(9)=dotproduct(ninjaE3,spvae2l4)
      acd7(10)=abb7(6)
      acd7(11)=dotproduct(ninjaA1,spvae2l4)
      acd7(12)=dotproduct(ninjaE3,spval4e1)
      acd7(13)=dotproduct(ninjaE3,spvak2e1)
      acd7(14)=dotproduct(ninjaE3,spvae2k2)
      acd7(15)=abb7(19)
      acd7(16)=dotproduct(ninjaA1,spvae1l4)
      acd7(17)=dotproduct(ninjaE3,spval4e2)
      acd7(18)=dotproduct(ninjaA1,spval4e2)
      acd7(19)=dotproduct(ninjaE3,spvae1l4)
      acd7(20)=dotproduct(ninjaE3,spvae1k2)
      acd7(21)=dotproduct(ninjaE3,spvak2e2)
      acd7(22)=dotproduct(ninjaA1,spvae1k2)
      acd7(23)=dotproduct(ninjaA1,spvak2e2)
      acd7(24)=dotproduct(ninjaA1,spvak2e1)
      acd7(25)=dotproduct(ninjaA1,spvae2k2)
      acd7(26)=dotproduct(ninjaA1,ninjaA1)
      acd7(27)=dotproduct(ninjaA0,ninjaA0)
      acd7(28)=dotproduct(ninjaA0,spvae1e2)
      acd7(29)=dotproduct(ninjaA0,spvae2e1)
      acd7(30)=abb7(22)
      acd7(31)=abb7(15)
      acd7(32)=dotproduct(ninjaA0,spval4e1)
      acd7(33)=dotproduct(ninjaA0,spvae2l4)
      acd7(34)=dotproduct(ninjaA0,spvae1l4)
      acd7(35)=dotproduct(ninjaA0,spval4e2)
      acd7(36)=dotproduct(ninjaA0,spvae1k2)
      acd7(37)=dotproduct(ninjaA0,spvak2e2)
      acd7(38)=dotproduct(ninjaA0,spvak2e1)
      acd7(39)=dotproduct(ninjaA0,spvae2k2)
      acd7(40)=abb7(33)
      acd7(41)=abb7(9)
      acd7(42)=abb7(23)
      acd7(43)=abb7(34)
      acd7(44)=abb7(32)
      acd7(45)=abb7(25)
      acd7(46)=abb7(28)
      acd7(47)=abb7(14)
      acd7(48)=abb7(17)
      acd7(49)=acd7(3)*acd7(2)
      acd7(50)=acd7(49)*acd7(1)
      acd7(51)=ninjaP1+2.0_ki*acd7(4)
      acd7(51)=acd7(49)*acd7(51)
      acd7(52)=acd7(9)*acd7(10)
      acd7(53)=-acd7(8)*acd7(52)
      acd7(54)=acd7(12)*acd7(10)
      acd7(55)=-acd7(11)*acd7(54)
      acd7(56)=acd7(14)*acd7(15)
      acd7(57)=-acd7(24)*acd7(56)
      acd7(58)=acd7(13)*acd7(15)
      acd7(59)=-acd7(25)*acd7(58)
      acd7(51)=acd7(59)+acd7(57)+acd7(55)+acd7(53)+acd7(51)
      acd7(51)=acd7(1)*acd7(51)
      acd7(53)=acd7(17)*acd7(10)
      acd7(55)=-acd7(16)*acd7(53)
      acd7(57)=acd7(19)*acd7(10)
      acd7(59)=-acd7(18)*acd7(57)
      acd7(60)=acd7(21)*acd7(15)
      acd7(61)=-acd7(22)*acd7(60)
      acd7(62)=acd7(20)*acd7(15)
      acd7(63)=-acd7(23)*acd7(62)
      acd7(55)=acd7(63)+acd7(61)+acd7(59)+acd7(55)
      acd7(55)=acd7(2)*acd7(55)
      acd7(59)=2.0_ki*acd7(5)
      acd7(61)=acd7(59)*acd7(49)
      acd7(63)=acd7(56)*acd7(13)
      acd7(64)=acd7(52)*acd7(12)
      acd7(61)=-acd7(64)+acd7(61)-acd7(63)
      acd7(63)=acd7(6)*acd7(61)
      acd7(64)=acd7(59)*acd7(3)*acd7(1)
      acd7(65)=acd7(60)*acd7(20)
      acd7(66)=acd7(53)*acd7(19)
      acd7(64)=-acd7(66)+acd7(64)-acd7(65)
      acd7(65)=acd7(7)*acd7(64)
      acd7(51)=acd7(63)+acd7(65)+acd7(51)+acd7(55)
      acd7(55)=acd7(26)+ninjaP2
      acd7(55)=acd7(50)*acd7(55)
      acd7(63)=acd7(31)*acd7(59)
      acd7(53)=-acd7(34)*acd7(53)
      acd7(57)=-acd7(35)*acd7(57)
      acd7(60)=-acd7(36)*acd7(60)
      acd7(62)=-acd7(37)*acd7(62)
      acd7(65)=acd7(42)*acd7(1)
      acd7(66)=acd7(45)*acd7(19)
      acd7(67)=acd7(46)*acd7(20)
      acd7(53)=acd7(65)+acd7(67)+acd7(66)+acd7(62)+acd7(60)+acd7(57)+acd7(53)+a&
      &cd7(63)
      acd7(53)=acd7(2)*acd7(53)
      acd7(57)=ninjaP0+acd7(27)
      acd7(49)=acd7(49)*acd7(57)
      acd7(57)=acd7(30)*acd7(59)
      acd7(52)=-acd7(32)*acd7(52)
      acd7(54)=-acd7(33)*acd7(54)
      acd7(56)=-acd7(38)*acd7(56)
      acd7(58)=-acd7(39)*acd7(58)
      acd7(59)=acd7(41)*acd7(12)
      acd7(60)=acd7(43)*acd7(13)
      acd7(49)=acd7(60)+acd7(59)+acd7(58)+acd7(56)+acd7(54)+acd7(52)+acd7(57)+a&
      &cd7(49)
      acd7(49)=acd7(1)*acd7(49)
      acd7(52)=acd7(28)*acd7(61)
      acd7(54)=acd7(29)*acd7(64)
      acd7(56)=acd7(40)*acd7(9)*acd7(12)
      acd7(57)=acd7(44)*acd7(17)*acd7(19)
      acd7(58)=acd7(47)*acd7(21)*acd7(20)
      acd7(59)=acd7(48)*acd7(14)*acd7(13)
      acd7(49)=acd7(59)+acd7(58)+acd7(57)+acd7(56)+acd7(52)+acd7(54)+acd7(49)+a&
      &cd7(53)
      brack(ninjaidxt0x0mu0)=acd7(49)
      brack(ninjaidxt0x0mu2)=acd7(50)
      brack(ninjaidxt0x1mu0)=acd7(51)
      brack(ninjaidxt0x2mu0)=acd7(55)
   end subroutine brack_22
!---#] subroutine brack_22:
!---#[ subroutine numerator_t2:
   subroutine numerator_t2(ncut, a0, a1, b, c, param, deg, coeffs) &
   & bind(c, name="p0_gg_hhh_d7_0h0_ninja_t2")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki => ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd7_0h0
      implicit none
      integer(c_int), intent(in) :: ncut, deg
      complex(ki), dimension(0:3), intent(in) :: a0, a1, b, c
      complex(ki), dimension(0:2), intent(in) :: param
      complex(ki), dimension(4) :: vecA0, vecA1, vecB, vecC
      complex(ki), dimension(0:*), intent(out) :: coeffs
      integer :: t1
      complex(ki), dimension(4) :: qshift
      qshift = k3+k4+k5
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
end module     p0_gg_hhh_d7_0h0l132
