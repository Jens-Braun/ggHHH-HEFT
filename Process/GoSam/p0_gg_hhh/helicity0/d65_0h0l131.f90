module     p0_gg_hhh_d65_0h0l131
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d65_0h0l1 &
   ! &31.f90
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
      use p0_gg_hhh_abbrevd65_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: ninjaA, ninjaE3, ninjaE4
      complex(ki), intent(in) :: ninjaP
      complex(ki), dimension(1) :: acd65
      complex(ki), dimension (0:*), intent(inout) :: brack
      brack(ninjaidxt3mu0)=0.0_ki
      brack(ninjaidxt2mu0)=0.0_ki
   end subroutine brack_31
!---#] subroutine brack_31:
!---#[ subroutine brack_32:
   subroutine brack_32(ninjaA, ninjaE3, ninjaE4, ninjaP, brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd65_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: ninjaA, ninjaE3, ninjaE4
      complex(ki), intent(in) :: ninjaP
      complex(ki), dimension(136) :: acd65
      complex(ki), dimension (0:*), intent(inout) :: brack
      acd65(1)=dotproduct(ninjaE3,spvae2e1)
      acd65(2)=dotproduct(ninjaE3,spvae1e2)
      acd65(3)=abb65(131)
      acd65(4)=dotproduct(ninjaA,ninjaE3)
      acd65(5)=dotproduct(ninjaE3,spval3e2)
      acd65(6)=dotproduct(ninjaE3,spvae1l3)
      acd65(7)=abb65(127)
      acd65(8)=dotproduct(ninjaE3,spvae1k1)
      acd65(9)=dotproduct(ninjaE3,spvak1e2)
      acd65(10)=dotproduct(ninjaE3,spvae1k2)
      acd65(11)=dotproduct(ninjaE3,spvak2e2)
      acd65(12)=abb65(122)
      acd65(13)=dotproduct(ninjaE3,spvak1e1)
      acd65(14)=dotproduct(ninjaE3,spvae2k1)
      acd65(15)=dotproduct(ninjaE3,spval3e1)
      acd65(16)=dotproduct(ninjaE3,spvae2l3)
      acd65(17)=dotproduct(ninjaE3,spvak2e1)
      acd65(18)=dotproduct(ninjaE3,spvae2k2)
      acd65(19)=dotproduct(k1,ninjaE3)
      acd65(20)=abb65(14)
      acd65(21)=abb65(42)
      acd65(22)=dotproduct(ninjaA,ninjaA)
      acd65(23)=abb65(125)
      acd65(24)=dotproduct(ninjaA,spvae2e1)
      acd65(25)=dotproduct(ninjaA,spvae1e2)
      acd65(26)=abb65(10)
      acd65(27)=abb65(133)
      acd65(28)=abb65(20)
      acd65(29)=abb65(118)
      acd65(30)=abb65(32)
      acd65(31)=abb65(75)
      acd65(32)=dotproduct(ninjaE3,spvae1l4)
      acd65(33)=abb65(120)
      acd65(34)=dotproduct(ninjaE3,spval4e1)
      acd65(35)=abb65(101)
      acd65(36)=abb65(50)
      acd65(37)=abb65(34)
      acd65(38)=abb65(100)
      acd65(39)=abb65(112)
      acd65(40)=abb65(46)
      acd65(41)=abb65(55)
      acd65(42)=abb65(49)
      acd65(43)=abb65(81)
      acd65(44)=dotproduct(ninjaA,spval3e2)
      acd65(45)=dotproduct(ninjaA,spvak1e1)
      acd65(46)=dotproduct(ninjaA,spval3e1)
      acd65(47)=dotproduct(ninjaA,spvae1k1)
      acd65(48)=dotproduct(ninjaA,spvae2k1)
      acd65(49)=dotproduct(ninjaA,spvak2e1)
      acd65(50)=dotproduct(ninjaA,spvae2l3)
      acd65(51)=dotproduct(ninjaA,spvae1l3)
      acd65(52)=dotproduct(ninjaA,spvae1k2)
      acd65(53)=dotproduct(ninjaA,spvae2k2)
      acd65(54)=dotproduct(ninjaA,spvak1e2)
      acd65(55)=dotproduct(ninjaA,spvak2e2)
      acd65(56)=abb65(105)
      acd65(57)=abb65(52)
      acd65(58)=abb65(126)
      acd65(59)=abb65(151)
      acd65(60)=abb65(159)
      acd65(61)=abb65(130)
      acd65(62)=abb65(19)
      acd65(63)=dotproduct(ninjaE3,spval3k1)
      acd65(64)=abb65(28)
      acd65(65)=dotproduct(ninjaE3,spval4k1)
      acd65(66)=abb65(39)
      acd65(67)=abb65(108)
      acd65(68)=abb65(98)
      acd65(69)=abb65(84)
      acd65(70)=dotproduct(ninjaE3,spvak2k1)
      acd65(71)=abb65(58)
      acd65(72)=abb65(16)
      acd65(73)=abb65(22)
      acd65(74)=abb65(26)
      acd65(75)=abb65(43)
      acd65(76)=abb65(44)
      acd65(77)=abb65(41)
      acd65(78)=abb65(53)
      acd65(79)=abb65(18)
      acd65(80)=abb65(36)
      acd65(81)=abb65(145)
      acd65(82)=abb65(106)
      acd65(83)=dotproduct(ninjaE3,spvak1k2)
      acd65(84)=abb65(54)
      acd65(85)=dotproduct(ninjaE3,spvak1l3)
      acd65(86)=abb65(61)
      acd65(87)=dotproduct(ninjaE3,spvak1l4)
      acd65(88)=abb65(134)
      acd65(89)=abb65(57)
      acd65(90)=abb65(29)
      acd65(91)=abb65(63)
      acd65(92)=abb65(99)
      acd65(93)=abb65(152)
      acd65(94)=abb65(124)
      acd65(95)=abb65(156)
      acd65(96)=abb65(25)
      acd65(97)=abb65(30)
      acd65(98)=abb65(72)
      acd65(99)=abb65(59)
      acd65(100)=abb65(96)
      acd65(101)=abb65(37)
      acd65(102)=abb65(79)
      acd65(103)=abb65(141)
      acd65(104)=abb65(62)
      acd65(105)=abb65(146)
      acd65(106)=abb65(114)
      acd65(107)=abb65(80)
      acd65(108)=abb65(155)
      acd65(109)=abb65(33)
      acd65(110)=abb65(38)
      acd65(111)=abb65(40)
      acd65(112)=abb65(47)
      acd65(113)=abb65(117)
      acd65(114)=abb65(157)
      acd65(115)=abb65(67)
      acd65(116)=abb65(56)
      acd65(117)=acd65(2)*acd65(3)
      acd65(118)=acd65(1)*acd65(117)
      acd65(119)=acd65(8)*acd65(9)
      acd65(120)=acd65(6)*acd65(5)
      acd65(119)=acd65(119)-acd65(120)
      acd65(120)=acd65(7)*acd65(119)
      acd65(121)=2.0_ki*acd65(4)
      acd65(117)=acd65(121)*acd65(117)
      acd65(122)=-acd65(10)*acd65(11)*acd65(12)
      acd65(117)=acd65(117)+acd65(122)+acd65(120)
      acd65(117)=acd65(1)*acd65(117)
      acd65(120)=acd65(13)*acd65(14)
      acd65(122)=acd65(15)*acd65(16)
      acd65(120)=acd65(120)-acd65(122)
      acd65(122)=acd65(7)*acd65(120)
      acd65(123)=-acd65(17)*acd65(18)*acd65(12)
      acd65(122)=acd65(123)+acd65(122)
      acd65(122)=acd65(2)*acd65(122)
      acd65(117)=acd65(122)+acd65(117)
      acd65(122)=acd65(34)*acd65(35)
      acd65(123)=acd65(32)*acd65(33)
      acd65(124)=acd65(14)*acd65(36)
      acd65(125)=acd65(9)*acd65(42)
      acd65(126)=acd65(18)*acd65(41)
      acd65(127)=acd65(16)*acd65(38)
      acd65(128)=acd65(11)*acd65(43)
      acd65(129)=acd65(5)*acd65(26)
      acd65(130)=acd65(17)*acd65(37)
      acd65(131)=acd65(13)*acd65(28)
      acd65(132)=acd65(10)*acd65(40)
      acd65(133)=acd65(8)*acd65(31)
      acd65(134)=acd65(15)*acd65(30)
      acd65(135)=acd65(6)*acd65(39)
      acd65(136)=acd65(23)*acd65(121)
      acd65(122)=acd65(136)+acd65(135)+acd65(134)+acd65(133)+acd65(132)+acd65(1&
      &31)+acd65(130)+acd65(129)+acd65(128)+acd65(127)+acd65(126)+acd65(125)+ac&
      &d65(124)+acd65(122)+acd65(123)
      acd65(122)=acd65(122)*acd65(121)
      acd65(123)=acd65(9)*acd65(47)
      acd65(124)=-acd65(5)*acd65(51)
      acd65(125)=acd65(8)*acd65(54)
      acd65(126)=-acd65(6)*acd65(44)
      acd65(123)=acd65(126)+acd65(125)+acd65(123)+acd65(124)
      acd65(123)=acd65(7)*acd65(123)
      acd65(124)=acd65(3)*acd65(25)
      acd65(124)=acd65(27)+acd65(124)
      acd65(124)=acd65(124)*acd65(121)
      acd65(125)=acd65(70)*acd65(71)
      acd65(126)=acd65(65)*acd65(66)
      acd65(127)=acd65(63)*acd65(64)
      acd65(128)=acd65(19)*acd65(20)
      acd65(129)=-acd65(12)*acd65(52)
      acd65(129)=acd65(69)+acd65(129)
      acd65(129)=acd65(11)*acd65(129)
      acd65(130)=acd65(5)*acd65(56)
      acd65(131)=-acd65(12)*acd65(55)
      acd65(131)=acd65(68)+acd65(131)
      acd65(131)=acd65(10)*acd65(131)
      acd65(132)=acd65(8)*acd65(62)
      acd65(133)=acd65(6)*acd65(67)
      acd65(134)=ninjaP+acd65(22)
      acd65(134)=acd65(3)*acd65(134)
      acd65(134)=acd65(61)+acd65(134)
      acd65(134)=acd65(2)*acd65(134)
      acd65(123)=acd65(134)+acd65(124)+acd65(123)+acd65(133)+acd65(132)+acd65(1&
      &31)+acd65(130)+acd65(129)+acd65(128)+acd65(127)+acd65(125)+acd65(126)
      acd65(123)=acd65(1)*acd65(123)
      acd65(124)=acd65(14)*acd65(45)
      acd65(125)=-acd65(16)*acd65(46)
      acd65(126)=acd65(13)*acd65(48)
      acd65(127)=-acd65(15)*acd65(50)
      acd65(124)=acd65(127)+acd65(126)+acd65(124)+acd65(125)
      acd65(124)=acd65(7)*acd65(124)
      acd65(125)=acd65(3)*acd65(24)
      acd65(125)=acd65(29)+acd65(125)
      acd65(121)=acd65(125)*acd65(121)
      acd65(125)=-acd65(87)*acd65(88)
      acd65(126)=acd65(85)*acd65(86)
      acd65(127)=acd65(83)*acd65(84)
      acd65(128)=acd65(19)*acd65(21)
      acd65(129)=-acd65(12)*acd65(49)
      acd65(129)=acd65(82)+acd65(129)
      acd65(129)=acd65(18)*acd65(129)
      acd65(130)=acd65(16)*acd65(81)
      acd65(131)=-acd65(12)*acd65(53)
      acd65(131)=acd65(80)+acd65(131)
      acd65(131)=acd65(17)*acd65(131)
      acd65(132)=acd65(13)*acd65(72)
      acd65(133)=acd65(15)*acd65(79)
      acd65(121)=acd65(121)+acd65(124)+acd65(133)+acd65(132)+acd65(131)+acd65(1&
      &30)+acd65(129)+acd65(128)+acd65(127)+acd65(125)+acd65(126)
      acd65(121)=acd65(2)*acd65(121)
      acd65(124)=acd65(34)*acd65(106)
      acd65(125)=acd65(9)*acd65(113)
      acd65(126)=acd65(11)*acd65(114)
      acd65(127)=acd65(5)*acd65(59)
      acd65(128)=acd65(17)*acd65(111)
      acd65(129)=acd65(13)*acd65(76)
      acd65(130)=acd65(15)*acd65(93)
      acd65(124)=acd65(130)+acd65(129)+acd65(128)+acd65(127)+acd65(126)+acd65(1&
      &24)+acd65(125)
      acd65(124)=acd65(6)*acd65(124)
      acd65(125)=acd65(32)*acd65(90)
      acd65(126)=acd65(14)*acd65(91)
      acd65(127)=acd65(18)*acd65(95)
      acd65(128)=acd65(16)*acd65(92)
      acd65(129)=acd65(10)*acd65(94)
      acd65(130)=acd65(8)*acd65(89)
      acd65(125)=acd65(130)+acd65(129)+acd65(128)+acd65(127)+acd65(125)+acd65(1&
      &26)
      acd65(125)=acd65(15)*acd65(125)
      acd65(126)=acd65(34)*acd65(107)
      acd65(127)=acd65(9)*acd65(115)
      acd65(128)=-acd65(12)*acd65(24)
      acd65(128)=acd65(116)+acd65(128)
      acd65(128)=acd65(11)*acd65(128)
      acd65(129)=-acd65(5)*acd65(60)
      acd65(130)=acd65(13)*acd65(77)
      acd65(126)=acd65(130)+acd65(129)+acd65(128)+acd65(126)+acd65(127)
      acd65(126)=acd65(10)*acd65(126)
      acd65(127)=acd65(34)*acd65(96)
      acd65(128)=acd65(9)*acd65(98)
      acd65(129)=acd65(11)*acd65(99)
      acd65(130)=acd65(5)*acd65(57)
      acd65(131)=acd65(17)*acd65(97)
      acd65(127)=acd65(131)+acd65(130)+acd65(129)+acd65(127)+acd65(128)
      acd65(127)=acd65(8)*acd65(127)
      acd65(128)=acd65(34)*acd65(100)
      acd65(129)=acd65(9)*acd65(102)
      acd65(130)=-acd65(11)*acd65(103)
      acd65(131)=acd65(5)*acd65(58)
      acd65(128)=acd65(131)+acd65(130)+acd65(129)+acd65(128)
      acd65(128)=acd65(32)*acd65(128)
      acd65(129)=acd65(32)*acd65(101)
      acd65(130)=acd65(14)*acd65(109)
      acd65(131)=-acd65(12)*acd65(25)
      acd65(131)=acd65(112)+acd65(131)
      acd65(131)=acd65(18)*acd65(131)
      acd65(132)=acd65(16)*acd65(110)
      acd65(129)=acd65(132)+acd65(131)+acd65(129)+acd65(130)
      acd65(129)=acd65(17)*acd65(129)
      acd65(130)=acd65(32)*acd65(73)
      acd65(131)=acd65(14)*acd65(74)
      acd65(132)=acd65(18)*acd65(78)
      acd65(133)=acd65(16)*acd65(75)
      acd65(130)=acd65(133)+acd65(132)+acd65(130)+acd65(131)
      acd65(130)=acd65(13)*acd65(130)
      acd65(131)=acd65(14)*acd65(104)
      acd65(132)=acd65(18)*acd65(108)
      acd65(133)=acd65(16)*acd65(105)
      acd65(131)=acd65(133)+acd65(132)+acd65(131)
      acd65(131)=acd65(34)*acd65(131)
      acd65(120)=acd65(25)*acd65(120)
      acd65(119)=acd65(24)*acd65(119)
      acd65(119)=acd65(119)+acd65(120)
      acd65(119)=acd65(7)*acd65(119)
      acd65(119)=acd65(123)+acd65(121)+acd65(122)+acd65(119)+acd65(124)+acd65(1&
      &25)+acd65(127)+acd65(126)+acd65(130)+acd65(129)+acd65(128)+acd65(131)
      brack(ninjaidxt1mu0)=acd65(117)
      brack(ninjaidxt1mu2)=0.0_ki
      brack(ninjaidxt0mu0)=acd65(119)
      brack(ninjaidxt0mu2)=acd65(118)
   end subroutine brack_32
!---#] subroutine brack_32:
!---#[ subroutine numerator_t3:
   subroutine numerator_t3(ncut, a, b, c, param, deg, coeffs) &
   & bind(c, name="p0_gg_hhh_d65_0h0_ninja_t3")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki => ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd65_0h0
      implicit none
      integer(c_int), intent(in) :: ncut, deg
      complex(ki), dimension(0:3), intent(in) :: a, b, c
      complex(ki), intent(in) :: param
      complex(ki), dimension(4) :: vecA, vecB, vecC
      complex(ki), dimension(0:*), intent(out) :: coeffs
      integer :: t1
      complex(ki), dimension(4) :: qshift
      qshift = -k2+k5
      vecA(1:4) = - a(0:3) - qshift(1:4)
      vecB(1:4) = - b(0:3)
      vecC(1:4) = - c(0:3)
      if (deg.lt.0) return
      t1 = 0
      call cond_t(epspow.eq.t1,brack_31,vecA,vecB,vecC,param,coeffs)
      if (deg.le.(1+(0))) return
      call cond_t(epspow.eq.t1,brack_32,vecA,vecB,vecC,param,coeffs)
   end subroutine numerator_t3
!---#] subroutine numerator_t3:
end module     p0_gg_hhh_d65_0h0l131
