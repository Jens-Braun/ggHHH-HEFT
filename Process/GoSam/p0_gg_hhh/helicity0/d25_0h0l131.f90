module     p0_gg_hhh_d25_0h0l131
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d25_0h0l1 &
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
      use p0_gg_hhh_abbrevd25_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: ninjaA, ninjaE3, ninjaE4
      complex(ki), intent(in) :: ninjaP
      complex(ki), dimension(1) :: acd25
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
      use p0_gg_hhh_abbrevd25_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: ninjaA, ninjaE3, ninjaE4
      complex(ki), intent(in) :: ninjaP
      complex(ki), dimension(84) :: acd25
      complex(ki), dimension (0:*), intent(inout) :: brack
      acd25(1)=dotproduct(ninjaA,ninjaE3)
      acd25(2)=abb25(36)
      acd25(3)=dotproduct(ninjaE3,spvak1e1)
      acd25(4)=abb25(31)
      acd25(5)=dotproduct(ninjaE3,spvae2k1)
      acd25(6)=abb25(6)
      acd25(7)=dotproduct(ninjaE3,spvak1e2)
      acd25(8)=abb25(21)
      acd25(9)=dotproduct(ninjaE3,spvae1l4)
      acd25(10)=abb25(29)
      acd25(11)=dotproduct(ninjaE3,spvak2e1)
      acd25(12)=abb25(44)
      acd25(13)=dotproduct(ninjaE3,spvae1k1)
      acd25(14)=abb25(26)
      acd25(15)=dotproduct(ninjaE3,spval4e1)
      acd25(16)=abb25(33)
      acd25(17)=dotproduct(ninjaE3,spvae1k2)
      acd25(18)=abb25(41)
      acd25(19)=abb25(5)
      acd25(20)=abb25(35)
      acd25(21)=abb25(37)
      acd25(22)=abb25(28)
      acd25(23)=abb25(19)
      acd25(24)=abb25(8)
      acd25(25)=abb25(20)
      acd25(26)=abb25(40)
      acd25(27)=abb25(13)
      acd25(28)=abb25(38)
      acd25(29)=dotproduct(ninjaE3,spvae2e1)
      acd25(30)=dotproduct(ninjaE3,spvae1e2)
      acd25(31)=abb25(16)
      acd25(32)=abb25(34)
      acd25(33)=abb25(30)
      acd25(34)=abb25(23)
      acd25(35)=dotproduct(ninjaA,ninjaA)
      acd25(36)=dotproduct(ninjaA,spvak1e1)
      acd25(37)=dotproduct(ninjaA,spvae2k1)
      acd25(38)=dotproduct(ninjaA,spvak1e2)
      acd25(39)=dotproduct(ninjaA,spvae1l4)
      acd25(40)=dotproduct(ninjaA,spvak2e1)
      acd25(41)=dotproduct(ninjaA,spvae1k1)
      acd25(42)=dotproduct(ninjaA,spval4e1)
      acd25(43)=dotproduct(ninjaA,spvae1k2)
      acd25(44)=abb25(9)
      acd25(45)=dotproduct(ninjaA,spvae2e1)
      acd25(46)=dotproduct(ninjaA,spvae1e2)
      acd25(47)=abb25(24)
      acd25(48)=abb25(18)
      acd25(49)=abb25(32)
      acd25(50)=abb25(22)
      acd25(51)=abb25(12)
      acd25(52)=abb25(15)
      acd25(53)=abb25(14)
      acd25(54)=abb25(17)
      acd25(55)=abb25(27)
      acd25(56)=abb25(25)
      acd25(57)=acd25(4)*acd25(3)
      acd25(58)=acd25(6)*acd25(5)
      acd25(59)=acd25(8)*acd25(7)
      acd25(60)=acd25(10)*acd25(9)
      acd25(61)=acd25(12)*acd25(11)
      acd25(62)=acd25(14)*acd25(13)
      acd25(63)=acd25(16)*acd25(15)
      acd25(64)=acd25(18)*acd25(17)
      acd25(57)=acd25(61)+acd25(62)+acd25(63)+acd25(64)+acd25(57)+acd25(58)+acd&
      &25(59)+acd25(60)
      acd25(58)=4.0_ki*acd25(2)
      acd25(58)=acd25(58)*acd25(1)
      acd25(58)=acd25(57)+acd25(58)
      acd25(57)=acd25(1)*acd25(57)
      acd25(59)=acd25(2)*acd25(1)**2
      acd25(57)=2.0_ki*acd25(59)+acd25(57)
      acd25(59)=acd25(23)*acd25(5)
      acd25(60)=acd25(28)*acd25(9)
      acd25(61)=acd25(33)*acd25(13)
      acd25(62)=acd25(34)*acd25(17)
      acd25(59)=acd25(62)+acd25(61)+acd25(60)+acd25(59)
      acd25(59)=acd25(15)*acd25(59)
      acd25(60)=acd25(19)*acd25(5)
      acd25(61)=acd25(20)*acd25(9)
      acd25(62)=acd25(21)*acd25(17)
      acd25(60)=acd25(62)+acd25(61)+acd25(60)
      acd25(60)=acd25(3)*acd25(60)
      acd25(61)=acd25(24)*acd25(9)
      acd25(62)=acd25(25)*acd25(13)
      acd25(63)=acd25(26)*acd25(17)
      acd25(61)=acd25(63)+acd25(62)+acd25(61)
      acd25(61)=acd25(7)*acd25(61)
      acd25(62)=acd25(22)*acd25(5)
      acd25(63)=acd25(27)*acd25(9)
      acd25(64)=acd25(32)*acd25(13)
      acd25(62)=acd25(64)+acd25(63)+acd25(62)
      acd25(62)=acd25(11)*acd25(62)
      acd25(63)=acd25(31)*acd25(30)
      acd25(64)=acd25(29)*acd25(63)
      acd25(57)=acd25(64)+2.0_ki*acd25(57)+acd25(59)+acd25(62)+acd25(61)+acd25(&
      &60)
      acd25(59)=ninjaP+acd25(35)
      acd25(59)=acd25(59)*acd25(58)
      acd25(60)=acd25(39)*acd25(10)
      acd25(61)=acd25(42)*acd25(16)
      acd25(62)=acd25(36)*acd25(4)
      acd25(64)=acd25(37)*acd25(6)
      acd25(65)=acd25(38)*acd25(8)
      acd25(66)=acd25(40)*acd25(12)
      acd25(67)=acd25(41)*acd25(14)
      acd25(68)=acd25(43)*acd25(18)
      acd25(60)=acd25(44)+acd25(68)+acd25(67)+acd25(66)+acd25(65)+acd25(64)+acd&
      &25(62)+acd25(61)+acd25(60)
      acd25(61)=2.0_ki*acd25(1)
      acd25(60)=acd25(61)*acd25(60)
      acd25(61)=acd25(36)*acd25(5)
      acd25(62)=acd25(37)*acd25(3)
      acd25(61)=acd25(61)+acd25(62)
      acd25(61)=acd25(19)*acd25(61)
      acd25(62)=acd25(39)*acd25(3)
      acd25(64)=acd25(36)*acd25(9)
      acd25(62)=acd25(62)+acd25(64)
      acd25(62)=acd25(20)*acd25(62)
      acd25(64)=acd25(36)*acd25(17)
      acd25(65)=acd25(43)*acd25(3)
      acd25(64)=acd25(64)+acd25(65)
      acd25(64)=acd25(21)*acd25(64)
      acd25(65)=acd25(37)*acd25(11)
      acd25(66)=acd25(40)*acd25(5)
      acd25(65)=acd25(65)+acd25(66)
      acd25(65)=acd25(22)*acd25(65)
      acd25(66)=acd25(42)*acd25(5)
      acd25(67)=acd25(37)*acd25(15)
      acd25(66)=acd25(66)+acd25(67)
      acd25(66)=acd25(23)*acd25(66)
      acd25(67)=acd25(39)*acd25(7)
      acd25(68)=acd25(38)*acd25(9)
      acd25(67)=acd25(67)+acd25(68)
      acd25(67)=acd25(24)*acd25(67)
      acd25(68)=acd25(38)*acd25(13)
      acd25(69)=acd25(41)*acd25(7)
      acd25(68)=acd25(68)+acd25(69)
      acd25(68)=acd25(25)*acd25(68)
      acd25(69)=acd25(38)*acd25(17)
      acd25(70)=acd25(43)*acd25(7)
      acd25(69)=acd25(69)+acd25(70)
      acd25(69)=acd25(26)*acd25(69)
      acd25(70)=acd25(39)*acd25(11)
      acd25(71)=acd25(40)*acd25(9)
      acd25(70)=acd25(70)+acd25(71)
      acd25(70)=acd25(27)*acd25(70)
      acd25(71)=acd25(39)*acd25(15)
      acd25(72)=acd25(42)*acd25(9)
      acd25(71)=acd25(71)+acd25(72)
      acd25(71)=acd25(28)*acd25(71)
      acd25(72)=acd25(40)*acd25(13)
      acd25(73)=acd25(41)*acd25(11)
      acd25(72)=acd25(72)+acd25(73)
      acd25(72)=acd25(32)*acd25(72)
      acd25(73)=acd25(42)*acd25(13)
      acd25(74)=acd25(41)*acd25(15)
      acd25(73)=acd25(73)+acd25(74)
      acd25(73)=acd25(33)*acd25(73)
      acd25(74)=acd25(42)*acd25(17)
      acd25(75)=acd25(43)*acd25(15)
      acd25(74)=acd25(74)+acd25(75)
      acd25(74)=acd25(34)*acd25(74)
      acd25(75)=acd25(46)*acd25(31)
      acd25(75)=acd25(51)+acd25(75)
      acd25(75)=acd25(29)*acd25(75)
      acd25(63)=acd25(45)*acd25(63)
      acd25(76)=acd25(47)*acd25(3)
      acd25(77)=acd25(48)*acd25(5)
      acd25(78)=acd25(49)*acd25(7)
      acd25(79)=acd25(50)*acd25(9)
      acd25(80)=acd25(52)*acd25(11)
      acd25(81)=acd25(53)*acd25(13)
      acd25(82)=acd25(54)*acd25(30)
      acd25(83)=acd25(55)*acd25(15)
      acd25(84)=acd25(56)*acd25(17)
      acd25(59)=acd25(84)+acd25(83)+acd25(82)+acd25(81)+acd25(80)+acd25(79)+acd&
      &25(78)+acd25(77)+acd25(76)+acd25(63)+acd25(74)+acd25(73)+acd25(72)+acd25&
      &(71)+acd25(70)+acd25(69)+acd25(68)+acd25(67)+acd25(66)+acd25(65)+acd25(6&
      &4)+acd25(62)+acd25(61)+acd25(60)+acd25(59)+acd25(75)
      brack(ninjaidxt1mu0)=acd25(57)
      brack(ninjaidxt1mu2)=0.0_ki
      brack(ninjaidxt0mu0)=acd25(59)
      brack(ninjaidxt0mu2)=acd25(58)
   end subroutine brack_32
!---#] subroutine brack_32:
!---#[ subroutine numerator_t3:
   subroutine numerator_t3(ncut, a, b, c, param, deg, coeffs) &
   & bind(c, name="p0_gg_hhh_d25_0h0_ninja_t3")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki => ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd25_0h0
      implicit none
      integer(c_int), intent(in) :: ncut, deg
      complex(ki), dimension(0:3), intent(in) :: a, b, c
      complex(ki), intent(in) :: param
      complex(ki), dimension(4) :: vecA, vecB, vecC
      complex(ki), dimension(0:*), intent(out) :: coeffs
      integer :: t1
      complex(ki), dimension(4) :: qshift
      qshift = -k2+k3+k5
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
end module     p0_gg_hhh_d25_0h0l131
