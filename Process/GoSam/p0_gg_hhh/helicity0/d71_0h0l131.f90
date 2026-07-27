module     p0_gg_hhh_d71_0h0l131
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d71_0h0l1 &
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
      use p0_gg_hhh_abbrevd71_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: ninjaA, ninjaE3, ninjaE4
      complex(ki), intent(in) :: ninjaP
      complex(ki), dimension(1) :: acd71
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
      use p0_gg_hhh_abbrevd71_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: ninjaA, ninjaE3, ninjaE4
      complex(ki), intent(in) :: ninjaP
      complex(ki), dimension(136) :: acd71
      complex(ki), dimension (0:*), intent(inout) :: brack
      acd71(1)=dotproduct(ninjaE3,spvae2e1)
      acd71(2)=dotproduct(ninjaE3,spvae1e2)
      acd71(3)=abb71(131)
      acd71(4)=dotproduct(ninjaA,ninjaE3)
      acd71(5)=dotproduct(ninjaE3,spval4e2)
      acd71(6)=dotproduct(ninjaE3,spvae1l4)
      acd71(7)=abb71(127)
      acd71(8)=dotproduct(ninjaE3,spvae1k1)
      acd71(9)=dotproduct(ninjaE3,spvak1e2)
      acd71(10)=dotproduct(ninjaE3,spvak2e1)
      acd71(11)=dotproduct(ninjaE3,spvae2k2)
      acd71(12)=abb71(122)
      acd71(13)=dotproduct(ninjaE3,spvae1k2)
      acd71(14)=dotproduct(ninjaE3,spvak2e2)
      acd71(15)=dotproduct(ninjaE3,spvak1e1)
      acd71(16)=dotproduct(ninjaE3,spvae2k1)
      acd71(17)=dotproduct(ninjaE3,spval4e1)
      acd71(18)=dotproduct(ninjaE3,spvae2l4)
      acd71(19)=dotproduct(k1,ninjaE3)
      acd71(20)=abb71(14)
      acd71(21)=abb71(42)
      acd71(22)=dotproduct(ninjaA,ninjaA)
      acd71(23)=abb71(125)
      acd71(24)=dotproduct(ninjaA,spvae2e1)
      acd71(25)=dotproduct(ninjaA,spvae1e2)
      acd71(26)=abb71(10)
      acd71(27)=abb71(75)
      acd71(28)=abb71(30)
      acd71(29)=abb71(133)
      acd71(30)=abb71(20)
      acd71(31)=abb71(118)
      acd71(32)=abb71(32)
      acd71(33)=abb71(100)
      acd71(34)=abb71(50)
      acd71(35)=abb71(143)
      acd71(36)=dotproduct(ninjaE3,spvae1l3)
      acd71(37)=abb71(112)
      acd71(38)=abb71(41)
      acd71(39)=dotproduct(ninjaE3,spval3e1)
      acd71(40)=abb71(65)
      acd71(41)=abb71(81)
      acd71(42)=abb71(55)
      acd71(43)=abb71(49)
      acd71(44)=dotproduct(ninjaA,spval4e2)
      acd71(45)=dotproduct(ninjaA,spvae1k1)
      acd71(46)=dotproduct(ninjaA,spvak2e1)
      acd71(47)=dotproduct(ninjaA,spvak1e1)
      acd71(48)=dotproduct(ninjaA,spval4e1)
      acd71(49)=dotproduct(ninjaA,spvae2l4)
      acd71(50)=dotproduct(ninjaA,spvae2k1)
      acd71(51)=dotproduct(ninjaA,spvae1l4)
      acd71(52)=dotproduct(ninjaA,spvae1k2)
      acd71(53)=dotproduct(ninjaA,spvak2e2)
      acd71(54)=dotproduct(ninjaA,spvae2k2)
      acd71(55)=dotproduct(ninjaA,spvak1e2)
      acd71(56)=abb71(25)
      acd71(57)=abb71(105)
      acd71(58)=abb71(146)
      acd71(59)=abb71(120)
      acd71(60)=abb71(159)
      acd71(61)=abb71(13)
      acd71(62)=abb71(19)
      acd71(63)=abb71(52)
      acd71(64)=abb71(43)
      acd71(65)=abb71(57)
      acd71(66)=abb71(59)
      acd71(67)=abb71(34)
      acd71(68)=abb71(36)
      acd71(69)=abb71(33)
      acd71(70)=abb71(37)
      acd71(71)=abb71(38)
      acd71(72)=abb71(47)
      acd71(73)=abb71(130)
      acd71(74)=dotproduct(ninjaE3,spval4k1)
      acd71(75)=abb71(28)
      acd71(76)=dotproduct(ninjaE3,spval3k1)
      acd71(77)=abb71(29)
      acd71(78)=abb71(108)
      acd71(79)=abb71(56)
      acd71(80)=abb71(84)
      acd71(81)=dotproduct(ninjaE3,spvak2k1)
      acd71(82)=abb71(58)
      acd71(83)=abb71(16)
      acd71(84)=abb71(22)
      acd71(85)=abb71(26)
      acd71(86)=abb71(44)
      acd71(87)=abb71(66)
      acd71(88)=abb71(40)
      acd71(89)=abb71(68)
      acd71(90)=abb71(18)
      acd71(91)=abb71(138)
      acd71(92)=abb71(106)
      acd71(93)=dotproduct(ninjaE3,spvak1k2)
      acd71(94)=abb71(54)
      acd71(95)=dotproduct(ninjaE3,spvak1l4)
      acd71(96)=abb71(61)
      acd71(97)=dotproduct(ninjaE3,spvak1l3)
      acd71(98)=abb71(134)
      acd71(99)=abb71(147)
      acd71(100)=abb71(62)
      acd71(101)=abb71(150)
      acd71(102)=abb71(85)
      acd71(103)=abb71(98)
      acd71(104)=abb71(155)
      acd71(105)=abb71(91)
      acd71(106)=abb71(63)
      acd71(107)=abb71(152)
      acd71(108)=abb71(157)
      acd71(109)=abb71(142)
      acd71(110)=abb71(96)
      acd71(111)=abb71(153)
      acd71(112)=abb71(79)
      acd71(113)=abb71(80)
      acd71(114)=abb71(46)
      acd71(115)=abb71(87)
      acd71(116)=abb71(156)
      acd71(117)=acd71(2)*acd71(3)
      acd71(118)=acd71(1)*acd71(117)
      acd71(119)=acd71(8)*acd71(9)
      acd71(120)=acd71(6)*acd71(5)
      acd71(119)=acd71(119)-acd71(120)
      acd71(120)=acd71(7)*acd71(119)
      acd71(121)=2.0_ki*acd71(4)
      acd71(117)=acd71(121)*acd71(117)
      acd71(122)=-acd71(13)*acd71(14)*acd71(12)
      acd71(117)=acd71(117)+acd71(122)+acd71(120)
      acd71(117)=acd71(1)*acd71(117)
      acd71(120)=acd71(15)*acd71(16)
      acd71(122)=acd71(17)*acd71(18)
      acd71(120)=acd71(120)-acd71(122)
      acd71(122)=acd71(7)*acd71(120)
      acd71(123)=-acd71(10)*acd71(11)*acd71(12)
      acd71(122)=acd71(123)+acd71(122)
      acd71(122)=acd71(2)*acd71(122)
      acd71(117)=acd71(122)+acd71(117)
      acd71(122)=acd71(39)*acd71(40)
      acd71(123)=acd71(36)*acd71(37)
      acd71(124)=acd71(16)*acd71(34)
      acd71(125)=acd71(9)*acd71(43)
      acd71(126)=acd71(18)*acd71(33)
      acd71(127)=acd71(14)*acd71(41)
      acd71(128)=acd71(11)*acd71(42)
      acd71(129)=acd71(5)*acd71(26)
      acd71(130)=acd71(15)*acd71(30)
      acd71(131)=acd71(13)*acd71(38)
      acd71(132)=acd71(10)*acd71(28)
      acd71(133)=acd71(8)*acd71(27)
      acd71(134)=acd71(17)*acd71(32)
      acd71(135)=acd71(6)*acd71(35)
      acd71(136)=acd71(23)*acd71(121)
      acd71(122)=acd71(136)+acd71(135)+acd71(134)+acd71(133)+acd71(132)+acd71(1&
      &31)+acd71(130)+acd71(129)+acd71(128)+acd71(127)+acd71(126)+acd71(125)+ac&
      &d71(124)+acd71(122)+acd71(123)
      acd71(122)=acd71(122)*acd71(121)
      acd71(123)=acd71(9)*acd71(45)
      acd71(124)=-acd71(5)*acd71(51)
      acd71(125)=acd71(8)*acd71(55)
      acd71(126)=-acd71(6)*acd71(44)
      acd71(123)=acd71(126)+acd71(125)+acd71(123)+acd71(124)
      acd71(123)=acd71(7)*acd71(123)
      acd71(124)=acd71(3)*acd71(25)
      acd71(124)=acd71(29)+acd71(124)
      acd71(124)=acd71(124)*acd71(121)
      acd71(125)=acd71(81)*acd71(82)
      acd71(126)=acd71(76)*acd71(77)
      acd71(127)=acd71(74)*acd71(75)
      acd71(128)=acd71(19)*acd71(20)
      acd71(129)=-acd71(12)*acd71(52)
      acd71(129)=acd71(80)+acd71(129)
      acd71(129)=acd71(14)*acd71(129)
      acd71(130)=acd71(5)*acd71(57)
      acd71(131)=-acd71(12)*acd71(53)
      acd71(131)=acd71(79)+acd71(131)
      acd71(131)=acd71(13)*acd71(131)
      acd71(132)=acd71(8)*acd71(62)
      acd71(133)=acd71(6)*acd71(78)
      acd71(134)=ninjaP+acd71(22)
      acd71(134)=acd71(3)*acd71(134)
      acd71(134)=acd71(73)+acd71(134)
      acd71(134)=acd71(2)*acd71(134)
      acd71(123)=acd71(134)+acd71(124)+acd71(123)+acd71(133)+acd71(132)+acd71(1&
      &31)+acd71(130)+acd71(129)+acd71(128)+acd71(127)+acd71(125)+acd71(126)
      acd71(123)=acd71(1)*acd71(123)
      acd71(124)=acd71(16)*acd71(47)
      acd71(125)=-acd71(18)*acd71(48)
      acd71(126)=acd71(15)*acd71(50)
      acd71(127)=-acd71(17)*acd71(49)
      acd71(124)=acd71(127)+acd71(126)+acd71(124)+acd71(125)
      acd71(124)=acd71(7)*acd71(124)
      acd71(125)=acd71(3)*acd71(24)
      acd71(125)=acd71(31)+acd71(125)
      acd71(121)=acd71(125)*acd71(121)
      acd71(125)=-acd71(97)*acd71(98)
      acd71(126)=acd71(95)*acd71(96)
      acd71(127)=acd71(93)*acd71(94)
      acd71(128)=acd71(19)*acd71(21)
      acd71(129)=acd71(18)*acd71(91)
      acd71(130)=-acd71(12)*acd71(46)
      acd71(130)=acd71(92)+acd71(130)
      acd71(130)=acd71(11)*acd71(130)
      acd71(131)=acd71(15)*acd71(83)
      acd71(132)=-acd71(12)*acd71(54)
      acd71(132)=acd71(67)+acd71(132)
      acd71(132)=acd71(10)*acd71(132)
      acd71(133)=acd71(17)*acd71(90)
      acd71(121)=acd71(121)+acd71(124)+acd71(133)+acd71(132)+acd71(131)+acd71(1&
      &30)+acd71(129)+acd71(128)+acd71(127)+acd71(125)+acd71(126)
      acd71(121)=acd71(2)*acd71(121)
      acd71(124)=acd71(39)*acd71(107)
      acd71(125)=acd71(9)*acd71(109)
      acd71(126)=acd71(14)*acd71(108)
      acd71(127)=acd71(5)*acd71(58)
      acd71(128)=acd71(15)*acd71(86)
      acd71(129)=acd71(10)*acd71(70)
      acd71(130)=acd71(17)*acd71(101)
      acd71(124)=acd71(130)+acd71(129)+acd71(128)+acd71(127)+acd71(126)+acd71(1&
      &24)+acd71(125)
      acd71(124)=acd71(6)*acd71(124)
      acd71(125)=acd71(36)*acd71(102)
      acd71(126)=acd71(16)*acd71(100)
      acd71(127)=acd71(18)*acd71(99)
      acd71(128)=acd71(11)*acd71(104)
      acd71(129)=acd71(13)*acd71(103)
      acd71(130)=acd71(8)*acd71(63)
      acd71(125)=acd71(130)+acd71(129)+acd71(128)+acd71(127)+acd71(125)+acd71(1&
      &26)
      acd71(125)=acd71(17)*acd71(125)
      acd71(126)=acd71(39)*acd71(113)
      acd71(127)=acd71(9)*acd71(115)
      acd71(128)=-acd71(12)*acd71(24)
      acd71(128)=acd71(114)+acd71(128)
      acd71(128)=acd71(14)*acd71(128)
      acd71(129)=-acd71(5)*acd71(60)
      acd71(130)=acd71(15)*acd71(88)
      acd71(126)=acd71(130)+acd71(129)+acd71(128)+acd71(126)+acd71(127)
      acd71(126)=acd71(13)*acd71(126)
      acd71(127)=acd71(39)*acd71(64)
      acd71(128)=acd71(9)*acd71(66)
      acd71(129)=acd71(14)*acd71(65)
      acd71(130)=acd71(5)*acd71(56)
      acd71(131)=acd71(10)*acd71(61)
      acd71(127)=acd71(131)+acd71(130)+acd71(129)+acd71(127)+acd71(128)
      acd71(127)=acd71(8)*acd71(127)
      acd71(128)=acd71(39)*acd71(110)
      acd71(129)=acd71(9)*acd71(112)
      acd71(130)=-acd71(14)*acd71(111)
      acd71(131)=acd71(5)*acd71(59)
      acd71(128)=acd71(131)+acd71(130)+acd71(129)+acd71(128)
      acd71(128)=acd71(36)*acd71(128)
      acd71(129)=acd71(36)*acd71(87)
      acd71(130)=acd71(16)*acd71(85)
      acd71(131)=acd71(18)*acd71(84)
      acd71(132)=acd71(11)*acd71(89)
      acd71(129)=acd71(132)+acd71(131)+acd71(129)+acd71(130)
      acd71(129)=acd71(15)*acd71(129)
      acd71(130)=acd71(36)*acd71(71)
      acd71(131)=acd71(16)*acd71(69)
      acd71(132)=acd71(18)*acd71(68)
      acd71(133)=-acd71(12)*acd71(25)
      acd71(133)=acd71(72)+acd71(133)
      acd71(133)=acd71(11)*acd71(133)
      acd71(130)=acd71(133)+acd71(132)+acd71(130)+acd71(131)
      acd71(130)=acd71(10)*acd71(130)
      acd71(131)=acd71(16)*acd71(106)
      acd71(132)=acd71(18)*acd71(105)
      acd71(133)=acd71(11)*acd71(116)
      acd71(131)=acd71(133)+acd71(132)+acd71(131)
      acd71(131)=acd71(39)*acd71(131)
      acd71(120)=acd71(25)*acd71(120)
      acd71(119)=acd71(24)*acd71(119)
      acd71(119)=acd71(119)+acd71(120)
      acd71(119)=acd71(7)*acd71(119)
      acd71(119)=acd71(123)+acd71(121)+acd71(122)+acd71(119)+acd71(124)+acd71(1&
      &25)+acd71(127)+acd71(130)+acd71(126)+acd71(129)+acd71(128)+acd71(131)
      brack(ninjaidxt1mu0)=acd71(117)
      brack(ninjaidxt1mu2)=0.0_ki
      brack(ninjaidxt0mu0)=acd71(119)
      brack(ninjaidxt0mu2)=acd71(118)
   end subroutine brack_32
!---#] subroutine brack_32:
!---#[ subroutine numerator_t3:
   subroutine numerator_t3(ncut, a, b, c, param, deg, coeffs) &
   & bind(c, name="p0_gg_hhh_d71_0h0_ninja_t3")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki => ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd71_0h0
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
end module     p0_gg_hhh_d71_0h0l131
