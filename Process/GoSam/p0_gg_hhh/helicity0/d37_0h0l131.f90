module     p0_gg_hhh_d37_0h0l131
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d37_0h0l1 &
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
      use p0_gg_hhh_abbrevd37_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: ninjaA, ninjaE3, ninjaE4
      complex(ki), intent(in) :: ninjaP
      complex(ki), dimension(1) :: acd37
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
      use p0_gg_hhh_abbrevd37_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: ninjaA, ninjaE3, ninjaE4
      complex(ki), intent(in) :: ninjaP
      complex(ki), dimension(131) :: acd37
      complex(ki), dimension (0:*), intent(inout) :: brack
      acd37(1)=dotproduct(ninjaE3,spvae1e2)
      acd37(2)=dotproduct(ninjaE3,spvae2e1)
      acd37(3)=abb37(77)
      acd37(4)=dotproduct(ninjaA,ninjaE3)
      acd37(5)=dotproduct(ninjaE3,spvak2e1)
      acd37(6)=dotproduct(ninjaE3,spvae2k2)
      acd37(7)=abb37(11)
      acd37(8)=dotproduct(ninjaE3,spvak1e1)
      acd37(9)=dotproduct(ninjaE3,spvae2k1)
      acd37(10)=abb37(9)
      acd37(11)=dotproduct(ninjaE3,spval3e1)
      acd37(12)=dotproduct(ninjaE3,spvae2l3)
      acd37(13)=dotproduct(ninjaE3,spval4e1)
      acd37(14)=dotproduct(ninjaE3,spvae2l4)
      acd37(15)=dotproduct(ninjaE3,spvae1k1)
      acd37(16)=dotproduct(ninjaE3,spvak1e2)
      acd37(17)=dotproduct(ninjaE3,spvae1l3)
      acd37(18)=dotproduct(ninjaE3,spval3e2)
      acd37(19)=dotproduct(ninjaE3,spvae1l4)
      acd37(20)=dotproduct(ninjaE3,spval4e2)
      acd37(21)=dotproduct(ninjaE3,spvae1k2)
      acd37(22)=dotproduct(ninjaE3,spvak2e2)
      acd37(23)=dotproduct(k2,ninjaE3)
      acd37(24)=abb37(17)
      acd37(25)=abb37(35)
      acd37(26)=abb37(40)
      acd37(27)=abb37(25)
      acd37(28)=dotproduct(ninjaA,ninjaA)
      acd37(29)=abb37(28)
      acd37(30)=dotproduct(ninjaA,spvae1e2)
      acd37(31)=dotproduct(ninjaA,spvae2e1)
      acd37(32)=abb37(15)
      acd37(33)=abb37(37)
      acd37(34)=abb37(34)
      acd37(35)=abb37(65)
      acd37(36)=abb37(47)
      acd37(37)=abb37(71)
      acd37(38)=abb37(45)
      acd37(39)=abb37(23)
      acd37(40)=abb37(27)
      acd37(41)=abb37(83)
      acd37(42)=abb37(86)
      acd37(43)=abb37(56)
      acd37(44)=abb37(49)
      acd37(45)=abb37(70)
      acd37(46)=dotproduct(ninjaA,spvak2e1)
      acd37(47)=dotproduct(ninjaA,spvak1e1)
      acd37(48)=dotproduct(ninjaA,spvae2k1)
      acd37(49)=dotproduct(ninjaA,spvae1k1)
      acd37(50)=dotproduct(ninjaA,spvak1e2)
      acd37(51)=dotproduct(ninjaA,spval3e1)
      acd37(52)=dotproduct(ninjaA,spvae2l3)
      acd37(53)=dotproduct(ninjaA,spvae1l3)
      acd37(54)=dotproduct(ninjaA,spval3e2)
      acd37(55)=dotproduct(ninjaA,spval4e1)
      acd37(56)=dotproduct(ninjaA,spvae2l4)
      acd37(57)=dotproduct(ninjaA,spvae1l4)
      acd37(58)=dotproduct(ninjaA,spval4e2)
      acd37(59)=dotproduct(ninjaA,spvae2k2)
      acd37(60)=dotproduct(ninjaA,spvae1k2)
      acd37(61)=dotproduct(ninjaA,spvak2e2)
      acd37(62)=abb37(7)
      acd37(63)=abb37(89)
      acd37(64)=abb37(52)
      acd37(65)=abb37(12)
      acd37(66)=dotproduct(ninjaE3,spvak1k2)
      acd37(67)=abb37(18)
      acd37(68)=abb37(67)
      acd37(69)=abb37(46)
      acd37(70)=abb37(72)
      acd37(71)=abb37(41)
      acd37(72)=abb37(87)
      acd37(73)=abb37(80)
      acd37(74)=abb37(54)
      acd37(75)=dotproduct(ninjaE3,spvak2k1)
      acd37(76)=abb37(36)
      acd37(77)=dotproduct(ninjaE3,spval3k2)
      acd37(78)=abb37(78)
      acd37(79)=dotproduct(ninjaE3,spval3k1)
      acd37(80)=abb37(85)
      acd37(81)=abb37(61)
      acd37(82)=abb37(68)
      acd37(83)=abb37(82)
      acd37(84)=abb37(57)
      acd37(85)=abb37(64)
      acd37(86)=abb37(48)
      acd37(87)=abb37(88)
      acd37(88)=abb37(59)
      acd37(89)=abb37(21)
      acd37(90)=abb37(74)
      acd37(91)=abb37(44)
      acd37(92)=abb37(51)
      acd37(93)=abb37(39)
      acd37(94)=dotproduct(ninjaE3,spvak2l3)
      acd37(95)=abb37(73)
      acd37(96)=dotproduct(ninjaE3,spvak1l3)
      acd37(97)=abb37(79)
      acd37(98)=abb37(50)
      acd37(99)=abb37(60)
      acd37(100)=abb37(19)
      acd37(101)=abb37(63)
      acd37(102)=abb37(53)
      acd37(103)=abb37(38)
      acd37(104)=abb37(55)
      acd37(105)=abb37(75)
      acd37(106)=abb37(76)
      acd37(107)=acd37(3)*acd37(2)
      acd37(108)=acd37(107)*acd37(1)
      acd37(109)=acd37(15)*acd37(16)
      acd37(110)=acd37(19)*acd37(20)
      acd37(111)=acd37(18)*acd37(17)
      acd37(109)=acd37(111)+acd37(109)-acd37(110)
      acd37(110)=acd37(10)*acd37(2)
      acd37(111)=acd37(110)*acd37(109)
      acd37(112)=acd37(8)*acd37(9)
      acd37(113)=acd37(13)*acd37(14)
      acd37(114)=acd37(12)*acd37(11)
      acd37(112)=acd37(114)+acd37(112)-acd37(113)
      acd37(113)=acd37(10)*acd37(1)
      acd37(114)=acd37(113)*acd37(112)
      acd37(115)=2.0_ki*acd37(4)
      acd37(116)=acd37(107)*acd37(115)
      acd37(117)=acd37(6)*acd37(7)
      acd37(118)=acd37(117)*acd37(5)
      acd37(116)=acd37(118)+acd37(116)
      acd37(118)=acd37(1)*acd37(116)
      acd37(119)=acd37(22)*acd37(7)
      acd37(120)=acd37(119)*acd37(21)
      acd37(121)=acd37(2)*acd37(120)
      acd37(111)=acd37(121)+acd37(114)+acd37(111)+acd37(118)
      acd37(114)=acd37(61)*acd37(7)
      acd37(114)=acd37(91)+acd37(114)
      acd37(114)=acd37(21)*acd37(114)
      acd37(118)=acd37(26)*acd37(23)
      acd37(121)=acd37(38)*acd37(115)
      acd37(119)=acd37(60)*acd37(119)
      acd37(122)=acd37(70)*acd37(1)
      acd37(123)=acd37(85)*acd37(15)
      acd37(124)=acd37(86)*acd37(16)
      acd37(125)=acd37(88)*acd37(17)
      acd37(126)=acd37(89)*acd37(19)
      acd37(127)=acd37(90)*acd37(20)
      acd37(128)=acd37(92)*acd37(22)
      acd37(129)=acd37(93)*acd37(66)
      acd37(130)=acd37(95)*acd37(94)
      acd37(131)=-acd37(97)*acd37(96)
      acd37(114)=acd37(122)+acd37(131)+acd37(130)+acd37(129)+acd37(128)+acd37(1&
      &27)+acd37(126)+acd37(125)+acd37(124)+acd37(123)+acd37(119)+acd37(121)+ac&
      &d37(118)+acd37(114)
      acd37(114)=acd37(2)*acd37(114)
      acd37(118)=ninjaP+acd37(28)
      acd37(107)=acd37(107)*acd37(118)
      acd37(118)=acd37(59)*acd37(7)
      acd37(118)=acd37(62)+acd37(118)
      acd37(118)=acd37(5)*acd37(118)
      acd37(119)=acd37(25)*acd37(23)
      acd37(121)=acd37(33)*acd37(115)
      acd37(117)=acd37(46)*acd37(117)
      acd37(122)=acd37(68)*acd37(8)
      acd37(123)=acd37(69)*acd37(9)
      acd37(124)=acd37(71)*acd37(11)
      acd37(125)=acd37(72)*acd37(13)
      acd37(126)=acd37(73)*acd37(14)
      acd37(127)=acd37(74)*acd37(6)
      acd37(128)=acd37(76)*acd37(75)
      acd37(129)=acd37(78)*acd37(77)
      acd37(130)=-acd37(80)*acd37(79)
      acd37(107)=acd37(130)+acd37(129)+acd37(128)+acd37(127)+acd37(126)+acd37(1&
      &25)+acd37(124)+acd37(123)+acd37(122)+acd37(117)+acd37(121)+acd37(119)+ac&
      &d37(107)+acd37(118)
      acd37(107)=acd37(1)*acd37(107)
      acd37(117)=acd37(34)*acd37(8)
      acd37(118)=acd37(36)*acd37(15)
      acd37(119)=acd37(32)*acd37(5)
      acd37(121)=acd37(35)*acd37(9)
      acd37(122)=acd37(37)*acd37(16)
      acd37(123)=acd37(39)*acd37(11)
      acd37(124)=acd37(40)*acd37(17)
      acd37(125)=acd37(41)*acd37(14)
      acd37(126)=acd37(42)*acd37(20)
      acd37(127)=acd37(43)*acd37(6)
      acd37(128)=acd37(44)*acd37(21)
      acd37(129)=acd37(45)*acd37(22)
      acd37(117)=acd37(129)+acd37(128)+acd37(127)+acd37(126)+acd37(125)+acd37(1&
      &24)+acd37(123)+acd37(122)+acd37(121)+acd37(119)+acd37(118)+acd37(117)
      acd37(117)=acd37(115)*acd37(117)
      acd37(118)=acd37(49)*acd37(16)
      acd37(119)=acd37(50)*acd37(15)
      acd37(121)=acd37(53)*acd37(18)
      acd37(122)=acd37(54)*acd37(17)
      acd37(123)=-acd37(57)*acd37(20)
      acd37(124)=-acd37(58)*acd37(19)
      acd37(118)=acd37(124)+acd37(123)+acd37(122)+acd37(121)+acd37(119)+acd37(1&
      &18)
      acd37(110)=acd37(110)*acd37(118)
      acd37(118)=acd37(47)*acd37(9)
      acd37(119)=acd37(48)*acd37(8)
      acd37(121)=acd37(51)*acd37(12)
      acd37(122)=acd37(52)*acd37(11)
      acd37(123)=-acd37(55)*acd37(14)
      acd37(124)=-acd37(56)*acd37(13)
      acd37(118)=acd37(124)+acd37(123)+acd37(122)+acd37(121)+acd37(119)+acd37(1&
      &18)
      acd37(113)=acd37(113)*acd37(118)
      acd37(118)=acd37(96)*acd37(34)
      acd37(119)=acd37(87)*acd37(16)
      acd37(121)=acd37(98)*acd37(20)
      acd37(122)=acd37(99)*acd37(22)
      acd37(123)=-acd37(100)*acd37(94)
      acd37(118)=acd37(123)+acd37(122)+acd37(121)+acd37(119)+acd37(118)
      acd37(118)=acd37(11)*acd37(118)
      acd37(119)=acd37(79)*acd37(36)
      acd37(121)=acd37(82)*acd37(9)
      acd37(122)=acd37(101)*acd37(14)
      acd37(123)=acd37(102)*acd37(6)
      acd37(124)=-acd37(103)*acd37(77)
      acd37(119)=acd37(124)+acd37(123)+acd37(122)+acd37(121)+acd37(119)
      acd37(119)=acd37(17)*acd37(119)
      acd37(121)=acd37(24)*acd37(23)
      acd37(122)=acd37(63)*acd37(16)
      acd37(123)=acd37(64)*acd37(20)
      acd37(124)=acd37(65)*acd37(6)
      acd37(125)=acd37(67)*acd37(66)
      acd37(121)=acd37(125)+acd37(124)+acd37(123)+acd37(122)+acd37(121)
      acd37(121)=acd37(5)*acd37(121)
      acd37(122)=acd37(27)*acd37(23)
      acd37(123)=acd37(83)*acd37(9)
      acd37(124)=acd37(104)*acd37(14)
      acd37(125)=acd37(105)*acd37(22)
      acd37(126)=acd37(106)*acd37(75)
      acd37(122)=acd37(126)+acd37(125)+acd37(124)+acd37(123)+acd37(122)
      acd37(122)=acd37(21)*acd37(122)
      acd37(123)=acd37(10)*acd37(112)
      acd37(116)=acd37(116)+acd37(123)
      acd37(116)=acd37(30)*acd37(116)
      acd37(123)=acd37(10)*acd37(109)
      acd37(115)=acd37(115)*acd37(3)*acd37(1)
      acd37(115)=acd37(120)+acd37(115)+acd37(123)
      acd37(115)=acd37(31)*acd37(115)
      acd37(112)=-acd37(81)*acd37(112)
      acd37(109)=-acd37(84)*acd37(109)
      acd37(120)=acd37(29)*acd37(4)**2
      acd37(107)=4.0_ki*acd37(120)+acd37(109)+acd37(112)+acd37(107)+acd37(117)+&
      &acd37(113)+acd37(110)+acd37(122)+acd37(121)+acd37(119)+acd37(118)+acd37(&
      &115)+acd37(116)+acd37(114)
      brack(ninjaidxt1mu0)=acd37(111)
      brack(ninjaidxt1mu2)=0.0_ki
      brack(ninjaidxt0mu0)=acd37(107)
      brack(ninjaidxt0mu2)=acd37(108)
   end subroutine brack_32
!---#] subroutine brack_32:
!---#[ subroutine numerator_t3:
   subroutine numerator_t3(ncut, a, b, c, param, deg, coeffs) &
   & bind(c, name="p0_gg_hhh_d37_0h0_ninja_t3")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki => ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd37_0h0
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
end module     p0_gg_hhh_d37_0h0l131
