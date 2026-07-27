module     p0_gg_hhh_d39_0h0l131
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d39_0h0l1 &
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
      use p0_gg_hhh_abbrevd39_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: ninjaA, ninjaE3, ninjaE4
      complex(ki), intent(in) :: ninjaP
      complex(ki), dimension(1) :: acd39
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
      use p0_gg_hhh_abbrevd39_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: ninjaA, ninjaE3, ninjaE4
      complex(ki), intent(in) :: ninjaP
      complex(ki), dimension(124) :: acd39
      complex(ki), dimension (0:*), intent(inout) :: brack
      acd39(1)=dotproduct(ninjaE3,spvae1e2)
      acd39(2)=dotproduct(ninjaE3,spvae2e1)
      acd39(3)=abb39(81)
      acd39(4)=dotproduct(ninjaA,ninjaE3)
      acd39(5)=dotproduct(ninjaE3,spvak2e1)
      acd39(6)=dotproduct(ninjaE3,spvae2k2)
      acd39(7)=abb39(14)
      acd39(8)=dotproduct(ninjaE3,spval3e1)
      acd39(9)=dotproduct(ninjaE3,spvae2l3)
      acd39(10)=abb39(96)
      acd39(11)=dotproduct(ninjaE3,spvae2l4)
      acd39(12)=dotproduct(ninjaE3,spval4e1)
      acd39(13)=abb39(88)
      acd39(14)=dotproduct(ninjaE3,spvae1k2)
      acd39(15)=dotproduct(ninjaE3,spvak2e2)
      acd39(16)=dotproduct(ninjaE3,spvae1l3)
      acd39(17)=dotproduct(ninjaE3,spval3e2)
      acd39(18)=dotproduct(ninjaE3,spval4e2)
      acd39(19)=dotproduct(ninjaE3,spvae1l4)
      acd39(20)=dotproduct(k2,ninjaE3)
      acd39(21)=abb39(32)
      acd39(22)=abb39(72)
      acd39(23)=abb39(18)
      acd39(24)=abb39(23)
      acd39(25)=dotproduct(ninjaA,ninjaA)
      acd39(26)=abb39(21)
      acd39(27)=dotproduct(ninjaA,spvae1e2)
      acd39(28)=dotproduct(ninjaA,spvae2e1)
      acd39(29)=abb39(7)
      acd39(30)=abb39(50)
      acd39(31)=abb39(17)
      acd39(32)=abb39(40)
      acd39(33)=abb39(28)
      acd39(34)=abb39(26)
      acd39(35)=abb39(36)
      acd39(36)=abb39(59)
      acd39(37)=abb39(66)
      acd39(38)=abb39(87)
      acd39(39)=dotproduct(ninjaE3,spvak1e1)
      acd39(40)=abb39(38)
      acd39(41)=abb39(63)
      acd39(42)=dotproduct(ninjaE3,spvae1k1)
      acd39(43)=abb39(44)
      acd39(44)=abb39(82)
      acd39(45)=dotproduct(ninjaA,spvak2e1)
      acd39(46)=dotproduct(ninjaA,spval3e1)
      acd39(47)=dotproduct(ninjaA,spvae2k2)
      acd39(48)=dotproduct(ninjaA,spvae1k2)
      acd39(49)=dotproduct(ninjaA,spvak2e2)
      acd39(50)=dotproduct(ninjaA,spvae1l3)
      acd39(51)=dotproduct(ninjaA,spval3e2)
      acd39(52)=dotproduct(ninjaA,spval4e2)
      acd39(53)=dotproduct(ninjaA,spvae2l3)
      acd39(54)=dotproduct(ninjaA,spvae1l4)
      acd39(55)=dotproduct(ninjaA,spvae2l4)
      acd39(56)=dotproduct(ninjaA,spval4e1)
      acd39(57)=abb39(27)
      acd39(58)=dotproduct(ninjaE3,spvak1k2)
      acd39(59)=abb39(11)
      acd39(60)=abb39(12)
      acd39(61)=abb39(57)
      acd39(62)=abb39(30)
      acd39(63)=abb39(10)
      acd39(64)=abb39(61)
      acd39(65)=abb39(31)
      acd39(66)=dotproduct(ninjaE3,spvak1l3)
      acd39(67)=abb39(41)
      acd39(68)=dotproduct(ninjaE3,spvak2l3)
      acd39(69)=abb39(54)
      acd39(70)=abb39(51)
      acd39(71)=abb39(71)
      acd39(72)=dotproduct(ninjaE3,spvak2k1)
      acd39(73)=abb39(39)
      acd39(74)=abb39(92)
      acd39(75)=dotproduct(ninjaE3,spval3k1)
      acd39(76)=abb39(86)
      acd39(77)=dotproduct(ninjaE3,spval3k2)
      acd39(78)=abb39(53)
      acd39(79)=abb39(79)
      acd39(80)=abb39(89)
      acd39(81)=abb39(49)
      acd39(82)=abb39(64)
      acd39(83)=abb39(62)
      acd39(84)=abb39(34)
      acd39(85)=abb39(24)
      acd39(86)=abb39(58)
      acd39(87)=abb39(56)
      acd39(88)=abb39(47)
      acd39(89)=abb39(55)
      acd39(90)=abb39(95)
      acd39(91)=abb39(70)
      acd39(92)=abb39(73)
      acd39(93)=abb39(43)
      acd39(94)=abb39(65)
      acd39(95)=abb39(16)
      acd39(96)=abb39(60)
      acd39(97)=abb39(67)
      acd39(98)=abb39(78)
      acd39(99)=abb39(90)
      acd39(100)=acd39(3)*acd39(2)
      acd39(101)=acd39(1)*acd39(100)
      acd39(102)=2.0_ki*acd39(4)
      acd39(103)=acd39(100)*acd39(102)
      acd39(104)=acd39(9)*acd39(10)
      acd39(105)=acd39(104)*acd39(8)
      acd39(106)=acd39(6)*acd39(7)
      acd39(107)=acd39(106)*acd39(5)
      acd39(108)=acd39(12)*acd39(13)
      acd39(109)=acd39(108)*acd39(11)
      acd39(103)=acd39(103)+acd39(105)+acd39(107)+acd39(109)
      acd39(105)=acd39(1)*acd39(103)
      acd39(107)=acd39(17)*acd39(10)
      acd39(109)=acd39(107)*acd39(16)
      acd39(110)=acd39(15)*acd39(7)
      acd39(111)=acd39(110)*acd39(14)
      acd39(112)=acd39(19)*acd39(18)
      acd39(113)=acd39(112)*acd39(13)
      acd39(109)=acd39(113)+acd39(109)+acd39(111)
      acd39(111)=acd39(2)*acd39(109)
      acd39(105)=acd39(105)+acd39(111)
      acd39(111)=acd39(49)*acd39(7)
      acd39(111)=acd39(84)+acd39(111)
      acd39(111)=acd39(14)*acd39(111)
      acd39(113)=acd39(51)*acd39(10)
      acd39(113)=acd39(89)+acd39(113)
      acd39(113)=acd39(16)*acd39(113)
      acd39(114)=acd39(54)*acd39(13)
      acd39(114)=acd39(91)+acd39(114)
      acd39(114)=acd39(18)*acd39(114)
      acd39(115)=acd39(24)*acd39(20)
      acd39(116)=acd39(35)*acd39(102)
      acd39(110)=acd39(48)*acd39(110)
      acd39(107)=acd39(50)*acd39(107)
      acd39(117)=acd39(52)*acd39(19)*acd39(13)
      acd39(118)=acd39(71)*acd39(1)
      acd39(119)=acd39(81)*acd39(58)
      acd39(120)=acd39(88)*acd39(15)
      acd39(121)=acd39(90)*acd39(17)
      acd39(122)=-acd39(92)*acd39(66)
      acd39(123)=acd39(93)*acd39(19)
      acd39(124)=acd39(94)*acd39(68)
      acd39(107)=acd39(123)+acd39(118)+acd39(124)+acd39(122)+acd39(121)+acd39(1&
      &20)+acd39(119)+acd39(117)+acd39(107)+acd39(110)+acd39(116)+acd39(115)+ac&
      &d39(114)+acd39(113)+acd39(111)
      acd39(107)=acd39(2)*acd39(107)
      acd39(110)=ninjaP+acd39(25)
      acd39(100)=acd39(100)*acd39(110)
      acd39(110)=acd39(47)*acd39(7)
      acd39(110)=acd39(57)+acd39(110)
      acd39(110)=acd39(5)*acd39(110)
      acd39(111)=acd39(53)*acd39(10)
      acd39(111)=acd39(63)+acd39(111)
      acd39(111)=acd39(8)*acd39(111)
      acd39(113)=acd39(56)*acd39(13)
      acd39(113)=-acd39(79)+acd39(113)
      acd39(113)=acd39(11)*acd39(113)
      acd39(114)=acd39(22)*acd39(20)
      acd39(115)=acd39(31)*acd39(102)
      acd39(106)=acd39(45)*acd39(106)
      acd39(104)=acd39(46)*acd39(104)
      acd39(108)=acd39(55)*acd39(108)
      acd39(116)=acd39(70)*acd39(6)
      acd39(117)=acd39(73)*acd39(72)
      acd39(118)=acd39(74)*acd39(9)
      acd39(119)=-acd39(76)*acd39(75)
      acd39(120)=acd39(78)*acd39(77)
      acd39(100)=acd39(120)+acd39(119)+acd39(118)+acd39(117)+acd39(116)+acd39(1&
      &08)+acd39(104)+acd39(106)+acd39(115)+acd39(114)+acd39(100)+acd39(113)+ac&
      &d39(111)+acd39(110)
      acd39(100)=acd39(1)*acd39(100)
      acd39(104)=acd39(29)*acd39(5)
      acd39(106)=acd39(30)*acd39(8)
      acd39(108)=acd39(32)*acd39(6)
      acd39(110)=acd39(33)*acd39(14)
      acd39(111)=acd39(34)*acd39(15)
      acd39(113)=acd39(36)*acd39(16)
      acd39(114)=acd39(37)*acd39(17)
      acd39(115)=acd39(38)*acd39(18)
      acd39(116)=acd39(39)*acd39(40)
      acd39(117)=acd39(41)*acd39(9)
      acd39(118)=acd39(42)*acd39(43)
      acd39(119)=acd39(44)*acd39(11)
      acd39(104)=acd39(119)+acd39(118)+acd39(117)+acd39(116)+acd39(115)+acd39(1&
      &14)+acd39(113)+acd39(111)+acd39(110)+acd39(108)+acd39(106)+acd39(104)
      acd39(104)=acd39(102)*acd39(104)
      acd39(106)=acd39(21)*acd39(20)
      acd39(108)=acd39(59)*acd39(58)
      acd39(110)=acd39(60)*acd39(6)
      acd39(111)=acd39(61)*acd39(17)
      acd39(113)=acd39(62)*acd39(18)
      acd39(106)=acd39(113)+acd39(111)+acd39(110)+acd39(108)+acd39(106)
      acd39(106)=acd39(5)*acd39(106)
      acd39(108)=acd39(66)*acd39(40)
      acd39(110)=acd39(64)*acd39(15)
      acd39(111)=acd39(65)*acd39(18)
      acd39(113)=acd39(67)*acd39(9)
      acd39(114)=-acd39(69)*acd39(68)
      acd39(108)=acd39(114)+acd39(113)+acd39(111)+acd39(110)+acd39(108)
      acd39(108)=acd39(8)*acd39(108)
      acd39(110)=acd39(23)*acd39(20)
      acd39(111)=acd39(83)*acd39(15)
      acd39(113)=acd39(85)*acd39(72)
      acd39(114)=acd39(86)*acd39(9)
      acd39(115)=acd39(87)*acd39(11)
      acd39(110)=acd39(115)+acd39(114)+acd39(113)+acd39(111)+acd39(110)
      acd39(110)=acd39(14)*acd39(110)
      acd39(111)=acd39(75)*acd39(43)
      acd39(113)=acd39(82)*acd39(6)
      acd39(114)=acd39(95)*acd39(17)
      acd39(115)=-acd39(96)*acd39(77)
      acd39(116)=acd39(97)*acd39(11)
      acd39(111)=acd39(116)+acd39(115)+acd39(114)+acd39(113)+acd39(111)
      acd39(111)=acd39(16)*acd39(111)
      acd39(103)=acd39(27)*acd39(103)
      acd39(102)=acd39(102)*acd39(3)*acd39(1)
      acd39(102)=acd39(102)+acd39(109)
      acd39(102)=acd39(28)*acd39(102)
      acd39(109)=acd39(80)*acd39(1)
      acd39(113)=acd39(99)*acd39(11)
      acd39(109)=acd39(113)+acd39(109)
      acd39(109)=acd39(12)*acd39(109)
      acd39(113)=acd39(26)*acd39(4)**2
      acd39(112)=acd39(98)*acd39(112)
      acd39(100)=acd39(112)+4.0_ki*acd39(113)+acd39(103)+acd39(102)+acd39(100)+&
      &acd39(104)+acd39(111)+acd39(110)+acd39(108)+acd39(106)+acd39(107)+acd39(&
      &109)
      brack(ninjaidxt1mu0)=acd39(105)
      brack(ninjaidxt1mu2)=0.0_ki
      brack(ninjaidxt0mu0)=acd39(100)
      brack(ninjaidxt0mu2)=acd39(101)
   end subroutine brack_32
!---#] subroutine brack_32:
!---#[ subroutine numerator_t3:
   subroutine numerator_t3(ncut, a, b, c, param, deg, coeffs) &
   & bind(c, name="p0_gg_hhh_d39_0h0_ninja_t3")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki => ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd39_0h0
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
end module     p0_gg_hhh_d39_0h0l131
