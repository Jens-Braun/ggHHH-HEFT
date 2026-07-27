module     p0_gg_hhh_d45_0h0l131
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d45_0h0l1 &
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
      use p0_gg_hhh_abbrevd45_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: ninjaA, ninjaE3, ninjaE4
      complex(ki), intent(in) :: ninjaP
      complex(ki), dimension(1) :: acd45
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
      use p0_gg_hhh_abbrevd45_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: ninjaA, ninjaE3, ninjaE4
      complex(ki), intent(in) :: ninjaP
      complex(ki), dimension(124) :: acd45
      complex(ki), dimension (0:*), intent(inout) :: brack
      acd45(1)=dotproduct(ninjaE3,spvae1e2)
      acd45(2)=dotproduct(ninjaE3,spvae2e1)
      acd45(3)=abb45(81)
      acd45(4)=dotproduct(ninjaA,ninjaE3)
      acd45(5)=dotproduct(ninjaE3,spvak2e1)
      acd45(6)=dotproduct(ninjaE3,spvae2k2)
      acd45(7)=abb45(14)
      acd45(8)=dotproduct(ninjaE3,spval4e1)
      acd45(9)=dotproduct(ninjaE3,spvae2l4)
      acd45(10)=abb45(93)
      acd45(11)=dotproduct(ninjaE3,spval3e1)
      acd45(12)=dotproduct(ninjaE3,spvae2l3)
      acd45(13)=abb45(43)
      acd45(14)=dotproduct(ninjaE3,spvae1k2)
      acd45(15)=dotproduct(ninjaE3,spvak2e2)
      acd45(16)=dotproduct(ninjaE3,spvae1l3)
      acd45(17)=dotproduct(ninjaE3,spval3e2)
      acd45(18)=dotproduct(ninjaE3,spvae1l4)
      acd45(19)=dotproduct(ninjaE3,spval4e2)
      acd45(20)=dotproduct(k2,ninjaE3)
      acd45(21)=abb45(32)
      acd45(22)=abb45(72)
      acd45(23)=abb45(18)
      acd45(24)=abb45(23)
      acd45(25)=dotproduct(ninjaA,ninjaA)
      acd45(26)=abb45(21)
      acd45(27)=dotproduct(ninjaA,spvae1e2)
      acd45(28)=dotproduct(ninjaA,spvae2e1)
      acd45(29)=abb45(7)
      acd45(30)=abb45(88)
      acd45(31)=abb45(17)
      acd45(32)=abb45(40)
      acd45(33)=abb45(28)
      acd45(34)=abb45(26)
      acd45(35)=abb45(36)
      acd45(36)=abb45(91)
      acd45(37)=abb45(63)
      acd45(38)=dotproduct(ninjaE3,spvak1e1)
      acd45(39)=abb45(38)
      acd45(40)=abb45(64)
      acd45(41)=dotproduct(ninjaE3,spvae1k1)
      acd45(42)=abb45(44)
      acd45(43)=abb45(92)
      acd45(44)=abb45(66)
      acd45(45)=dotproduct(ninjaA,spvak2e1)
      acd45(46)=dotproduct(ninjaA,spval4e1)
      acd45(47)=dotproduct(ninjaA,spvae2k2)
      acd45(48)=dotproduct(ninjaA,spvae1k2)
      acd45(49)=dotproduct(ninjaA,spvak2e2)
      acd45(50)=dotproduct(ninjaA,spvae1l3)
      acd45(51)=dotproduct(ninjaA,spval3e2)
      acd45(52)=dotproduct(ninjaA,spvae2l4)
      acd45(53)=dotproduct(ninjaA,spval3e1)
      acd45(54)=dotproduct(ninjaA,spvae2l3)
      acd45(55)=dotproduct(ninjaA,spvae1l4)
      acd45(56)=dotproduct(ninjaA,spval4e2)
      acd45(57)=abb45(27)
      acd45(58)=dotproduct(ninjaE3,spvak1k2)
      acd45(59)=abb45(11)
      acd45(60)=abb45(12)
      acd45(61)=abb45(30)
      acd45(62)=abb45(61)
      acd45(63)=abb45(10)
      acd45(64)=abb45(62)
      acd45(65)=abb45(78)
      acd45(66)=abb45(31)
      acd45(67)=dotproduct(ninjaE3,spvak1l4)
      acd45(68)=dotproduct(ninjaE3,spvak2l4)
      acd45(69)=abb45(54)
      acd45(70)=abb45(58)
      acd45(71)=abb45(71)
      acd45(72)=dotproduct(ninjaE3,spvak2k1)
      acd45(73)=abb45(39)
      acd45(74)=abb45(85)
      acd45(75)=abb45(41)
      acd45(76)=abb45(79)
      acd45(77)=dotproduct(ninjaE3,spval4k1)
      acd45(78)=abb45(86)
      acd45(79)=dotproduct(ninjaE3,spval4k2)
      acd45(80)=abb45(53)
      acd45(81)=abb45(49)
      acd45(82)=abb45(83)
      acd45(83)=abb45(65)
      acd45(84)=abb45(34)
      acd45(85)=abb45(24)
      acd45(86)=abb45(84)
      acd45(87)=abb45(56)
      acd45(88)=abb45(57)
      acd45(89)=abb45(33)
      acd45(90)=abb45(70)
      acd45(91)=abb45(73)
      acd45(92)=abb45(55)
      acd45(93)=abb45(68)
      acd45(94)=abb45(90)
      acd45(95)=abb45(16)
      acd45(96)=abb45(47)
      acd45(97)=abb45(80)
      acd45(98)=abb45(60)
      acd45(99)=abb45(67)
      acd45(100)=acd45(3)*acd45(2)
      acd45(101)=acd45(1)*acd45(100)
      acd45(102)=2.0_ki*acd45(4)
      acd45(103)=acd45(100)*acd45(102)
      acd45(104)=acd45(9)*acd45(10)
      acd45(105)=acd45(104)*acd45(8)
      acd45(106)=acd45(6)*acd45(7)
      acd45(107)=acd45(106)*acd45(5)
      acd45(108)=acd45(11)*acd45(13)
      acd45(109)=acd45(108)*acd45(12)
      acd45(103)=acd45(103)+acd45(105)+acd45(107)+acd45(109)
      acd45(105)=acd45(1)*acd45(103)
      acd45(107)=acd45(19)*acd45(10)
      acd45(109)=acd45(107)*acd45(18)
      acd45(110)=acd45(15)*acd45(7)
      acd45(111)=acd45(110)*acd45(14)
      acd45(112)=acd45(16)*acd45(17)
      acd45(113)=acd45(112)*acd45(13)
      acd45(109)=acd45(113)+acd45(109)+acd45(111)
      acd45(111)=acd45(2)*acd45(109)
      acd45(105)=acd45(105)+acd45(111)
      acd45(111)=acd45(49)*acd45(7)
      acd45(111)=acd45(84)+acd45(111)
      acd45(111)=acd45(14)*acd45(111)
      acd45(113)=acd45(56)*acd45(10)
      acd45(113)=acd45(92)+acd45(113)
      acd45(113)=acd45(18)*acd45(113)
      acd45(114)=acd45(50)*acd45(13)
      acd45(114)=acd45(90)+acd45(114)
      acd45(114)=acd45(17)*acd45(114)
      acd45(115)=acd45(24)*acd45(20)
      acd45(116)=acd45(35)*acd45(102)
      acd45(110)=acd45(48)*acd45(110)
      acd45(117)=acd45(51)*acd45(16)*acd45(13)
      acd45(107)=acd45(55)*acd45(107)
      acd45(118)=acd45(71)*acd45(1)
      acd45(119)=acd45(81)*acd45(58)
      acd45(120)=acd45(88)*acd45(15)
      acd45(121)=acd45(89)*acd45(16)
      acd45(122)=-acd45(91)*acd45(67)
      acd45(123)=acd45(93)*acd45(68)
      acd45(124)=acd45(94)*acd45(19)
      acd45(107)=acd45(121)+acd45(118)+acd45(124)+acd45(123)+acd45(122)+acd45(1&
      &20)+acd45(119)+acd45(107)+acd45(117)+acd45(110)+acd45(116)+acd45(115)+ac&
      &d45(114)+acd45(113)+acd45(111)
      acd45(107)=acd45(2)*acd45(107)
      acd45(110)=ninjaP+acd45(25)
      acd45(100)=acd45(100)*acd45(110)
      acd45(110)=acd45(47)*acd45(7)
      acd45(110)=acd45(57)+acd45(110)
      acd45(110)=acd45(5)*acd45(110)
      acd45(111)=acd45(52)*acd45(10)
      acd45(111)=acd45(63)+acd45(111)
      acd45(111)=acd45(8)*acd45(111)
      acd45(113)=acd45(53)*acd45(13)
      acd45(113)=acd45(76)+acd45(113)
      acd45(113)=acd45(12)*acd45(113)
      acd45(114)=acd45(22)*acd45(20)
      acd45(115)=acd45(31)*acd45(102)
      acd45(106)=acd45(45)*acd45(106)
      acd45(104)=acd45(46)*acd45(104)
      acd45(108)=acd45(54)*acd45(108)
      acd45(116)=acd45(70)*acd45(6)
      acd45(117)=acd45(73)*acd45(72)
      acd45(118)=acd45(74)*acd45(9)
      acd45(119)=-acd45(78)*acd45(77)
      acd45(120)=acd45(80)*acd45(79)
      acd45(100)=acd45(120)+acd45(119)+acd45(118)+acd45(117)+acd45(116)+acd45(1&
      &08)+acd45(104)+acd45(106)+acd45(115)+acd45(114)+acd45(100)+acd45(113)+ac&
      &d45(111)+acd45(110)
      acd45(100)=acd45(1)*acd45(100)
      acd45(104)=acd45(29)*acd45(5)
      acd45(106)=acd45(30)*acd45(8)
      acd45(108)=acd45(32)*acd45(6)
      acd45(110)=acd45(33)*acd45(14)
      acd45(111)=acd45(34)*acd45(15)
      acd45(113)=acd45(36)*acd45(17)
      acd45(114)=acd45(37)*acd45(9)
      acd45(115)=acd45(38)*acd45(39)
      acd45(116)=acd45(40)*acd45(12)
      acd45(117)=acd45(41)*acd45(42)
      acd45(118)=acd45(43)*acd45(18)
      acd45(119)=acd45(44)*acd45(19)
      acd45(104)=acd45(119)+acd45(118)+acd45(117)+acd45(116)+acd45(115)+acd45(1&
      &14)+acd45(113)+acd45(111)+acd45(110)+acd45(108)+acd45(106)+acd45(104)
      acd45(104)=acd45(102)*acd45(104)
      acd45(106)=acd45(21)*acd45(20)
      acd45(108)=acd45(59)*acd45(58)
      acd45(110)=acd45(60)*acd45(6)
      acd45(111)=acd45(61)*acd45(17)
      acd45(113)=acd45(62)*acd45(19)
      acd45(106)=acd45(113)+acd45(111)+acd45(110)+acd45(108)+acd45(106)
      acd45(106)=acd45(5)*acd45(106)
      acd45(108)=acd45(67)*acd45(39)
      acd45(110)=acd45(64)*acd45(15)
      acd45(111)=acd45(65)*acd45(17)
      acd45(113)=acd45(66)*acd45(9)
      acd45(114)=-acd45(69)*acd45(68)
      acd45(108)=acd45(114)+acd45(113)+acd45(111)+acd45(110)+acd45(108)
      acd45(108)=acd45(8)*acd45(108)
      acd45(110)=acd45(23)*acd45(20)
      acd45(111)=acd45(83)*acd45(15)
      acd45(113)=acd45(85)*acd45(72)
      acd45(114)=acd45(86)*acd45(9)
      acd45(115)=acd45(87)*acd45(12)
      acd45(110)=acd45(115)+acd45(114)+acd45(113)+acd45(111)+acd45(110)
      acd45(110)=acd45(14)*acd45(110)
      acd45(111)=acd45(77)*acd45(42)
      acd45(113)=acd45(82)*acd45(6)
      acd45(114)=acd45(97)*acd45(12)
      acd45(115)=-acd45(98)*acd45(79)
      acd45(116)=acd45(99)*acd45(19)
      acd45(111)=acd45(116)+acd45(115)+acd45(114)+acd45(113)+acd45(111)
      acd45(111)=acd45(18)*acd45(111)
      acd45(103)=acd45(27)*acd45(103)
      acd45(102)=acd45(102)*acd45(3)*acd45(1)
      acd45(102)=acd45(102)+acd45(109)
      acd45(102)=acd45(28)*acd45(102)
      acd45(109)=acd45(75)*acd45(1)
      acd45(113)=acd45(96)*acd45(12)
      acd45(109)=acd45(113)+acd45(109)
      acd45(109)=acd45(11)*acd45(109)
      acd45(113)=acd45(26)*acd45(4)**2
      acd45(112)=acd45(95)*acd45(112)
      acd45(100)=acd45(112)+4.0_ki*acd45(113)+acd45(103)+acd45(102)+acd45(100)+&
      &acd45(104)+acd45(111)+acd45(110)+acd45(108)+acd45(106)+acd45(107)+acd45(&
      &109)
      brack(ninjaidxt1mu0)=acd45(105)
      brack(ninjaidxt1mu2)=0.0_ki
      brack(ninjaidxt0mu0)=acd45(100)
      brack(ninjaidxt0mu2)=acd45(101)
   end subroutine brack_32
!---#] subroutine brack_32:
!---#[ subroutine numerator_t3:
   subroutine numerator_t3(ncut, a, b, c, param, deg, coeffs) &
   & bind(c, name="p0_gg_hhh_d45_0h0_ninja_t3")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki => ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd45_0h0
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
end module     p0_gg_hhh_d45_0h0l131
