module     p0_gg_hhh_d61_0h0l131
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d61_0h0l1 &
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
      use p0_gg_hhh_abbrevd61_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: ninjaA, ninjaE3, ninjaE4
      complex(ki), intent(in) :: ninjaP
      complex(ki), dimension(1) :: acd61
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
      use p0_gg_hhh_abbrevd61_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: ninjaA, ninjaE3, ninjaE4
      complex(ki), intent(in) :: ninjaP
      complex(ki), dimension(124) :: acd61
      complex(ki), dimension (0:*), intent(inout) :: brack
      acd61(1)=dotproduct(ninjaE3,spvae1e2)
      acd61(2)=dotproduct(ninjaE3,spvae2e1)
      acd61(3)=abb61(84)
      acd61(4)=dotproduct(ninjaA,ninjaE3)
      acd61(5)=dotproduct(ninjaE3,spvae1k1)
      acd61(6)=dotproduct(ninjaE3,spvak1e2)
      acd61(7)=abb61(44)
      acd61(8)=dotproduct(ninjaE3,spval3e1)
      acd61(9)=dotproduct(ninjaE3,spvae2l3)
      acd61(10)=dotproduct(ninjaE3,spvak2e1)
      acd61(11)=dotproduct(ninjaE3,spvae2k2)
      acd61(12)=abb61(26)
      acd61(13)=dotproduct(ninjaE3,spvak1e1)
      acd61(14)=dotproduct(ninjaE3,spvae2k1)
      acd61(15)=dotproduct(ninjaE3,spvak2e2)
      acd61(16)=dotproduct(ninjaE3,spvae1k2)
      acd61(17)=dotproduct(ninjaE3,spval3e2)
      acd61(18)=dotproduct(ninjaE3,spvae1l3)
      acd61(19)=dotproduct(ninjaA,ninjaA)
      acd61(20)=abb61(41)
      acd61(21)=dotproduct(ninjaA,spvae1e2)
      acd61(22)=dotproduct(ninjaA,spvae2e1)
      acd61(23)=abb61(25)
      acd61(24)=dotproduct(ninjaE3,spval4e1)
      acd61(25)=abb61(30)
      acd61(26)=abb61(16)
      acd61(27)=abb61(22)
      acd61(28)=abb61(14)
      acd61(29)=abb61(60)
      acd61(30)=abb61(83)
      acd61(31)=abb61(27)
      acd61(32)=abb61(66)
      acd61(33)=abb61(63)
      acd61(34)=abb61(33)
      acd61(35)=dotproduct(ninjaE3,spvae1l4)
      acd61(36)=abb61(37)
      acd61(37)=abb61(86)
      acd61(38)=abb61(65)
      acd61(39)=abb61(73)
      acd61(40)=abb61(90)
      acd61(41)=dotproduct(ninjaA,spvae1k1)
      acd61(42)=dotproduct(ninjaA,spvak2e2)
      acd61(43)=dotproduct(ninjaA,spvae1k2)
      acd61(44)=dotproduct(ninjaA,spval3e1)
      acd61(45)=dotproduct(ninjaA,spvak2e1)
      acd61(46)=dotproduct(ninjaA,spvae2k2)
      acd61(47)=dotproduct(ninjaA,spvae2l3)
      acd61(48)=dotproduct(ninjaA,spvak1e1)
      acd61(49)=dotproduct(ninjaA,spval3e2)
      acd61(50)=dotproduct(ninjaA,spvae2k1)
      acd61(51)=dotproduct(ninjaA,spvak1e2)
      acd61(52)=dotproduct(ninjaA,spvae1l3)
      acd61(53)=abb61(6)
      acd61(54)=abb61(61)
      acd61(55)=abb61(76)
      acd61(56)=abb61(77)
      acd61(57)=abb61(29)
      acd61(58)=abb61(75)
      acd61(59)=abb61(85)
      acd61(60)=abb61(40)
      acd61(61)=abb61(48)
      acd61(62)=abb61(91)
      acd61(63)=abb61(7)
      acd61(64)=dotproduct(ninjaE3,spvak1k2)
      acd61(65)=abb61(11)
      acd61(66)=abb61(18)
      acd61(67)=abb61(42)
      acd61(68)=abb61(87)
      acd61(69)=abb61(32)
      acd61(70)=abb61(56)
      acd61(71)=dotproduct(ninjaE3,spvak1l4)
      acd61(72)=abb61(35)
      acd61(73)=abb61(68)
      acd61(74)=abb61(70)
      acd61(75)=dotproduct(ninjaE3,spvak2k1)
      acd61(76)=abb61(28)
      acd61(77)=dotproduct(ninjaE3,spval4k1)
      acd61(78)=abb61(34)
      acd61(79)=abb61(39)
      acd61(80)=abb61(50)
      acd61(81)=abb61(17)
      acd61(82)=abb61(43)
      acd61(83)=abb61(72)
      acd61(84)=abb61(74)
      acd61(85)=abb61(71)
      acd61(86)=abb61(67)
      acd61(87)=abb61(80)
      acd61(88)=abb61(92)
      acd61(89)=abb61(23)
      acd61(90)=abb61(49)
      acd61(91)=abb61(36)
      acd61(92)=abb61(55)
      acd61(93)=abb61(53)
      acd61(94)=abb61(46)
      acd61(95)=abb61(88)
      acd61(96)=abb61(59)
      acd61(97)=acd61(3)*acd61(2)
      acd61(98)=acd61(97)*acd61(1)
      acd61(99)=2.0_ki*acd61(4)
      acd61(100)=acd61(97)*acd61(99)
      acd61(101)=acd61(11)*acd61(12)
      acd61(102)=acd61(101)*acd61(10)
      acd61(100)=acd61(102)-acd61(100)
      acd61(102)=-acd61(1)*acd61(100)
      acd61(103)=acd61(18)*acd61(17)
      acd61(104)=acd61(6)*acd61(5)
      acd61(103)=acd61(103)-acd61(104)
      acd61(104)=acd61(7)*acd61(2)
      acd61(105)=-acd61(104)*acd61(103)
      acd61(106)=acd61(9)*acd61(8)
      acd61(107)=acd61(14)*acd61(13)
      acd61(106)=acd61(106)-acd61(107)
      acd61(107)=acd61(7)*acd61(1)
      acd61(108)=-acd61(107)*acd61(106)
      acd61(109)=acd61(15)*acd61(12)
      acd61(110)=acd61(109)*acd61(16)
      acd61(111)=-acd61(2)*acd61(110)
      acd61(102)=acd61(111)+acd61(108)+acd61(105)+acd61(102)
      acd61(105)=acd61(23)*acd61(5)
      acd61(108)=acd61(25)*acd61(24)
      acd61(111)=acd61(26)*acd61(1)
      acd61(112)=acd61(27)*acd61(2)
      acd61(113)=acd61(28)*acd61(15)
      acd61(114)=acd61(29)*acd61(16)
      acd61(115)=acd61(30)*acd61(8)
      acd61(116)=acd61(31)*acd61(10)
      acd61(117)=acd61(32)*acd61(11)
      acd61(118)=acd61(33)*acd61(9)
      acd61(119)=acd61(34)*acd61(13)
      acd61(120)=acd61(36)*acd61(35)
      acd61(121)=acd61(37)*acd61(17)
      acd61(122)=acd61(38)*acd61(14)
      acd61(123)=acd61(39)*acd61(6)
      acd61(124)=acd61(40)*acd61(18)
      acd61(105)=acd61(124)+acd61(123)+acd61(122)+acd61(121)+acd61(120)+acd61(1&
      &19)+acd61(118)+acd61(117)+acd61(116)+acd61(115)+acd61(114)+acd61(113)+ac&
      &d61(112)+acd61(111)+acd61(108)+acd61(105)
      acd61(105)=acd61(99)*acd61(105)
      acd61(108)=-acd61(42)*acd61(12)
      acd61(108)=acd61(74)+acd61(108)
      acd61(108)=acd61(16)*acd61(108)
      acd61(109)=-acd61(43)*acd61(109)
      acd61(111)=acd61(54)*acd61(5)
      acd61(112)=acd61(63)*acd61(1)
      acd61(113)=acd61(73)*acd61(15)
      acd61(114)=acd61(76)*acd61(75)
      acd61(115)=acd61(78)*acd61(77)
      acd61(116)=acd61(79)*acd61(17)
      acd61(117)=acd61(80)*acd61(18)
      acd61(108)=acd61(113)+acd61(112)+acd61(117)+acd61(116)+acd61(115)+acd61(1&
      &14)+acd61(111)+acd61(109)+acd61(108)
      acd61(108)=acd61(2)*acd61(108)
      acd61(109)=ninjaP+acd61(19)
      acd61(97)=acd61(97)*acd61(109)
      acd61(109)=-acd61(46)*acd61(12)
      acd61(109)=acd61(67)+acd61(109)
      acd61(109)=acd61(10)*acd61(109)
      acd61(101)=-acd61(45)*acd61(101)
      acd61(111)=acd61(65)*acd61(64)
      acd61(112)=acd61(66)*acd61(8)
      acd61(113)=acd61(68)*acd61(11)
      acd61(114)=acd61(69)*acd61(9)
      acd61(115)=acd61(70)*acd61(13)
      acd61(116)=acd61(72)*acd61(71)
      acd61(97)=acd61(116)+acd61(115)+acd61(114)+acd61(113)+acd61(112)+acd61(11&
      &1)+acd61(101)+acd61(97)+acd61(109)
      acd61(97)=acd61(1)*acd61(97)
      acd61(101)=acd61(60)*acd61(24)
      acd61(109)=acd61(82)*acd61(15)
      acd61(111)=acd61(88)*acd61(8)
      acd61(112)=acd61(91)*acd61(10)
      acd61(113)=acd61(94)*acd61(13)
      acd61(114)=acd61(95)*acd61(17)
      acd61(115)=acd61(96)*acd61(6)
      acd61(101)=acd61(115)+acd61(114)+acd61(113)+acd61(112)+acd61(111)+acd61(1&
      &09)+acd61(101)
      acd61(101)=acd61(35)*acd61(101)
      acd61(109)=acd61(53)*acd61(5)
      acd61(111)=acd61(57)*acd61(16)
      acd61(112)=acd61(58)*acd61(11)
      acd61(113)=acd61(59)*acd61(9)
      acd61(114)=acd61(61)*acd61(14)
      acd61(115)=acd61(62)*acd61(18)
      acd61(109)=acd61(115)+acd61(114)+acd61(113)+acd61(112)+acd61(111)+acd61(1&
      &09)
      acd61(109)=acd61(24)*acd61(109)
      acd61(111)=-acd61(81)*acd61(15)
      acd61(112)=-acd61(83)*acd61(8)
      acd61(113)=acd61(84)*acd61(13)
      acd61(114)=acd61(85)*acd61(17)
      acd61(115)=acd61(86)*acd61(6)
      acd61(111)=acd61(111)+acd61(115)+acd61(114)+acd61(113)+acd61(112)
      acd61(111)=acd61(16)*acd61(111)
      acd61(112)=acd61(55)*acd61(5)
      acd61(113)=-acd61(89)*acd61(11)
      acd61(114)=acd61(90)*acd61(9)
      acd61(115)=acd61(92)*acd61(14)
      acd61(116)=-acd61(93)*acd61(18)
      acd61(112)=acd61(116)+acd61(115)+acd61(114)+acd61(113)+acd61(112)
      acd61(112)=acd61(10)*acd61(112)
      acd61(113)=acd61(41)*acd61(6)
      acd61(114)=-acd61(49)*acd61(18)
      acd61(115)=acd61(51)*acd61(5)
      acd61(116)=-acd61(52)*acd61(17)
      acd61(113)=acd61(116)+acd61(115)+acd61(114)+acd61(113)
      acd61(104)=acd61(104)*acd61(113)
      acd61(113)=-acd61(44)*acd61(9)
      acd61(114)=-acd61(47)*acd61(8)
      acd61(115)=acd61(48)*acd61(14)
      acd61(116)=acd61(50)*acd61(13)
      acd61(113)=acd61(116)+acd61(115)+acd61(114)+acd61(113)
      acd61(107)=acd61(107)*acd61(113)
      acd61(113)=-acd61(7)*acd61(106)
      acd61(100)=acd61(113)-acd61(100)
      acd61(100)=acd61(21)*acd61(100)
      acd61(113)=-acd61(7)*acd61(103)
      acd61(99)=acd61(99)*acd61(3)*acd61(1)
      acd61(99)=acd61(99)-acd61(110)+acd61(113)
      acd61(99)=acd61(22)*acd61(99)
      acd61(103)=-acd61(56)*acd61(103)
      acd61(106)=-acd61(87)*acd61(106)
      acd61(110)=acd61(20)*acd61(4)**2
      acd61(97)=4.0_ki*acd61(110)+acd61(106)+acd61(103)+acd61(100)+acd61(99)+ac&
      &d61(105)+acd61(97)+acd61(101)+acd61(109)+acd61(112)+acd61(107)+acd61(104&
      &)+acd61(108)+acd61(111)
      brack(ninjaidxt1mu0)=acd61(102)
      brack(ninjaidxt1mu2)=0.0_ki
      brack(ninjaidxt0mu0)=acd61(97)
      brack(ninjaidxt0mu2)=acd61(98)
   end subroutine brack_32
!---#] subroutine brack_32:
!---#[ subroutine numerator_t3:
   subroutine numerator_t3(ncut, a, b, c, param, deg, coeffs) &
   & bind(c, name="p0_gg_hhh_d61_0h0_ninja_t3")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki => ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd61_0h0
      implicit none
      integer(c_int), intent(in) :: ncut, deg
      complex(ki), dimension(0:3), intent(in) :: a, b, c
      complex(ki), intent(in) :: param
      complex(ki), dimension(4) :: vecA, vecB, vecC
      complex(ki), dimension(0:*), intent(out) :: coeffs
      integer :: t1
      complex(ki), dimension(4) :: qshift
      qshift = k4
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
end module     p0_gg_hhh_d61_0h0l131
