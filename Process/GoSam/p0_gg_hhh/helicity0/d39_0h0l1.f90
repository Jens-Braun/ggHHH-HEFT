module     p0_gg_hhh_d39_0h0l1
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d39_0h0l1 &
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
      use p0_gg_hhh_abbrevd39_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki) :: brack
      complex(ki) :: acc39(101)
      complex(ki) :: Qspvae1k1
      complex(ki) :: Qspvak1e1
      complex(ki) :: Qspvak2e2
      complex(ki) :: Qspvae2k2
      complex(ki) :: Qspval3e2
      complex(ki) :: Qspvae2l3
      complex(ki) :: Qspval4e2
      complex(ki) :: Qspvae2l4
      complex(ki) :: Qspvak2e1
      complex(ki) :: Qspvae1k2
      complex(ki) :: Qspval3e1
      complex(ki) :: Qspvae1l3
      complex(ki) :: QspQ
      complex(ki) :: Qspvak1k2
      complex(ki) :: Qspvak1l3
      complex(ki) :: Qspvak2l3
      complex(ki) :: Qspvae1l4
      complex(ki) :: Qspk2
      complex(ki) :: Qspvae1e2
      complex(ki) :: Qspvae2e1
      complex(ki) :: Qspvak2k1
      complex(ki) :: Qspval3k1
      complex(ki) :: Qspval3k2
      complex(ki) :: Qspval4e1
      Qspvae1k1 = dotproduct(Q,spvae1k1)
      Qspvak1e1 = dotproduct(Q,spvak1e1)
      Qspvak2e2 = dotproduct(Q,spvak2e2)
      Qspvae2k2 = dotproduct(Q,spvae2k2)
      Qspval3e2 = dotproduct(Q,spval3e2)
      Qspvae2l3 = dotproduct(Q,spvae2l3)
      Qspval4e2 = dotproduct(Q,spval4e2)
      Qspvae2l4 = dotproduct(Q,spvae2l4)
      Qspvak2e1 = dotproduct(Q,spvak2e1)
      Qspvae1k2 = dotproduct(Q,spvae1k2)
      Qspval3e1 = dotproduct(Q,spval3e1)
      Qspvae1l3 = dotproduct(Q,spvae1l3)
      QspQ = dotproduct(Q,Q)
      Qspvak1k2 = dotproduct(Q,spvak1k2)
      Qspvak1l3 = dotproduct(Q,spvak1l3)
      Qspvak2l3 = dotproduct(Q,spvak2l3)
      Qspvae1l4 = dotproduct(Q,spvae1l4)
      Qspk2 = dotproduct(Q,k2)
      Qspvae1e2 = dotproduct(Q,spvae1e2)
      Qspvae2e1 = dotproduct(Q,spvae2e1)
      Qspvak2k1 = dotproduct(Q,spvak2k1)
      Qspval3k1 = dotproduct(Q,spval3k1)
      Qspval3k2 = dotproduct(Q,spval3k2)
      Qspval4e1 = dotproduct(Q,spval4e1)
      acc39(1)=abb39(6)
      acc39(2)=abb39(7)
      acc39(3)=abb39(8)
      acc39(4)=abb39(9)
      acc39(5)=abb39(10)
      acc39(6)=abb39(11)
      acc39(7)=abb39(12)
      acc39(8)=abb39(13)
      acc39(9)=abb39(14)
      acc39(10)=abb39(15)
      acc39(11)=abb39(16)
      acc39(12)=abb39(17)
      acc39(13)=abb39(18)
      acc39(14)=abb39(19)
      acc39(15)=abb39(20)
      acc39(16)=abb39(21)
      acc39(17)=abb39(22)
      acc39(18)=abb39(23)
      acc39(19)=abb39(24)
      acc39(20)=abb39(25)
      acc39(21)=abb39(26)
      acc39(22)=abb39(27)
      acc39(23)=abb39(28)
      acc39(24)=abb39(29)
      acc39(25)=abb39(30)
      acc39(26)=abb39(31)
      acc39(27)=abb39(32)
      acc39(28)=abb39(33)
      acc39(29)=abb39(34)
      acc39(30)=abb39(36)
      acc39(31)=abb39(37)
      acc39(32)=abb39(38)
      acc39(33)=abb39(39)
      acc39(34)=abb39(40)
      acc39(35)=abb39(41)
      acc39(36)=abb39(42)
      acc39(37)=abb39(43)
      acc39(38)=abb39(44)
      acc39(39)=abb39(45)
      acc39(40)=abb39(46)
      acc39(41)=abb39(47)
      acc39(42)=abb39(48)
      acc39(43)=abb39(49)
      acc39(44)=abb39(50)
      acc39(45)=abb39(51)
      acc39(46)=abb39(52)
      acc39(47)=abb39(53)
      acc39(48)=abb39(54)
      acc39(49)=abb39(55)
      acc39(50)=abb39(56)
      acc39(51)=abb39(57)
      acc39(52)=abb39(58)
      acc39(53)=abb39(59)
      acc39(54)=abb39(60)
      acc39(55)=abb39(61)
      acc39(56)=abb39(62)
      acc39(57)=abb39(63)
      acc39(58)=abb39(64)
      acc39(59)=abb39(65)
      acc39(60)=abb39(66)
      acc39(61)=abb39(67)
      acc39(62)=abb39(70)
      acc39(63)=abb39(71)
      acc39(64)=abb39(72)
      acc39(65)=abb39(73)
      acc39(66)=abb39(78)
      acc39(67)=abb39(79)
      acc39(68)=abb39(80)
      acc39(69)=abb39(81)
      acc39(70)=abb39(82)
      acc39(71)=abb39(85)
      acc39(72)=abb39(86)
      acc39(73)=abb39(87)
      acc39(74)=abb39(88)
      acc39(75)=abb39(89)
      acc39(76)=abb39(90)
      acc39(77)=abb39(91)
      acc39(78)=abb39(92)
      acc39(79)=abb39(93)
      acc39(80)=abb39(95)
      acc39(81)=abb39(96)
      acc39(82)=acc39(38)*Qspvae1k1
      acc39(83)=acc39(32)*Qspvak1e1
      acc39(84)=Qspvak2e2*acc39(21)
      acc39(85)=Qspvae2k2*acc39(34)
      acc39(86)=Qspval3e2*acc39(60)
      acc39(87)=Qspvae2l3*acc39(57)
      acc39(88)=Qspval4e2*acc39(73)
      acc39(89)=Qspvae2l4*acc39(70)
      acc39(90)=Qspvak2e1*acc39(2)
      acc39(91)=Qspvae1k2*acc39(23)
      acc39(92)=Qspval3e1*acc39(44)
      acc39(93)=Qspvae1l3*acc39(53)
      acc39(94)=QspQ*acc39(16)
      acc39(82)=acc39(94)+acc39(93)+acc39(92)+acc39(91)+acc39(90)+acc39(89)+acc&
      &39(88)+acc39(87)+acc39(86)+acc39(85)+acc39(84)+acc39(83)+acc39(15)+acc39&
      &(82)
      acc39(82)=QspQ*acc39(82)
      acc39(83)=Qspvak1k2*acc39(43)
      acc39(84)=-Qspvak1l3*acc39(65)
      acc39(85)=Qspvak2l3*acc39(59)
      acc39(86)=Qspvae1l4*acc39(37)
      acc39(87)=Qspk2*acc39(18)
      acc39(88)=Qspvak2e2*acc39(41)
      acc39(89)=Qspval3e2*acc39(80)
      acc39(90)=Qspvae1l4*acc39(74)
      acc39(90)=acc39(62)+acc39(90)
      acc39(90)=Qspval4e2*acc39(90)
      acc39(91)=Qspvak2e2*acc39(9)
      acc39(91)=acc39(29)+acc39(91)
      acc39(91)=Qspvae1k2*acc39(91)
      acc39(92)=Qspval3e2*acc39(81)
      acc39(92)=acc39(49)+acc39(92)
      acc39(92)=Qspvae1l3*acc39(92)
      acc39(93)=QspQ*acc39(30)
      acc39(94)=QspQ*acc39(69)
      acc39(94)=acc39(63)+acc39(94)
      acc39(94)=Qspvae1e2*acc39(94)
      acc39(83)=acc39(94)+acc39(93)+acc39(92)+acc39(91)+acc39(90)+acc39(89)+acc&
      &39(88)+acc39(87)+acc39(86)+acc39(85)+acc39(84)+acc39(17)+acc39(83)
      acc39(83)=Qspvae2e1*acc39(83)
      acc39(84)=Qspvak2k1*acc39(33)
      acc39(85)=-Qspval3k1*acc39(72)
      acc39(86)=Qspval3k2*acc39(47)
      acc39(87)=Qspval4e1*acc39(75)
      acc39(88)=Qspk2*acc39(64)
      acc39(89)=Qspvae2k2*acc39(45)
      acc39(90)=Qspvae2l3*acc39(78)
      acc39(91)=Qspval4e1*acc39(74)
      acc39(91)=-acc39(67)+acc39(91)
      acc39(91)=Qspvae2l4*acc39(91)
      acc39(92)=Qspvae2k2*acc39(9)
      acc39(92)=acc39(22)+acc39(92)
      acc39(92)=Qspvak2e1*acc39(92)
      acc39(93)=Qspvae2l3*acc39(81)
      acc39(93)=acc39(5)+acc39(93)
      acc39(93)=Qspval3e1*acc39(93)
      acc39(94)=QspQ*acc39(12)
      acc39(84)=acc39(94)+acc39(93)+acc39(92)+acc39(91)+acc39(90)+acc39(89)+acc&
      &39(88)+acc39(87)+acc39(86)+acc39(85)+acc39(14)+acc39(84)
      acc39(84)=Qspvae1e2*acc39(84)
      acc39(85)=Qspvak1k2*acc39(6)
      acc39(86)=Qspk2*acc39(27)
      acc39(87)=Qspvae2k2*acc39(7)
      acc39(88)=Qspval3e2*acc39(51)
      acc39(89)=Qspval4e2*acc39(25)
      acc39(85)=acc39(89)+acc39(88)+acc39(87)+acc39(86)+acc39(8)+acc39(85)
      acc39(85)=Qspvak2e1*acc39(85)
      acc39(86)=Qspvak2k1*acc39(19)
      acc39(87)=Qspk2*acc39(13)
      acc39(88)=Qspvak2e2*acc39(56)
      acc39(89)=Qspvae2l3*acc39(52)
      acc39(90)=Qspvae2l4*acc39(50)
      acc39(86)=acc39(90)+acc39(89)+acc39(88)+acc39(87)+acc39(10)+acc39(86)
      acc39(86)=Qspvae1k2*acc39(86)
      acc39(87)=acc39(32)*Qspvak1l3
      acc39(88)=-Qspvak2l3*acc39(48)
      acc39(89)=Qspvak2e2*acc39(55)
      acc39(90)=Qspvae2l3*acc39(35)
      acc39(91)=Qspval4e2*acc39(26)
      acc39(87)=acc39(91)+acc39(90)+acc39(89)+acc39(88)+acc39(28)+acc39(87)
      acc39(87)=Qspval3e1*acc39(87)
      acc39(88)=acc39(38)*Qspval3k1
      acc39(89)=-Qspval3k2*acc39(54)
      acc39(90)=Qspvae2k2*acc39(58)
      acc39(91)=Qspval3e2*acc39(11)
      acc39(92)=Qspvae2l4*acc39(61)
      acc39(88)=acc39(92)+acc39(91)+acc39(90)+acc39(89)+acc39(39)+acc39(88)
      acc39(88)=Qspvae1l3*acc39(88)
      acc39(89)=Qspvak1e1*acc39(1)
      acc39(90)=Qspvae1k1*acc39(20)
      acc39(91)=Qspvak2l3*acc39(36)
      acc39(92)=Qspval3k2*acc39(42)
      acc39(93)=Qspval4e1*acc39(46)
      acc39(94)=Qspvae1l4*acc39(40)
      acc39(95)=Qspk2*acc39(4)
      acc39(96)=Qspvak2e2*acc39(31)
      acc39(97)=Qspvae2k2*acc39(24)
      acc39(98)=Qspval3e2*acc39(79)
      acc39(99)=Qspvae2l3*acc39(77)
      acc39(100)=Qspvae1l4*acc39(66)
      acc39(100)=acc39(71)+acc39(100)
      acc39(100)=Qspval4e2*acc39(100)
      acc39(101)=Qspval4e1*acc39(76)
      acc39(101)=acc39(68)+acc39(101)
      acc39(101)=Qspvae2l4*acc39(101)
      brack=acc39(3)+acc39(82)+acc39(83)+acc39(84)+acc39(85)+acc39(86)+acc39(87&
      &)+acc39(88)+acc39(89)+acc39(90)+acc39(91)+acc39(92)+acc39(93)+acc39(94)+&
      &acc39(95)+acc39(96)+acc39(97)+acc39(98)+acc39(99)+acc39(100)+acc39(101)
   end  function brack_1
!---#] function brack_1:
!---#[ numerator interfaces:
   !------#[ subroutine numerator_ninja:
   subroutine numerator_ninja(ncut, Q_ext, mu2_ext, numerator) &
   & bind(c, name="p0_gg_hhh_d39_0h0l1_ninja")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd39_0h0
      implicit none
      integer(c_int), intent(in) :: ncut
      complex(ki_nin), dimension(0:3), intent(in) :: Q_ext
      complex(ki_nin), intent(in) :: mu2_ext
      complex(ki_nin), intent(out) :: numerator
      complex(ki) :: d39
      ! The Q that goes into the diagram
      complex(ki), dimension(4) :: Q
      complex(ki) :: mu2
      real(ki), dimension(0:3) :: qshift
      qshift = k3+k4+k5
      Q(1:4)  =cmplx(real(+Q_ext(0:3)  -qshift(:),  ki_nin), aimag(+Q_ext(0:3))&
      &, ki)
      d39 = 0.0_ki
      d39 = (cond(epspow.eq.0,brack_1,Q,mu2))
      numerator = cmplx(real(d39, ki), aimag(d39), ki_nin)
   end subroutine numerator_ninja
   !------#] subroutine numerator_ninja:
!---#] numerator interfaces:
end module p0_gg_hhh_d39_0h0l1
