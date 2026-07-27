module     p0_gg_hhh_d5_0h0l131
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d5_0h0l13 &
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
      use p0_gg_hhh_abbrevd5_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: ninjaA, ninjaE3, ninjaE4
      complex(ki), intent(in) :: ninjaP
      complex(ki), dimension(17) :: acd5
      complex(ki), dimension (0:*), intent(inout) :: brack
      acd5(1)=dotproduct(ninjaA,ninjaE3)
      acd5(2)=dotproduct(ninjaE3,spvae1e2)
      acd5(3)=dotproduct(ninjaE3,spvae2e1)
      acd5(4)=abb5(24)
      acd5(5)=dotproduct(ninjaE3,spval3e1)
      acd5(6)=dotproduct(ninjaE3,spvae2l3)
      acd5(7)=abb5(6)
      acd5(8)=dotproduct(ninjaE3,spvak2e1)
      acd5(9)=dotproduct(ninjaE3,spvae2k2)
      acd5(10)=abb5(19)
      acd5(11)=dotproduct(ninjaE3,spvae1l3)
      acd5(12)=dotproduct(ninjaE3,spval3e2)
      acd5(13)=dotproduct(ninjaE3,spvae1k2)
      acd5(14)=dotproduct(ninjaE3,spvak2e2)
      acd5(15)=acd5(4)*acd5(1)*acd5(2)
      acd5(16)=-acd5(12)*acd5(11)*acd5(7)
      acd5(17)=-acd5(14)*acd5(13)*acd5(10)
      acd5(15)=acd5(17)+acd5(16)+2.0_ki*acd5(15)
      acd5(15)=acd5(3)*acd5(15)
      acd5(16)=-acd5(6)*acd5(5)*acd5(7)
      acd5(17)=-acd5(9)*acd5(8)*acd5(10)
      acd5(16)=acd5(17)+acd5(16)
      acd5(16)=acd5(2)*acd5(16)
      acd5(15)=acd5(15)+acd5(16)
      brack(ninjaidxt3mu0)=0.0_ki
      brack(ninjaidxt2mu0)=acd5(15)
   end subroutine brack_31
!---#] subroutine brack_31:
!---#[ subroutine brack_32:
   subroutine brack_32(ninjaA, ninjaE3, ninjaE4, ninjaP, brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd5_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: ninjaA, ninjaE3, ninjaE4
      complex(ki), intent(in) :: ninjaP
      complex(ki), dimension(89) :: acd5
      complex(ki), dimension (0:*), intent(inout) :: brack
      acd5(1)=dotproduct(ninjaA,ninjaE3)
      acd5(2)=dotproduct(ninjaE3,spvae1e2)
      acd5(3)=dotproduct(ninjaE4,spvae2e1)
      acd5(4)=abb5(24)
      acd5(5)=dotproduct(ninjaE3,spvae2e1)
      acd5(6)=dotproduct(ninjaE4,spvae1e2)
      acd5(7)=dotproduct(ninjaA,ninjaE4)
      acd5(8)=dotproduct(ninjaA,spvae1e2)
      acd5(9)=dotproduct(ninjaA,spvae2e1)
      acd5(10)=dotproduct(ninjaE3,spval3e1)
      acd5(11)=dotproduct(ninjaE3,spvae2l3)
      acd5(12)=abb5(6)
      acd5(13)=dotproduct(ninjaE4,spvae2l3)
      acd5(14)=dotproduct(ninjaE4,spval3e1)
      acd5(15)=dotproduct(ninjaE3,spvak2e1)
      acd5(16)=dotproduct(ninjaE4,spvae2k2)
      acd5(17)=abb5(19)
      acd5(18)=dotproduct(ninjaE3,spvae2k2)
      acd5(19)=dotproduct(ninjaE4,spvak2e1)
      acd5(20)=abb5(22)
      acd5(21)=dotproduct(ninjaE3,spvae1l3)
      acd5(22)=dotproduct(ninjaE3,spval3e2)
      acd5(23)=dotproduct(ninjaE4,spval3e2)
      acd5(24)=dotproduct(ninjaE4,spvae1l3)
      acd5(25)=dotproduct(ninjaE3,spvae1k2)
      acd5(26)=dotproduct(ninjaE4,spvak2e2)
      acd5(27)=dotproduct(ninjaE3,spvak2e2)
      acd5(28)=dotproduct(ninjaE4,spvae1k2)
      acd5(29)=abb5(15)
      acd5(30)=dotproduct(ninjaA,ninjaA)
      acd5(31)=dotproduct(ninjaA,spval3e1)
      acd5(32)=dotproduct(ninjaA,spvae2l3)
      acd5(33)=dotproduct(ninjaA,spvae1l3)
      acd5(34)=dotproduct(ninjaA,spval3e2)
      acd5(35)=dotproduct(ninjaA,spvae1k2)
      acd5(36)=dotproduct(ninjaA,spvak2e2)
      acd5(37)=dotproduct(ninjaA,spvak2e1)
      acd5(38)=dotproduct(ninjaA,spvae2k2)
      acd5(39)=abb5(33)
      acd5(40)=abb5(9)
      acd5(41)=abb5(23)
      acd5(42)=abb5(34)
      acd5(43)=abb5(32)
      acd5(44)=abb5(25)
      acd5(45)=abb5(28)
      acd5(46)=abb5(14)
      acd5(47)=abb5(17)
      acd5(48)=abb5(12)
      acd5(49)=dotproduct(ninjaE3,spvae1k1)
      acd5(50)=abb5(5)
      acd5(51)=abb5(10)
      acd5(52)=abb5(11)
      acd5(53)=abb5(16)
      acd5(54)=abb5(26)
      acd5(55)=abb5(27)
      acd5(56)=abb5(13)
      acd5(57)=abb5(31)
      acd5(58)=abb5(29)
      acd5(59)=abb5(30)
      acd5(60)=abb5(20)
      acd5(61)=dotproduct(ninjaE3,spvak1e1)
      acd5(62)=abb5(18)
      acd5(63)=2.0_ki*acd5(1)
      acd5(64)=acd5(63)*acd5(3)
      acd5(64)=acd5(64)+acd5(9)
      acd5(64)=acd5(64)*acd5(4)
      acd5(65)=2.0_ki*acd5(4)
      acd5(65)=acd5(7)*acd5(65)*acd5(5)
      acd5(64)=acd5(65)+acd5(64)+acd5(20)
      acd5(65)=acd5(18)*acd5(19)
      acd5(66)=acd5(15)*acd5(16)
      acd5(65)=acd5(65)+acd5(66)
      acd5(66)=-acd5(17)*acd5(65)
      acd5(67)=acd5(11)*acd5(14)
      acd5(68)=acd5(10)*acd5(13)
      acd5(67)=acd5(67)+acd5(68)
      acd5(68)=-acd5(12)*acd5(67)
      acd5(66)=acd5(68)+acd5(66)+acd5(64)
      acd5(66)=acd5(2)*acd5(66)
      acd5(68)=acd5(27)*acd5(28)
      acd5(69)=acd5(25)*acd5(26)
      acd5(68)=acd5(68)+acd5(69)
      acd5(69)=-acd5(17)*acd5(68)
      acd5(70)=acd5(22)*acd5(24)
      acd5(71)=acd5(21)*acd5(23)
      acd5(70)=acd5(70)+acd5(71)
      acd5(71)=-acd5(12)*acd5(70)
      acd5(72)=acd5(63)*acd5(6)
      acd5(72)=acd5(72)+acd5(8)
      acd5(72)=acd5(72)*acd5(4)
      acd5(72)=acd5(72)+acd5(29)
      acd5(69)=acd5(71)+acd5(69)+acd5(72)
      acd5(69)=acd5(5)*acd5(69)
      acd5(71)=acd5(15)*acd5(18)
      acd5(73)=acd5(71)*acd5(6)
      acd5(74)=acd5(25)*acd5(27)
      acd5(75)=acd5(74)*acd5(3)
      acd5(73)=acd5(73)+acd5(75)
      acd5(75)=-acd5(17)*acd5(73)
      acd5(76)=acd5(10)*acd5(11)
      acd5(77)=acd5(76)*acd5(6)
      acd5(78)=acd5(21)*acd5(22)
      acd5(79)=acd5(78)*acd5(3)
      acd5(77)=acd5(77)+acd5(79)
      acd5(79)=-acd5(12)*acd5(77)
      acd5(66)=acd5(66)+acd5(69)+acd5(75)+acd5(79)
      acd5(69)=acd5(15)*acd5(42)
      acd5(75)=acd5(10)*acd5(40)
      acd5(79)=acd5(63)*acd5(20)
      acd5(69)=acd5(79)+acd5(69)+acd5(75)
      acd5(75)=acd5(4)*acd5(9)
      acd5(79)=acd5(63)*acd5(75)
      acd5(80)=acd5(18)*acd5(37)
      acd5(81)=acd5(15)*acd5(38)
      acd5(80)=acd5(80)+acd5(81)
      acd5(81)=-acd5(17)*acd5(80)
      acd5(82)=acd5(11)*acd5(31)
      acd5(83)=acd5(10)*acd5(32)
      acd5(82)=acd5(82)+acd5(83)
      acd5(83)=-acd5(12)*acd5(82)
      acd5(84)=ninjaP+acd5(30)
      acd5(84)=acd5(4)*acd5(84)
      acd5(84)=acd5(41)+acd5(84)
      acd5(84)=acd5(5)*acd5(84)
      acd5(79)=acd5(84)+acd5(83)+acd5(81)+acd5(79)+acd5(69)
      acd5(79)=acd5(2)*acd5(79)
      acd5(81)=acd5(4)*acd5(8)
      acd5(81)=acd5(81)+acd5(29)
      acd5(83)=acd5(63)*acd5(81)
      acd5(84)=acd5(25)*acd5(45)
      acd5(85)=acd5(21)*acd5(44)
      acd5(83)=acd5(84)+acd5(85)+acd5(83)
      acd5(84)=acd5(27)*acd5(35)
      acd5(85)=acd5(25)*acd5(36)
      acd5(84)=acd5(84)+acd5(85)
      acd5(85)=-acd5(17)*acd5(84)
      acd5(86)=acd5(22)*acd5(33)
      acd5(87)=acd5(21)*acd5(34)
      acd5(86)=acd5(86)+acd5(87)
      acd5(87)=-acd5(12)*acd5(86)
      acd5(85)=acd5(87)+acd5(85)+acd5(83)
      acd5(85)=acd5(5)*acd5(85)
      acd5(87)=-acd5(9)*acd5(74)
      acd5(88)=-acd5(8)*acd5(71)
      acd5(87)=acd5(87)+acd5(88)
      acd5(87)=acd5(17)*acd5(87)
      acd5(88)=-acd5(9)*acd5(78)
      acd5(89)=-acd5(8)*acd5(76)
      acd5(88)=acd5(88)+acd5(89)
      acd5(88)=acd5(12)*acd5(88)
      acd5(74)=acd5(46)*acd5(74)
      acd5(78)=acd5(43)*acd5(78)
      acd5(71)=acd5(47)*acd5(71)
      acd5(76)=acd5(39)*acd5(76)
      acd5(71)=acd5(79)+acd5(85)+acd5(88)+acd5(87)+acd5(76)+acd5(71)+acd5(74)+a&
      &cd5(78)
      acd5(74)=acd5(2)*acd5(5)*acd5(4)
      acd5(68)=-ninjaP*acd5(68)
      acd5(76)=-acd5(35)*acd5(36)
      acd5(68)=acd5(76)+acd5(68)
      acd5(68)=acd5(17)*acd5(68)
      acd5(70)=-ninjaP*acd5(70)
      acd5(76)=-acd5(33)*acd5(34)
      acd5(70)=acd5(76)+acd5(70)
      acd5(70)=acd5(12)*acd5(70)
      acd5(76)=acd5(30)*acd5(81)
      acd5(78)=acd5(35)*acd5(45)
      acd5(79)=acd5(33)*acd5(44)
      acd5(81)=acd5(8)*acd5(41)
      acd5(72)=ninjaP*acd5(72)
      acd5(68)=acd5(70)+acd5(68)+acd5(72)+acd5(81)+acd5(79)+acd5(56)+acd5(78)+a&
      &cd5(76)
      acd5(68)=acd5(5)*acd5(68)
      acd5(64)=ninjaP*acd5(64)
      acd5(65)=-ninjaP*acd5(65)
      acd5(70)=-acd5(37)*acd5(38)
      acd5(65)=acd5(70)+acd5(65)
      acd5(65)=acd5(17)*acd5(65)
      acd5(67)=-ninjaP*acd5(67)
      acd5(70)=-acd5(31)*acd5(32)
      acd5(67)=acd5(70)+acd5(67)
      acd5(67)=acd5(12)*acd5(67)
      acd5(70)=acd5(75)+acd5(20)
      acd5(70)=acd5(30)*acd5(70)
      acd5(72)=acd5(37)*acd5(42)
      acd5(75)=acd5(31)*acd5(40)
      acd5(76)=acd5(9)*acd5(41)
      acd5(64)=acd5(67)+acd5(65)+acd5(76)+acd5(75)+acd5(53)+acd5(72)+acd5(64)+a&
      &cd5(70)
      acd5(64)=acd5(2)*acd5(64)
      acd5(65)=-acd5(9)*acd5(84)
      acd5(67)=-acd5(8)*acd5(80)
      acd5(70)=-ninjaP*acd5(73)
      acd5(65)=acd5(70)+acd5(65)+acd5(67)
      acd5(65)=acd5(17)*acd5(65)
      acd5(67)=-acd5(9)*acd5(86)
      acd5(70)=-acd5(8)*acd5(82)
      acd5(72)=-ninjaP*acd5(77)
      acd5(67)=acd5(72)+acd5(67)+acd5(70)
      acd5(67)=acd5(12)*acd5(67)
      acd5(70)=acd5(9)*acd5(83)
      acd5(69)=acd5(8)*acd5(69)
      acd5(72)=acd5(61)*acd5(62)
      acd5(73)=acd5(49)*acd5(50)
      acd5(75)=acd5(35)*acd5(46)
      acd5(75)=acd5(58)+acd5(75)
      acd5(75)=acd5(27)*acd5(75)
      acd5(76)=acd5(33)*acd5(43)
      acd5(76)=acd5(55)+acd5(76)
      acd5(76)=acd5(22)*acd5(76)
      acd5(77)=acd5(37)*acd5(47)
      acd5(77)=acd5(60)+acd5(77)
      acd5(77)=acd5(18)*acd5(77)
      acd5(78)=acd5(31)*acd5(39)
      acd5(78)=acd5(52)+acd5(78)
      acd5(78)=acd5(11)*acd5(78)
      acd5(79)=acd5(36)*acd5(46)
      acd5(79)=acd5(57)+acd5(79)
      acd5(79)=acd5(25)*acd5(79)
      acd5(80)=acd5(34)*acd5(43)
      acd5(80)=acd5(54)+acd5(80)
      acd5(80)=acd5(21)*acd5(80)
      acd5(81)=acd5(38)*acd5(47)
      acd5(81)=acd5(59)+acd5(81)
      acd5(81)=acd5(15)*acd5(81)
      acd5(82)=acd5(32)*acd5(39)
      acd5(82)=acd5(51)+acd5(82)
      acd5(82)=acd5(10)*acd5(82)
      acd5(63)=acd5(48)*acd5(63)
      acd5(63)=acd5(64)+acd5(68)+acd5(67)+acd5(65)+acd5(69)+acd5(63)+acd5(82)+a&
      &cd5(81)+acd5(80)+acd5(79)+acd5(78)+acd5(77)+acd5(76)+acd5(75)+acd5(72)+a&
      &cd5(73)+acd5(70)
      brack(ninjaidxt1mu0)=acd5(71)
      brack(ninjaidxt1mu2)=acd5(74)
      brack(ninjaidxt0mu0)=acd5(63)
      brack(ninjaidxt0mu2)=acd5(66)
   end subroutine brack_32
!---#] subroutine brack_32:
!---#[ subroutine numerator_t3:
   subroutine numerator_t3(ncut, a, b, c, param, deg, coeffs) &
   & bind(c, name="p0_gg_hhh_d5_0h0_ninja_t3")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki => ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd5_0h0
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
end module     p0_gg_hhh_d5_0h0l131
