module     p0_gg_hhh_d7_0h0l131
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d7_0h0l13 &
   ! &1.f90
   ! generator: buildfortran_tn3.py
   use config, only: ki
   use p0_gg_hhh_util, only: cond_t, d => metric_tensor
   implicit none
   private
   complex(ki), parameter :: i_ = (0.0_ki, 1.0_ki)
   integer, parameter :: ninjaidxt3mu0 = 0
   integer, parameter :: ninjaidxt2mu0 = 1
   integer, parameter :: ninjaidxt1mu0 = 2
   integer, parameter :: ninjaidxt1mu2 = 3
   integer, parameter :: ninjaidxt0mu0 = 4
   integer, parameter :: ninjaidxt0mu2 = 5
   public :: numerator_t3
contains
!---#[ subroutine brack_31:
   subroutine brack_31(ninjaA, ninjaE3, ninjaE4, ninjaP, brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd7_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: ninjaA, ninjaE3, ninjaE4
      complex(ki), intent(in) :: ninjaP
      complex(ki), dimension(17) :: acd7
      complex(ki), dimension (0:*), intent(inout) :: brack
      acd7(1)=dotproduct(ninjaA,ninjaE3)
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
      brack(ninjaidxt3mu0)=0.0_ki
      brack(ninjaidxt2mu0)=acd7(15)
   end subroutine brack_31
!---#] subroutine brack_31:
!---#[ subroutine brack_32:
   subroutine brack_32(ninjaA, ninjaE3, ninjaE4, ninjaP, brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd7_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: ninjaA, ninjaE3, ninjaE4
      complex(ki), intent(in) :: ninjaP
      complex(ki), dimension(89) :: acd7
      complex(ki), dimension (0:*), intent(inout) :: brack
      acd7(1)=dotproduct(ninjaA,ninjaE3)
      acd7(2)=dotproduct(ninjaE3,spvae1e2)
      acd7(3)=dotproduct(ninjaE4,spvae2e1)
      acd7(4)=abb7(24)
      acd7(5)=dotproduct(ninjaE3,spvae2e1)
      acd7(6)=dotproduct(ninjaE4,spvae1e2)
      acd7(7)=dotproduct(ninjaA,ninjaE4)
      acd7(8)=dotproduct(ninjaA,spvae1e2)
      acd7(9)=dotproduct(ninjaA,spvae2e1)
      acd7(10)=dotproduct(ninjaE3,spval4e1)
      acd7(11)=dotproduct(ninjaE3,spvae2l4)
      acd7(12)=abb7(6)
      acd7(13)=dotproduct(ninjaE4,spvae2l4)
      acd7(14)=dotproduct(ninjaE4,spval4e1)
      acd7(15)=dotproduct(ninjaE3,spvak2e1)
      acd7(16)=dotproduct(ninjaE4,spvae2k2)
      acd7(17)=abb7(19)
      acd7(18)=dotproduct(ninjaE3,spvae2k2)
      acd7(19)=dotproduct(ninjaE4,spvak2e1)
      acd7(20)=abb7(22)
      acd7(21)=dotproduct(ninjaE3,spvae1l4)
      acd7(22)=dotproduct(ninjaE3,spval4e2)
      acd7(23)=dotproduct(ninjaE4,spval4e2)
      acd7(24)=dotproduct(ninjaE4,spvae1l4)
      acd7(25)=dotproduct(ninjaE3,spvae1k2)
      acd7(26)=dotproduct(ninjaE4,spvak2e2)
      acd7(27)=dotproduct(ninjaE3,spvak2e2)
      acd7(28)=dotproduct(ninjaE4,spvae1k2)
      acd7(29)=abb7(15)
      acd7(30)=dotproduct(ninjaA,ninjaA)
      acd7(31)=dotproduct(ninjaA,spval4e1)
      acd7(32)=dotproduct(ninjaA,spvae2l4)
      acd7(33)=dotproduct(ninjaA,spvae1l4)
      acd7(34)=dotproduct(ninjaA,spval4e2)
      acd7(35)=dotproduct(ninjaA,spvae1k2)
      acd7(36)=dotproduct(ninjaA,spvak2e2)
      acd7(37)=dotproduct(ninjaA,spvak2e1)
      acd7(38)=dotproduct(ninjaA,spvae2k2)
      acd7(39)=abb7(33)
      acd7(40)=abb7(9)
      acd7(41)=abb7(23)
      acd7(42)=abb7(34)
      acd7(43)=abb7(32)
      acd7(44)=abb7(25)
      acd7(45)=abb7(28)
      acd7(46)=abb7(14)
      acd7(47)=abb7(17)
      acd7(48)=abb7(12)
      acd7(49)=dotproduct(ninjaE3,spvae1k1)
      acd7(50)=abb7(5)
      acd7(51)=abb7(10)
      acd7(52)=abb7(11)
      acd7(53)=abb7(16)
      acd7(54)=abb7(26)
      acd7(55)=abb7(27)
      acd7(56)=abb7(13)
      acd7(57)=abb7(31)
      acd7(58)=abb7(29)
      acd7(59)=abb7(30)
      acd7(60)=abb7(20)
      acd7(61)=dotproduct(ninjaE3,spvak1e1)
      acd7(62)=abb7(18)
      acd7(63)=2.0_ki*acd7(1)
      acd7(64)=acd7(63)*acd7(3)
      acd7(64)=acd7(64)+acd7(9)
      acd7(64)=acd7(64)*acd7(4)
      acd7(65)=2.0_ki*acd7(4)
      acd7(65)=acd7(7)*acd7(65)*acd7(5)
      acd7(64)=acd7(65)+acd7(64)+acd7(20)
      acd7(65)=acd7(18)*acd7(19)
      acd7(66)=acd7(15)*acd7(16)
      acd7(65)=acd7(65)+acd7(66)
      acd7(66)=-acd7(17)*acd7(65)
      acd7(67)=acd7(11)*acd7(14)
      acd7(68)=acd7(10)*acd7(13)
      acd7(67)=acd7(67)+acd7(68)
      acd7(68)=-acd7(12)*acd7(67)
      acd7(66)=acd7(68)+acd7(66)+acd7(64)
      acd7(66)=acd7(2)*acd7(66)
      acd7(68)=acd7(27)*acd7(28)
      acd7(69)=acd7(25)*acd7(26)
      acd7(68)=acd7(68)+acd7(69)
      acd7(69)=-acd7(17)*acd7(68)
      acd7(70)=acd7(22)*acd7(24)
      acd7(71)=acd7(21)*acd7(23)
      acd7(70)=acd7(70)+acd7(71)
      acd7(71)=-acd7(12)*acd7(70)
      acd7(72)=acd7(63)*acd7(6)
      acd7(72)=acd7(72)+acd7(8)
      acd7(72)=acd7(72)*acd7(4)
      acd7(72)=acd7(72)+acd7(29)
      acd7(69)=acd7(71)+acd7(69)+acd7(72)
      acd7(69)=acd7(5)*acd7(69)
      acd7(71)=acd7(15)*acd7(18)
      acd7(73)=acd7(71)*acd7(6)
      acd7(74)=acd7(25)*acd7(27)
      acd7(75)=acd7(74)*acd7(3)
      acd7(73)=acd7(73)+acd7(75)
      acd7(75)=-acd7(17)*acd7(73)
      acd7(76)=acd7(10)*acd7(11)
      acd7(77)=acd7(76)*acd7(6)
      acd7(78)=acd7(21)*acd7(22)
      acd7(79)=acd7(78)*acd7(3)
      acd7(77)=acd7(77)+acd7(79)
      acd7(79)=-acd7(12)*acd7(77)
      acd7(66)=acd7(66)+acd7(69)+acd7(75)+acd7(79)
      acd7(69)=acd7(15)*acd7(42)
      acd7(75)=acd7(10)*acd7(40)
      acd7(79)=acd7(63)*acd7(20)
      acd7(69)=acd7(79)+acd7(69)+acd7(75)
      acd7(75)=acd7(4)*acd7(9)
      acd7(79)=acd7(63)*acd7(75)
      acd7(80)=acd7(18)*acd7(37)
      acd7(81)=acd7(15)*acd7(38)
      acd7(80)=acd7(80)+acd7(81)
      acd7(81)=-acd7(17)*acd7(80)
      acd7(82)=acd7(11)*acd7(31)
      acd7(83)=acd7(10)*acd7(32)
      acd7(82)=acd7(82)+acd7(83)
      acd7(83)=-acd7(12)*acd7(82)
      acd7(84)=ninjaP+acd7(30)
      acd7(84)=acd7(4)*acd7(84)
      acd7(84)=acd7(41)+acd7(84)
      acd7(84)=acd7(5)*acd7(84)
      acd7(79)=acd7(84)+acd7(83)+acd7(81)+acd7(79)+acd7(69)
      acd7(79)=acd7(2)*acd7(79)
      acd7(81)=acd7(4)*acd7(8)
      acd7(81)=acd7(81)+acd7(29)
      acd7(83)=acd7(63)*acd7(81)
      acd7(84)=acd7(25)*acd7(45)
      acd7(85)=acd7(21)*acd7(44)
      acd7(83)=acd7(84)+acd7(85)+acd7(83)
      acd7(84)=acd7(27)*acd7(35)
      acd7(85)=acd7(25)*acd7(36)
      acd7(84)=acd7(84)+acd7(85)
      acd7(85)=-acd7(17)*acd7(84)
      acd7(86)=acd7(22)*acd7(33)
      acd7(87)=acd7(21)*acd7(34)
      acd7(86)=acd7(86)+acd7(87)
      acd7(87)=-acd7(12)*acd7(86)
      acd7(85)=acd7(87)+acd7(85)+acd7(83)
      acd7(85)=acd7(5)*acd7(85)
      acd7(87)=-acd7(9)*acd7(74)
      acd7(88)=-acd7(8)*acd7(71)
      acd7(87)=acd7(87)+acd7(88)
      acd7(87)=acd7(17)*acd7(87)
      acd7(88)=-acd7(9)*acd7(78)
      acd7(89)=-acd7(8)*acd7(76)
      acd7(88)=acd7(88)+acd7(89)
      acd7(88)=acd7(12)*acd7(88)
      acd7(74)=acd7(46)*acd7(74)
      acd7(78)=acd7(43)*acd7(78)
      acd7(71)=acd7(47)*acd7(71)
      acd7(76)=acd7(39)*acd7(76)
      acd7(71)=acd7(79)+acd7(85)+acd7(88)+acd7(87)+acd7(76)+acd7(71)+acd7(74)+a&
      &cd7(78)
      acd7(74)=acd7(2)*acd7(5)*acd7(4)
      acd7(68)=-ninjaP*acd7(68)
      acd7(76)=-acd7(35)*acd7(36)
      acd7(68)=acd7(76)+acd7(68)
      acd7(68)=acd7(17)*acd7(68)
      acd7(70)=-ninjaP*acd7(70)
      acd7(76)=-acd7(33)*acd7(34)
      acd7(70)=acd7(76)+acd7(70)
      acd7(70)=acd7(12)*acd7(70)
      acd7(76)=acd7(30)*acd7(81)
      acd7(78)=acd7(35)*acd7(45)
      acd7(79)=acd7(33)*acd7(44)
      acd7(81)=acd7(8)*acd7(41)
      acd7(72)=ninjaP*acd7(72)
      acd7(68)=acd7(70)+acd7(68)+acd7(72)+acd7(81)+acd7(79)+acd7(56)+acd7(78)+a&
      &cd7(76)
      acd7(68)=acd7(5)*acd7(68)
      acd7(64)=ninjaP*acd7(64)
      acd7(65)=-ninjaP*acd7(65)
      acd7(70)=-acd7(37)*acd7(38)
      acd7(65)=acd7(70)+acd7(65)
      acd7(65)=acd7(17)*acd7(65)
      acd7(67)=-ninjaP*acd7(67)
      acd7(70)=-acd7(31)*acd7(32)
      acd7(67)=acd7(70)+acd7(67)
      acd7(67)=acd7(12)*acd7(67)
      acd7(70)=acd7(75)+acd7(20)
      acd7(70)=acd7(30)*acd7(70)
      acd7(72)=acd7(37)*acd7(42)
      acd7(75)=acd7(31)*acd7(40)
      acd7(76)=acd7(9)*acd7(41)
      acd7(64)=acd7(67)+acd7(65)+acd7(76)+acd7(75)+acd7(53)+acd7(72)+acd7(64)+a&
      &cd7(70)
      acd7(64)=acd7(2)*acd7(64)
      acd7(65)=-acd7(9)*acd7(84)
      acd7(67)=-acd7(8)*acd7(80)
      acd7(70)=-ninjaP*acd7(73)
      acd7(65)=acd7(70)+acd7(65)+acd7(67)
      acd7(65)=acd7(17)*acd7(65)
      acd7(67)=-acd7(9)*acd7(86)
      acd7(70)=-acd7(8)*acd7(82)
      acd7(72)=-ninjaP*acd7(77)
      acd7(67)=acd7(72)+acd7(67)+acd7(70)
      acd7(67)=acd7(12)*acd7(67)
      acd7(70)=acd7(9)*acd7(83)
      acd7(69)=acd7(8)*acd7(69)
      acd7(72)=acd7(61)*acd7(62)
      acd7(73)=acd7(49)*acd7(50)
      acd7(75)=acd7(35)*acd7(46)
      acd7(75)=acd7(58)+acd7(75)
      acd7(75)=acd7(27)*acd7(75)
      acd7(76)=acd7(33)*acd7(43)
      acd7(76)=acd7(55)+acd7(76)
      acd7(76)=acd7(22)*acd7(76)
      acd7(77)=acd7(37)*acd7(47)
      acd7(77)=acd7(60)+acd7(77)
      acd7(77)=acd7(18)*acd7(77)
      acd7(78)=acd7(31)*acd7(39)
      acd7(78)=acd7(52)+acd7(78)
      acd7(78)=acd7(11)*acd7(78)
      acd7(79)=acd7(36)*acd7(46)
      acd7(79)=acd7(57)+acd7(79)
      acd7(79)=acd7(25)*acd7(79)
      acd7(80)=acd7(34)*acd7(43)
      acd7(80)=acd7(54)+acd7(80)
      acd7(80)=acd7(21)*acd7(80)
      acd7(81)=acd7(38)*acd7(47)
      acd7(81)=acd7(59)+acd7(81)
      acd7(81)=acd7(15)*acd7(81)
      acd7(82)=acd7(32)*acd7(39)
      acd7(82)=acd7(51)+acd7(82)
      acd7(82)=acd7(10)*acd7(82)
      acd7(63)=acd7(48)*acd7(63)
      acd7(63)=acd7(64)+acd7(68)+acd7(67)+acd7(65)+acd7(69)+acd7(63)+acd7(82)+a&
      &cd7(81)+acd7(80)+acd7(79)+acd7(78)+acd7(77)+acd7(76)+acd7(75)+acd7(72)+a&
      &cd7(73)+acd7(70)
      brack(ninjaidxt1mu0)=acd7(71)
      brack(ninjaidxt1mu2)=acd7(74)
      brack(ninjaidxt0mu0)=acd7(63)
      brack(ninjaidxt0mu2)=acd7(66)
   end subroutine brack_32
!---#] subroutine brack_32:
!---#[ subroutine numerator_t3:
   subroutine numerator_t3(ncut, a, b, c, param, deg, coeffs) &
   & bind(c, name="p0_gg_hhh_d7_0h0_ninja_t3")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki => ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd7_0h0
      implicit none
      integer(c_int), intent(in) :: ncut, deg
      complex(ki), dimension(0:3), intent(in) :: a, b, c
      complex(ki), intent(in) :: param
      complex(ki), dimension(4) :: vecA, vecB, vecC
      complex(ki), dimension(0:*), intent(out) :: coeffs
      integer :: t1
      complex(ki), dimension(4) :: qshift
      qshift = k3+k4+k5
      vecA(1:4) = + a(0:3) - qshift(1:4)
      vecB(1:4) = + b(0:3)
      vecC(1:4) = + c(0:3)
      if (deg.lt.0) return
      t1 = 0
      call cond_t(epspow.eq.t1,brack_31,vecA,vecB,vecC,param,coeffs)
      if (deg.le.(1+(0))) return
      call cond_t(epspow.eq.t1,brack_32,vecA,vecB,vecC,param,coeffs)
   end subroutine numerator_t3
!---#] subroutine numerator_t3:
end module     p0_gg_hhh_d7_0h0l131
