module     p0_gg_hhh_d61_0h0l1
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d61_0h0l1 &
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
      use p0_gg_hhh_abbrevd61_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki) :: brack
      complex(ki) :: acc61(103)
      complex(ki) :: Qspvak1e2
      complex(ki) :: Qspvae2k1
      complex(ki) :: Qspvak2e2
      complex(ki) :: Qspvae2k2
      complex(ki) :: Qspvak1e1
      complex(ki) :: Qspvae1k1
      complex(ki) :: Qspval3e1
      complex(ki) :: Qspvae1l3
      complex(ki) :: Qspval3e2
      complex(ki) :: Qspvae2l3
      complex(ki) :: Qspval4e1
      complex(ki) :: Qspvae1l4
      complex(ki) :: Qspvak2e1
      complex(ki) :: Qspvae1k2
      complex(ki) :: Qspvae1e2
      complex(ki) :: Qspvae2e1
      complex(ki) :: QspQ
      complex(ki) :: Qspvak2k1
      complex(ki) :: Qspval4k1
      complex(ki) :: Qspvak1k2
      complex(ki) :: Qspvak1l4
      Qspvak1e2 = dotproduct(Q,spvak1e2)
      Qspvae2k1 = dotproduct(Q,spvae2k1)
      Qspvak2e2 = dotproduct(Q,spvak2e2)
      Qspvae2k2 = dotproduct(Q,spvae2k2)
      Qspvak1e1 = dotproduct(Q,spvak1e1)
      Qspvae1k1 = dotproduct(Q,spvae1k1)
      Qspval3e1 = dotproduct(Q,spval3e1)
      Qspvae1l3 = dotproduct(Q,spvae1l3)
      Qspval3e2 = dotproduct(Q,spval3e2)
      Qspvae2l3 = dotproduct(Q,spvae2l3)
      Qspval4e1 = dotproduct(Q,spval4e1)
      Qspvae1l4 = dotproduct(Q,spvae1l4)
      Qspvak2e1 = dotproduct(Q,spvak2e1)
      Qspvae1k2 = dotproduct(Q,spvae1k2)
      Qspvae1e2 = dotproduct(Q,spvae1e2)
      Qspvae2e1 = dotproduct(Q,spvae2e1)
      QspQ = dotproduct(Q,Q)
      Qspvak2k1 = dotproduct(Q,spvak2k1)
      Qspval4k1 = dotproduct(Q,spval4k1)
      Qspvak1k2 = dotproduct(Q,spvak1k2)
      Qspvak1l4 = dotproduct(Q,spvak1l4)
      acc61(1)=abb61(6)
      acc61(2)=abb61(7)
      acc61(3)=abb61(8)
      acc61(4)=abb61(9)
      acc61(5)=abb61(10)
      acc61(6)=abb61(11)
      acc61(7)=abb61(12)
      acc61(8)=abb61(13)
      acc61(9)=abb61(14)
      acc61(10)=abb61(15)
      acc61(11)=abb61(16)
      acc61(12)=abb61(17)
      acc61(13)=abb61(18)
      acc61(14)=abb61(19)
      acc61(15)=abb61(20)
      acc61(16)=abb61(21)
      acc61(17)=abb61(22)
      acc61(18)=abb61(23)
      acc61(19)=abb61(24)
      acc61(20)=abb61(25)
      acc61(21)=abb61(26)
      acc61(22)=abb61(27)
      acc61(23)=abb61(28)
      acc61(24)=abb61(29)
      acc61(25)=abb61(30)
      acc61(26)=abb61(31)
      acc61(27)=abb61(32)
      acc61(28)=abb61(33)
      acc61(29)=abb61(34)
      acc61(30)=abb61(35)
      acc61(31)=abb61(36)
      acc61(32)=abb61(37)
      acc61(33)=abb61(38)
      acc61(34)=abb61(39)
      acc61(35)=abb61(40)
      acc61(36)=abb61(41)
      acc61(37)=abb61(42)
      acc61(38)=abb61(43)
      acc61(39)=abb61(44)
      acc61(40)=abb61(45)
      acc61(41)=abb61(46)
      acc61(42)=abb61(48)
      acc61(43)=abb61(49)
      acc61(44)=abb61(50)
      acc61(45)=abb61(52)
      acc61(46)=abb61(53)
      acc61(47)=abb61(54)
      acc61(48)=abb61(55)
      acc61(49)=abb61(56)
      acc61(50)=abb61(57)
      acc61(51)=abb61(58)
      acc61(52)=abb61(59)
      acc61(53)=abb61(60)
      acc61(54)=abb61(61)
      acc61(55)=abb61(62)
      acc61(56)=abb61(63)
      acc61(57)=abb61(64)
      acc61(58)=abb61(65)
      acc61(59)=abb61(66)
      acc61(60)=abb61(67)
      acc61(61)=abb61(68)
      acc61(62)=abb61(69)
      acc61(63)=abb61(70)
      acc61(64)=abb61(71)
      acc61(65)=abb61(72)
      acc61(66)=abb61(73)
      acc61(67)=abb61(74)
      acc61(68)=abb61(75)
      acc61(69)=abb61(76)
      acc61(70)=abb61(77)
      acc61(71)=abb61(80)
      acc61(72)=abb61(81)
      acc61(73)=abb61(82)
      acc61(74)=abb61(83)
      acc61(75)=abb61(84)
      acc61(76)=abb61(85)
      acc61(77)=abb61(86)
      acc61(78)=abb61(87)
      acc61(79)=abb61(88)
      acc61(80)=abb61(90)
      acc61(81)=abb61(91)
      acc61(82)=abb61(92)
      acc61(83)=Qspvak1e2*acc61(66)
      acc61(84)=Qspvae2k1*acc61(58)
      acc61(85)=Qspvak2e2*acc61(9)
      acc61(86)=Qspvae2k2*acc61(59)
      acc61(87)=Qspvak1e1*acc61(28)
      acc61(88)=Qspvae1k1*acc61(20)
      acc61(89)=Qspval3e1*acc61(74)
      acc61(90)=Qspvae1l3*acc61(80)
      acc61(91)=Qspval3e2*acc61(77)
      acc61(92)=Qspvae2l3*acc61(56)
      acc61(93)=Qspval4e1*acc61(25)
      acc61(94)=Qspvae1l4*acc61(32)
      acc61(95)=Qspvak2e1*acc61(22)
      acc61(96)=Qspvae1k2*acc61(53)
      acc61(97)=Qspvae1e2*acc61(11)
      acc61(98)=Qspvae1e2*acc61(75)
      acc61(98)=acc61(17)+acc61(98)
      acc61(98)=Qspvae2e1*acc61(98)
      acc61(99)=QspQ*acc61(36)
      acc61(83)=acc61(99)+acc61(98)+acc61(97)+acc61(96)+acc61(95)+acc61(94)+acc&
      &61(93)+acc61(92)+acc61(91)+acc61(90)+acc61(89)+acc61(88)+acc61(87)+acc61&
      &(86)+acc61(85)+acc61(84)+acc61(8)+acc61(83)
      acc61(83)=QspQ*acc61(83)
      acc61(84)=Qspvak2k1*acc61(23)
      acc61(85)=Qspval4k1*acc61(29)
      acc61(86)=Qspvak2e2*acc61(61)
      acc61(87)=Qspvak1e2*acc61(39)
      acc61(87)=acc61(54)+acc61(87)
      acc61(87)=Qspvae1k1*acc61(87)
      acc61(88)=Qspvae1l3*acc61(44)
      acc61(89)=-Qspvae1l3*acc61(39)
      acc61(89)=acc61(34)+acc61(89)
      acc61(89)=Qspval3e2*acc61(89)
      acc61(90)=-Qspvak2e2*acc61(21)
      acc61(90)=acc61(63)+acc61(90)
      acc61(90)=Qspvae1k2*acc61(90)
      acc61(91)=Qspvae1e2*acc61(2)
      acc61(84)=acc61(91)+acc61(90)+acc61(89)+acc61(88)+acc61(87)+acc61(86)+acc&
      &61(85)+acc61(15)+acc61(84)
      acc61(84)=Qspvae2e1*acc61(84)
      acc61(85)=Qspvak1k2*acc61(6)
      acc61(86)=Qspvak1l4*acc61(30)
      acc61(87)=Qspvae2k2*acc61(78)
      acc61(88)=Qspvae2k1*acc61(39)
      acc61(88)=acc61(49)+acc61(88)
      acc61(88)=Qspvak1e1*acc61(88)
      acc61(89)=Qspval3e1*acc61(13)
      acc61(90)=-Qspval3e1*acc61(39)
      acc61(90)=acc61(27)+acc61(90)
      acc61(90)=Qspvae2l3*acc61(90)
      acc61(91)=-Qspvae2k2*acc61(21)
      acc61(91)=acc61(37)+acc61(91)
      acc61(91)=Qspvak2e1*acc61(91)
      acc61(85)=acc61(91)+acc61(90)+acc61(89)+acc61(88)+acc61(87)+acc61(86)+acc&
      &61(5)+acc61(85)
      acc61(85)=Qspvae1e2*acc61(85)
      acc61(86)=Qspvak1e2*acc61(52)
      acc61(87)=Qspvak2e2*acc61(38)
      acc61(88)=Qspvak1e1*acc61(41)
      acc61(89)=Qspval3e1*acc61(82)
      acc61(90)=Qspval3e2*acc61(79)
      acc61(91)=Qspval4e1*acc61(35)
      acc61(86)=acc61(91)+acc61(90)+acc61(89)+acc61(88)+acc61(87)+acc61(4)+acc6&
      &1(86)
      acc61(86)=Qspvae1l4*acc61(86)
      acc61(87)=Qspvae2k1*acc61(48)
      acc61(88)=-Qspvae2k2*acc61(18)
      acc61(89)=Qspvae1k1*acc61(69)
      acc61(90)=-Qspvae1l3*acc61(46)
      acc61(91)=Qspvae2l3*acc61(43)
      acc61(92)=Qspvae1l4*acc61(31)
      acc61(87)=acc61(92)+acc61(91)+acc61(90)+acc61(89)+acc61(88)+acc61(10)+acc&
      &61(87)
      acc61(87)=Qspvak2e1*acc61(87)
      acc61(88)=Qspvak1e2*acc61(60)
      acc61(89)=-Qspvak2e2*acc61(12)
      acc61(90)=Qspvak1e1*acc61(67)
      acc61(91)=-Qspval3e1*acc61(65)
      acc61(92)=Qspval3e2*acc61(64)
      acc61(93)=Qspval4e1*acc61(24)
      acc61(88)=acc61(93)+acc61(92)+acc61(91)+acc61(90)+acc61(89)+acc61(40)+acc&
      &61(88)
      acc61(88)=Qspvae1k2*acc61(88)
      acc61(89)=Qspvae2k1*acc61(42)
      acc61(90)=Qspvae2k2*acc61(68)
      acc61(91)=Qspvae1k1*acc61(1)
      acc61(92)=Qspvae1l3*acc61(81)
      acc61(93)=Qspvae2l3*acc61(76)
      acc61(89)=acc61(93)+acc61(92)+acc61(91)+acc61(90)+acc61(14)+acc61(89)
      acc61(89)=Qspval4e1*acc61(89)
      acc61(90)=Qspvak1k2*acc61(26)
      acc61(91)=Qspvak1l4*acc61(19)
      acc61(92)=Qspvak2k1*acc61(33)
      acc61(93)=Qspval4k1*acc61(55)
      acc61(94)=Qspvak1e2*acc61(62)
      acc61(95)=Qspvae2k1*acc61(50)
      acc61(96)=Qspvak2e2*acc61(7)
      acc61(97)=Qspvae2k2*acc61(16)
      acc61(98)=Qspvae2k1*acc61(71)
      acc61(98)=acc61(45)+acc61(98)
      acc61(98)=Qspvak1e1*acc61(98)
      acc61(99)=Qspvak1e2*acc61(70)
      acc61(99)=acc61(47)+acc61(99)
      acc61(99)=Qspvae1k1*acc61(99)
      acc61(100)=Qspval3e1*acc61(72)
      acc61(101)=Qspvae1l3*acc61(73)
      acc61(102)=-Qspvae1l3*acc61(70)
      acc61(102)=acc61(57)+acc61(102)
      acc61(102)=Qspval3e2*acc61(102)
      acc61(103)=-Qspval3e1*acc61(71)
      acc61(103)=acc61(51)+acc61(103)
      acc61(103)=Qspvae2l3*acc61(103)
      brack=acc61(3)+acc61(83)+acc61(84)+acc61(85)+acc61(86)+acc61(87)+acc61(88&
      &)+acc61(89)+acc61(90)+acc61(91)+acc61(92)+acc61(93)+acc61(94)+acc61(95)+&
      &acc61(96)+acc61(97)+acc61(98)+acc61(99)+acc61(100)+acc61(101)+acc61(102)&
      &+acc61(103)
   end  function brack_1
!---#] function brack_1:
!---#[ numerator interfaces:
   !------#[ subroutine numerator_ninja:
   subroutine numerator_ninja(ncut, Q_ext, mu2_ext, numerator) &
   & bind(c, name="p0_gg_hhh_d61_0h0l1_ninja")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd61_0h0
      implicit none
      integer(c_int), intent(in) :: ncut
      complex(ki_nin), dimension(0:3), intent(in) :: Q_ext
      complex(ki_nin), intent(in) :: mu2_ext
      complex(ki_nin), intent(out) :: numerator
      complex(ki) :: d61
      ! The Q that goes into the diagram
      complex(ki), dimension(4) :: Q
      complex(ki) :: mu2
      real(ki), dimension(0:3) :: qshift
      qshift = k4
      Q(1:4)  =cmplx(real(+Q_ext(0:3)  -qshift(:),  ki_nin), aimag(+Q_ext(0:3))&
      &, ki)
      d61 = 0.0_ki
      d61 = (cond(epspow.eq.0,brack_1,Q,mu2))
      numerator = cmplx(real(d61, ki), aimag(d61), ki_nin)
   end subroutine numerator_ninja
   !------#] subroutine numerator_ninja:
!---#] numerator interfaces:
end module p0_gg_hhh_d61_0h0l1
