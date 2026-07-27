module     p0_gg_hhh_d27_0h0l131
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d27_0h0l1 &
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
      use p0_gg_hhh_abbrevd27_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: ninjaA, ninjaE3, ninjaE4
      complex(ki), intent(in) :: ninjaP
      complex(ki), dimension(1) :: acd27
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
      use p0_gg_hhh_abbrevd27_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: ninjaA, ninjaE3, ninjaE4
      complex(ki), intent(in) :: ninjaP
      complex(ki), dimension(86) :: acd27
      complex(ki), dimension (0:*), intent(inout) :: brack
      acd27(1)=dotproduct(ninjaA,ninjaE3)
      acd27(2)=abb27(26)
      acd27(3)=dotproduct(ninjaE3,spvak2e1)
      acd27(4)=abb27(28)
      acd27(5)=dotproduct(ninjaE3,spvae2k1)
      acd27(6)=abb27(31)
      acd27(7)=dotproduct(ninjaE3,spval3e1)
      acd27(8)=abb27(19)
      acd27(9)=dotproduct(ninjaE3,spvae1l3)
      acd27(10)=abb27(32)
      acd27(11)=dotproduct(ninjaE3,spvae1k2)
      acd27(12)=abb27(38)
      acd27(13)=dotproduct(ninjaE3,spvak1e2)
      acd27(14)=abb27(22)
      acd27(15)=dotproduct(ninjaE3,spvae1l4)
      acd27(16)=abb27(34)
      acd27(17)=dotproduct(ninjaE3,spval4e1)
      acd27(18)=abb27(36)
      acd27(19)=dotproduct(ninjaE3,spvae1e2)
      acd27(20)=dotproduct(ninjaE3,spvae2e1)
      acd27(21)=abb27(7)
      acd27(22)=abb27(15)
      acd27(23)=abb27(14)
      acd27(24)=abb27(35)
      acd27(25)=abb27(10)
      acd27(26)=abb27(42)
      acd27(27)=abb27(18)
      acd27(28)=abb27(29)
      acd27(29)=abb27(37)
      acd27(30)=abb27(24)
      acd27(31)=abb27(40)
      acd27(32)=abb27(27)
      acd27(33)=abb27(41)
      acd27(34)=abb27(43)
      acd27(35)=abb27(39)
      acd27(36)=dotproduct(ninjaA,ninjaA)
      acd27(37)=dotproduct(ninjaA,spvak2e1)
      acd27(38)=dotproduct(ninjaA,spvae2k1)
      acd27(39)=dotproduct(ninjaA,spval3e1)
      acd27(40)=dotproduct(ninjaA,spvae1l3)
      acd27(41)=dotproduct(ninjaA,spvae1k2)
      acd27(42)=dotproduct(ninjaA,spvak1e2)
      acd27(43)=dotproduct(ninjaA,spvae1l4)
      acd27(44)=dotproduct(ninjaA,spval4e1)
      acd27(45)=abb27(11)
      acd27(46)=dotproduct(ninjaA,spvae1e2)
      acd27(47)=dotproduct(ninjaA,spvae2e1)
      acd27(48)=abb27(16)
      acd27(49)=abb27(23)
      acd27(50)=abb27(9)
      acd27(51)=abb27(12)
      acd27(52)=abb27(20)
      acd27(53)=abb27(21)
      acd27(54)=abb27(17)
      acd27(55)=abb27(30)
      acd27(56)=abb27(25)
      acd27(57)=abb27(33)
      acd27(58)=acd27(4)*acd27(3)
      acd27(59)=acd27(6)*acd27(5)
      acd27(60)=acd27(8)*acd27(7)
      acd27(61)=acd27(10)*acd27(9)
      acd27(62)=acd27(12)*acd27(11)
      acd27(63)=acd27(14)*acd27(13)
      acd27(64)=acd27(16)*acd27(15)
      acd27(65)=acd27(18)*acd27(17)
      acd27(58)=acd27(62)+acd27(63)+acd27(64)+acd27(65)+acd27(58)+acd27(59)+acd&
      &27(60)+acd27(61)
      acd27(59)=4.0_ki*acd27(2)
      acd27(59)=acd27(59)*acd27(1)
      acd27(59)=acd27(58)+acd27(59)
      acd27(58)=acd27(1)*acd27(58)
      acd27(60)=acd27(2)*acd27(1)**2
      acd27(58)=2.0_ki*acd27(60)+acd27(58)
      acd27(60)=acd27(25)*acd27(5)
      acd27(61)=acd27(27)*acd27(9)
      acd27(62)=acd27(28)*acd27(11)
      acd27(63)=acd27(29)*acd27(15)
      acd27(60)=acd27(63)+acd27(62)+acd27(61)+acd27(60)
      acd27(60)=acd27(7)*acd27(60)
      acd27(61)=acd27(26)*acd27(5)
      acd27(62)=acd27(31)*acd27(9)
      acd27(63)=acd27(33)*acd27(11)
      acd27(64)=acd27(35)*acd27(15)
      acd27(61)=acd27(64)+acd27(63)+acd27(62)+acd27(61)
      acd27(61)=acd27(17)*acd27(61)
      acd27(62)=-acd27(22)*acd27(5)
      acd27(63)=acd27(23)*acd27(9)
      acd27(64)=acd27(24)*acd27(15)
      acd27(62)=acd27(64)+acd27(63)+acd27(62)
      acd27(62)=acd27(3)*acd27(62)
      acd27(63)=acd27(30)*acd27(9)
      acd27(64)=-acd27(32)*acd27(11)
      acd27(65)=acd27(34)*acd27(15)
      acd27(63)=acd27(65)+acd27(64)+acd27(63)
      acd27(63)=acd27(13)*acd27(63)
      acd27(64)=acd27(21)*acd27(20)
      acd27(65)=acd27(19)*acd27(64)
      acd27(58)=2.0_ki*acd27(58)+acd27(65)+acd27(61)+acd27(60)+acd27(63)+acd27(&
      &62)
      acd27(60)=ninjaP+acd27(36)
      acd27(60)=acd27(60)*acd27(59)
      acd27(61)=acd27(39)*acd27(8)
      acd27(62)=acd27(40)*acd27(10)
      acd27(63)=acd27(43)*acd27(16)
      acd27(65)=acd27(44)*acd27(18)
      acd27(66)=acd27(37)*acd27(4)
      acd27(67)=acd27(38)*acd27(6)
      acd27(68)=acd27(41)*acd27(12)
      acd27(69)=acd27(42)*acd27(14)
      acd27(61)=acd27(45)+acd27(69)+acd27(68)+acd27(67)+acd27(66)+acd27(65)+acd&
      &27(63)+acd27(62)+acd27(61)
      acd27(62)=2.0_ki*acd27(1)
      acd27(61)=acd27(62)*acd27(61)
      acd27(62)=-acd27(37)*acd27(5)
      acd27(63)=-acd27(38)*acd27(3)
      acd27(62)=acd27(62)+acd27(63)
      acd27(62)=acd27(22)*acd27(62)
      acd27(63)=acd27(40)*acd27(3)
      acd27(65)=acd27(37)*acd27(9)
      acd27(63)=acd27(63)+acd27(65)
      acd27(63)=acd27(23)*acd27(63)
      acd27(65)=acd27(43)*acd27(3)
      acd27(66)=acd27(37)*acd27(15)
      acd27(65)=acd27(65)+acd27(66)
      acd27(65)=acd27(24)*acd27(65)
      acd27(66)=acd27(39)*acd27(5)
      acd27(67)=acd27(38)*acd27(7)
      acd27(66)=acd27(66)+acd27(67)
      acd27(66)=acd27(25)*acd27(66)
      acd27(67)=acd27(44)*acd27(5)
      acd27(68)=acd27(38)*acd27(17)
      acd27(67)=acd27(67)+acd27(68)
      acd27(67)=acd27(26)*acd27(67)
      acd27(68)=acd27(39)*acd27(9)
      acd27(69)=acd27(40)*acd27(7)
      acd27(68)=acd27(68)+acd27(69)
      acd27(68)=acd27(27)*acd27(68)
      acd27(69)=acd27(39)*acd27(11)
      acd27(70)=acd27(41)*acd27(7)
      acd27(69)=acd27(69)+acd27(70)
      acd27(69)=acd27(28)*acd27(69)
      acd27(70)=acd27(39)*acd27(15)
      acd27(71)=acd27(43)*acd27(7)
      acd27(70)=acd27(70)+acd27(71)
      acd27(70)=acd27(29)*acd27(70)
      acd27(71)=acd27(40)*acd27(13)
      acd27(72)=acd27(42)*acd27(9)
      acd27(71)=acd27(71)+acd27(72)
      acd27(71)=acd27(30)*acd27(71)
      acd27(72)=acd27(40)*acd27(17)
      acd27(73)=acd27(44)*acd27(9)
      acd27(72)=acd27(72)+acd27(73)
      acd27(72)=acd27(31)*acd27(72)
      acd27(73)=-acd27(41)*acd27(13)
      acd27(74)=-acd27(42)*acd27(11)
      acd27(73)=acd27(73)+acd27(74)
      acd27(73)=acd27(32)*acd27(73)
      acd27(74)=acd27(44)*acd27(11)
      acd27(75)=acd27(41)*acd27(17)
      acd27(74)=acd27(74)+acd27(75)
      acd27(74)=acd27(33)*acd27(74)
      acd27(75)=acd27(43)*acd27(13)
      acd27(76)=acd27(42)*acd27(15)
      acd27(75)=acd27(75)+acd27(76)
      acd27(75)=acd27(34)*acd27(75)
      acd27(76)=acd27(43)*acd27(17)
      acd27(77)=acd27(44)*acd27(15)
      acd27(76)=acd27(76)+acd27(77)
      acd27(76)=acd27(35)*acd27(76)
      acd27(77)=acd27(47)*acd27(21)
      acd27(77)=acd27(48)+acd27(77)
      acd27(77)=acd27(19)*acd27(77)
      acd27(64)=acd27(46)*acd27(64)
      acd27(78)=acd27(49)*acd27(20)
      acd27(79)=acd27(50)*acd27(3)
      acd27(80)=acd27(51)*acd27(5)
      acd27(81)=acd27(52)*acd27(7)
      acd27(82)=acd27(53)*acd27(9)
      acd27(83)=acd27(54)*acd27(11)
      acd27(84)=acd27(55)*acd27(13)
      acd27(85)=acd27(56)*acd27(15)
      acd27(86)=acd27(57)*acd27(17)
      acd27(60)=acd27(86)+acd27(85)+acd27(84)+acd27(83)+acd27(82)+acd27(81)+acd&
      &27(80)+acd27(79)+acd27(78)+acd27(64)+acd27(76)+acd27(75)+acd27(74)+acd27&
      &(73)+acd27(72)+acd27(71)+acd27(70)+acd27(69)+acd27(68)+acd27(67)+acd27(6&
      &6)+acd27(65)+acd27(63)+acd27(62)+acd27(61)+acd27(60)+acd27(77)
      brack(ninjaidxt1mu0)=acd27(58)
      brack(ninjaidxt1mu2)=0.0_ki
      brack(ninjaidxt0mu0)=acd27(60)
      brack(ninjaidxt0mu2)=acd27(59)
   end subroutine brack_32
!---#] subroutine brack_32:
!---#[ subroutine numerator_t3:
   subroutine numerator_t3(ncut, a, b, c, param, deg, coeffs) &
   & bind(c, name="p0_gg_hhh_d27_0h0_ninja_t3")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki => ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd27_0h0
      implicit none
      integer(c_int), intent(in) :: ncut, deg
      complex(ki), dimension(0:3), intent(in) :: a, b, c
      complex(ki), intent(in) :: param
      complex(ki), dimension(4) :: vecA, vecB, vecC
      complex(ki), dimension(0:*), intent(out) :: coeffs
      integer :: t1
      complex(ki), dimension(4) :: qshift
      qshift = k3+k4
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
end module     p0_gg_hhh_d27_0h0l131
