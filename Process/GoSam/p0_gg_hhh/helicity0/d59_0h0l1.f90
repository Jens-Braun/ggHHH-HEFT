module     p0_gg_hhh_d59_0h0l1
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d59_0h0l1 &
   ! &.f90
   ! generator: buildfortran.py
   use config, only: ki
   use p0_gg_hhh_util, only: cond
   implicit none
   private
   complex(ki), parameter :: i_ = (0.0_ki, 1.0_ki)
   public :: numerator_ninja
contains
!---#[ function brack_1:
   function brack_1(Q,mu2) result(brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd59_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki) :: brack
      complex(ki) :: acc59(99)
      complex(ki) :: Qspvak2e2
      complex(ki) :: Qspvae2k2
      complex(ki) :: Qspvak1e1
      complex(ki) :: Qspvae1k1
      complex(ki) :: Qspvak1e2
      complex(ki) :: Qspvae2k1
      complex(ki) :: Qspval4e2
      complex(ki) :: Qspvae2l4
      complex(ki) :: Qspvae1e2
      complex(ki) :: Qspvae2e1
      complex(ki) :: Qspval3e1
      complex(ki) :: Qspvae1l3
      complex(ki) :: Qspval4e1
      complex(ki) :: Qspvae1l4
      complex(ki) :: Qspvak2e1
      complex(ki) :: Qspvae1k2
      complex(ki) :: QspQ
      Qspvak2e2 = dotproduct(Q,spvak2e2)
      Qspvae2k2 = dotproduct(Q,spvae2k2)
      Qspvak1e1 = dotproduct(Q,spvak1e1)
      Qspvae1k1 = dotproduct(Q,spvae1k1)
      Qspvak1e2 = dotproduct(Q,spvak1e2)
      Qspvae2k1 = dotproduct(Q,spvae2k1)
      Qspval4e2 = dotproduct(Q,spval4e2)
      Qspvae2l4 = dotproduct(Q,spvae2l4)
      Qspvae1e2 = dotproduct(Q,spvae1e2)
      Qspvae2e1 = dotproduct(Q,spvae2e1)
      Qspval3e1 = dotproduct(Q,spval3e1)
      Qspvae1l3 = dotproduct(Q,spvae1l3)
      Qspval4e1 = dotproduct(Q,spval4e1)
      Qspvae1l4 = dotproduct(Q,spvae1l4)
      Qspvak2e1 = dotproduct(Q,spvak2e1)
      Qspvae1k2 = dotproduct(Q,spvae1k2)
      QspQ = dotproduct(Q,Q)
      acc59(1)=abb59(6)
      acc59(2)=abb59(7)
      acc59(3)=abb59(8)
      acc59(4)=abb59(9)
      acc59(5)=abb59(10)
      acc59(6)=abb59(11)
      acc59(7)=abb59(12)
      acc59(8)=abb59(13)
      acc59(9)=abb59(14)
      acc59(10)=abb59(15)
      acc59(11)=abb59(16)
      acc59(12)=abb59(17)
      acc59(13)=abb59(18)
      acc59(14)=abb59(19)
      acc59(15)=abb59(20)
      acc59(16)=abb59(21)
      acc59(17)=abb59(22)
      acc59(18)=abb59(23)
      acc59(19)=abb59(24)
      acc59(20)=abb59(25)
      acc59(21)=abb59(26)
      acc59(22)=abb59(27)
      acc59(23)=abb59(28)
      acc59(24)=abb59(29)
      acc59(25)=abb59(30)
      acc59(26)=abb59(31)
      acc59(27)=abb59(32)
      acc59(28)=abb59(33)
      acc59(29)=abb59(34)
      acc59(30)=abb59(35)
      acc59(31)=abb59(36)
      acc59(32)=abb59(37)
      acc59(33)=abb59(38)
      acc59(34)=abb59(39)
      acc59(35)=abb59(40)
      acc59(36)=abb59(41)
      acc59(37)=abb59(42)
      acc59(38)=abb59(43)
      acc59(39)=abb59(44)
      acc59(40)=abb59(45)
      acc59(41)=abb59(46)
      acc59(42)=abb59(47)
      acc59(43)=abb59(48)
      acc59(44)=abb59(49)
      acc59(45)=abb59(50)
      acc59(46)=abb59(51)
      acc59(47)=abb59(52)
      acc59(48)=abb59(53)
      acc59(49)=abb59(54)
      acc59(50)=abb59(55)
      acc59(51)=abb59(56)
      acc59(52)=abb59(57)
      acc59(53)=abb59(58)
      acc59(54)=abb59(59)
      acc59(55)=abb59(60)
      acc59(56)=abb59(61)
      acc59(57)=abb59(62)
      acc59(58)=abb59(63)
      acc59(59)=abb59(64)
      acc59(60)=abb59(65)
      acc59(61)=abb59(66)
      acc59(62)=abb59(67)
      acc59(63)=abb59(68)
      acc59(64)=abb59(70)
      acc59(65)=abb59(71)
      acc59(66)=abb59(72)
      acc59(67)=abb59(73)
      acc59(68)=abb59(74)
      acc59(69)=abb59(75)
      acc59(70)=abb59(76)
      acc59(71)=abb59(77)
      acc59(72)=abb59(79)
      acc59(73)=abb59(80)
      acc59(74)=abb59(81)
      acc59(75)=abb59(82)
      acc59(76)=abb59(83)
      acc59(77)=abb59(86)
      acc59(78)=abb59(87)
      acc59(79)=abb59(88)
      acc59(80)=abb59(89)
      acc59(81)=abb59(90)
      acc59(82)=abb59(91)
      acc59(83)=Qspvak2e2*acc59(19)
      acc59(84)=Qspvae2k2*acc59(27)
      acc59(85)=Qspvak1e1*acc59(46)
      acc59(86)=Qspvae1k1*acc59(40)
      acc59(87)=Qspvak1e2*acc59(78)
      acc59(88)=Qspvae2k1*acc59(70)
      acc59(89)=Qspval4e2*acc59(35)
      acc59(90)=Qspvae2l4*acc59(52)
      acc59(91)=Qspvae1e2*acc59(30)
      acc59(92)=Qspvae1e2*acc59(31)
      acc59(92)=acc59(24)+acc59(92)
      acc59(92)=Qspvae2e1*acc59(92)
      acc59(93)=Qspval3e1*acc59(48)
      acc59(94)=Qspvae1l3*acc59(49)
      acc59(95)=Qspval4e1*acc59(82)
      acc59(96)=Qspvae1l4*acc59(22)
      acc59(97)=Qspvak2e1*acc59(1)
      acc59(98)=Qspvae1k2*acc59(29)
      acc59(99)=QspQ*acc59(25)
      acc59(83)=acc59(99)+acc59(98)+acc59(97)+acc59(96)+acc59(95)+acc59(94)+acc&
      &59(93)+acc59(92)+acc59(91)+acc59(90)+acc59(89)+acc59(88)+acc59(87)+acc59&
      &(86)+acc59(85)+acc59(84)+acc59(18)+acc59(83)
      acc59(83)=QspQ*acc59(83)
      acc59(84)=Qspvae2k2*acc59(50)
      acc59(85)=Qspvae1k1*acc59(56)
      acc59(86)=Qspvae2k1*acc59(76)
      acc59(87)=Qspvae2l4*acc59(55)
      acc59(88)=Qspvae2k2*acc59(67)
      acc59(88)=acc59(7)+acc59(88)
      acc59(88)=Qspvae1e2*acc59(88)
      acc59(89)=Qspvae1l3*acc59(9)
      acc59(90)=Qspvae1l4*acc59(68)
      acc59(84)=acc59(90)+acc59(89)+acc59(88)+acc59(87)+acc59(86)+acc59(85)+acc&
      &59(6)+acc59(84)
      acc59(84)=Qspvak2e1*acc59(84)
      acc59(85)=Qspvak2e2*acc59(63)
      acc59(86)=Qspvak1e1*acc59(4)
      acc59(87)=Qspvak1e2*acc59(15)
      acc59(88)=Qspval4e2*acc59(64)
      acc59(89)=Qspvak2e2*acc59(67)
      acc59(89)=acc59(33)+acc59(89)
      acc59(89)=Qspvae2e1*acc59(89)
      acc59(90)=Qspval3e1*acc59(65)
      acc59(91)=Qspval4e1*acc59(36)
      acc59(85)=acc59(91)+acc59(90)+acc59(89)+acc59(88)+acc59(87)+acc59(86)+acc&
      &59(13)+acc59(85)
      acc59(85)=Qspvae1k2*acc59(85)
      acc59(86)=Qspvak2e2*acc59(43)
      acc59(87)=Qspvak1e1*acc59(60)
      acc59(88)=Qspvak1e2*acc59(80)
      acc59(89)=Qspval4e2*acc59(73)
      acc59(90)=Qspval3e1*acc59(61)
      acc59(86)=acc59(90)+acc59(89)+acc59(88)+acc59(87)+acc59(39)+acc59(86)
      acc59(86)=Qspvae1l3*acc59(86)
      acc59(87)=Qspvae1k1*acc59(45)
      acc59(88)=Qspvae2k1*acc59(69)
      acc59(89)=Qspvae2l4*acc59(28)
      acc59(90)=Qspvae2l4*acc59(42)
      acc59(90)=acc59(12)+acc59(90)
      acc59(90)=Qspvae1e2*acc59(90)
      acc59(91)=Qspvae1l3*acc59(58)
      acc59(87)=acc59(91)+acc59(90)+acc59(89)+acc59(88)+acc59(77)+acc59(87)
      acc59(87)=Qspval4e1*acc59(87)
      acc59(88)=Qspvak1e1*acc59(59)
      acc59(89)=Qspvak1e2*acc59(8)
      acc59(90)=Qspval4e2*acc59(32)
      acc59(91)=Qspval4e2*acc59(42)
      acc59(91)=acc59(37)+acc59(91)
      acc59(91)=Qspvae2e1*acc59(91)
      acc59(92)=Qspval3e1*acc59(62)
      acc59(88)=acc59(92)+acc59(91)+acc59(90)+acc59(89)+acc59(26)+acc59(88)
      acc59(88)=Qspvae1l4*acc59(88)
      acc59(89)=Qspvae2k2*acc59(51)
      acc59(90)=Qspvae1k1*acc59(54)
      acc59(91)=Qspvae2k1*acc59(74)
      acc59(92)=Qspvae2l4*acc59(72)
      acc59(89)=acc59(92)+acc59(91)+acc59(90)+acc59(21)+acc59(89)
      acc59(89)=Qspval3e1*acc59(89)
      acc59(90)=Qspvae2k2*acc59(81)
      acc59(91)=Qspvae1k1*acc59(66)
      acc59(90)=acc59(91)+acc59(17)+acc59(90)
      acc59(90)=Qspvak1e2*acc59(90)
      acc59(91)=Qspvak2e2*acc59(75)
      acc59(92)=Qspvak1e1*acc59(44)
      acc59(91)=acc59(92)+acc59(20)+acc59(91)
      acc59(91)=Qspvae2k1*acc59(91)
      acc59(92)=Qspvae1k1*acc59(41)
      acc59(93)=Qspvae2k1*acc59(71)
      acc59(92)=acc59(93)+acc59(53)+acc59(92)
      acc59(92)=Qspval4e2*acc59(92)
      acc59(93)=Qspvak1e1*acc59(47)
      acc59(94)=Qspvak1e2*acc59(79)
      acc59(93)=acc59(94)+acc59(34)+acc59(93)
      acc59(93)=Qspvae2l4*acc59(93)
      acc59(94)=Qspvak2e2*acc59(11)
      acc59(95)=Qspvae2k2*acc59(16)
      acc59(96)=Qspvae2k2*acc59(23)
      acc59(96)=acc59(10)+acc59(96)
      acc59(96)=Qspvak1e1*acc59(96)
      acc59(97)=Qspvak2e2*acc59(57)
      acc59(97)=acc59(38)+acc59(97)
      acc59(97)=Qspvae1k1*acc59(97)
      acc59(98)=Qspvae1e2*acc59(5)
      acc59(99)=Qspvae1e2*acc59(3)
      acc59(99)=acc59(14)+acc59(99)
      acc59(99)=Qspvae2e1*acc59(99)
      brack=acc59(2)+acc59(83)+acc59(84)+acc59(85)+acc59(86)+acc59(87)+acc59(88&
      &)+acc59(89)+acc59(90)+acc59(91)+acc59(92)+acc59(93)+acc59(94)+acc59(95)+&
      &acc59(96)+acc59(97)+acc59(98)+acc59(99)
   end  function brack_1
!---#] function brack_1:
!---#[ numerator interfaces:
   !------#[ subroutine numerator_ninja:
   subroutine numerator_ninja(ncut, Q_ext, mu2_ext, numerator) &
   & bind(c, name="p0_gg_hhh_d59_0h0l1_ninja")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd59_0h0
      implicit none
      integer(c_int), intent(in) :: ncut
      complex(ki_nin), dimension(0:3), intent(in) :: Q_ext
      complex(ki_nin), intent(in) :: mu2_ext
      complex(ki_nin), intent(out) :: numerator
      complex(ki) :: d59
      ! The Q that goes into the diagram
      complex(ki), dimension(4) :: Q
      complex(ki) :: mu2
      real(ki), dimension(0:3) :: qshift
      qshift = -k2+k4+k5
      Q(1:4)  =cmplx(real(-Q_ext(0:3)  -qshift(:),  ki_nin), aimag(-Q_ext(0:3))&
      &, ki)
      d59 = 0.0_ki
      d59 = (cond(epspow.eq.0,brack_1,Q,mu2))
      numerator = cmplx(real(d59, ki), aimag(d59), ki_nin)
   end subroutine numerator_ninja
   !------#] subroutine numerator_ninja:
!---#] numerator interfaces:
end module p0_gg_hhh_d59_0h0l1
