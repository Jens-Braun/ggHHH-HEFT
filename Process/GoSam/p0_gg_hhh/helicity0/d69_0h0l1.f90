module     p0_gg_hhh_d69_0h0l1
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d69_0h0l1 &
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
      use p0_gg_hhh_abbrevd69_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki) :: brack
      complex(ki) :: acc69(117)
      complex(ki) :: Qspvak2e2
      complex(ki) :: Qspvae2k2
      complex(ki) :: Qspval4e2
      complex(ki) :: Qspvae2l4
      complex(ki) :: Qspval3e2
      complex(ki) :: Qspvae2l3
      complex(ki) :: Qspval3e1
      complex(ki) :: Qspvae1l3
      complex(ki) :: Qspvak1e2
      complex(ki) :: Qspvae2k1
      complex(ki) :: Qspvak1e1
      complex(ki) :: Qspvae1k1
      complex(ki) :: Qspvak2e1
      complex(ki) :: Qspvae1k2
      complex(ki) :: Qspval4e1
      complex(ki) :: Qspvae1l4
      complex(ki) :: Qspvae1e2
      complex(ki) :: Qspvae2e1
      complex(ki) :: QspQ
      Qspvak2e2 = dotproduct(Q,spvak2e2)
      Qspvae2k2 = dotproduct(Q,spvae2k2)
      Qspval4e2 = dotproduct(Q,spval4e2)
      Qspvae2l4 = dotproduct(Q,spvae2l4)
      Qspval3e2 = dotproduct(Q,spval3e2)
      Qspvae2l3 = dotproduct(Q,spvae2l3)
      Qspval3e1 = dotproduct(Q,spval3e1)
      Qspvae1l3 = dotproduct(Q,spvae1l3)
      Qspvak1e2 = dotproduct(Q,spvak1e2)
      Qspvae2k1 = dotproduct(Q,spvae2k1)
      Qspvak1e1 = dotproduct(Q,spvak1e1)
      Qspvae1k1 = dotproduct(Q,spvae1k1)
      Qspvak2e1 = dotproduct(Q,spvak2e1)
      Qspvae1k2 = dotproduct(Q,spvae1k2)
      Qspval4e1 = dotproduct(Q,spval4e1)
      Qspvae1l4 = dotproduct(Q,spvae1l4)
      Qspvae1e2 = dotproduct(Q,spvae1e2)
      Qspvae2e1 = dotproduct(Q,spvae2e1)
      QspQ = dotproduct(Q,Q)
      acc69(1)=abb69(6)
      acc69(2)=abb69(7)
      acc69(3)=abb69(8)
      acc69(4)=abb69(9)
      acc69(5)=abb69(10)
      acc69(6)=abb69(11)
      acc69(7)=abb69(12)
      acc69(8)=abb69(13)
      acc69(9)=abb69(14)
      acc69(10)=abb69(15)
      acc69(11)=abb69(16)
      acc69(12)=abb69(17)
      acc69(13)=abb69(18)
      acc69(14)=abb69(19)
      acc69(15)=abb69(20)
      acc69(16)=abb69(21)
      acc69(17)=abb69(22)
      acc69(18)=abb69(23)
      acc69(19)=abb69(24)
      acc69(20)=abb69(25)
      acc69(21)=abb69(26)
      acc69(22)=abb69(27)
      acc69(23)=abb69(28)
      acc69(24)=abb69(29)
      acc69(25)=abb69(30)
      acc69(26)=abb69(31)
      acc69(27)=abb69(32)
      acc69(28)=abb69(33)
      acc69(29)=abb69(34)
      acc69(30)=abb69(35)
      acc69(31)=abb69(36)
      acc69(32)=abb69(37)
      acc69(33)=abb69(38)
      acc69(34)=abb69(39)
      acc69(35)=abb69(40)
      acc69(36)=abb69(41)
      acc69(37)=abb69(42)
      acc69(38)=abb69(43)
      acc69(39)=abb69(44)
      acc69(40)=abb69(45)
      acc69(41)=abb69(46)
      acc69(42)=abb69(47)
      acc69(43)=abb69(48)
      acc69(44)=abb69(49)
      acc69(45)=abb69(50)
      acc69(46)=abb69(51)
      acc69(47)=abb69(52)
      acc69(48)=abb69(53)
      acc69(49)=abb69(54)
      acc69(50)=abb69(55)
      acc69(51)=abb69(56)
      acc69(52)=abb69(57)
      acc69(53)=abb69(58)
      acc69(54)=abb69(59)
      acc69(55)=abb69(60)
      acc69(56)=abb69(61)
      acc69(57)=abb69(62)
      acc69(58)=abb69(63)
      acc69(59)=abb69(64)
      acc69(60)=abb69(66)
      acc69(61)=abb69(67)
      acc69(62)=abb69(69)
      acc69(63)=abb69(72)
      acc69(64)=abb69(73)
      acc69(65)=abb69(74)
      acc69(66)=abb69(76)
      acc69(67)=abb69(77)
      acc69(68)=abb69(78)
      acc69(69)=abb69(79)
      acc69(70)=abb69(81)
      acc69(71)=abb69(82)
      acc69(72)=abb69(83)
      acc69(73)=abb69(84)
      acc69(74)=abb69(85)
      acc69(75)=abb69(86)
      acc69(76)=abb69(87)
      acc69(77)=abb69(88)
      acc69(78)=abb69(89)
      acc69(79)=abb69(90)
      acc69(80)=abb69(91)
      acc69(81)=abb69(93)
      acc69(82)=abb69(95)
      acc69(83)=abb69(97)
      acc69(84)=abb69(100)
      acc69(85)=abb69(104)
      acc69(86)=abb69(106)
      acc69(87)=abb69(108)
      acc69(88)=abb69(110)
      acc69(89)=abb69(112)
      acc69(90)=abb69(113)
      acc69(91)=abb69(116)
      acc69(92)=abb69(117)
      acc69(93)=abb69(120)
      acc69(94)=abb69(121)
      acc69(95)=abb69(122)
      acc69(96)=abb69(123)
      acc69(97)=abb69(125)
      acc69(98)=abb69(129)
      acc69(99)=Qspvak2e2*acc69(16)
      acc69(100)=Qspvae2k2*acc69(56)
      acc69(101)=Qspval4e2*acc69(88)
      acc69(102)=Qspvae2l4*acc69(86)
      acc69(103)=Qspval3e2*acc69(95)
      acc69(104)=Qspvae2l3*acc69(92)
      acc69(105)=Qspval3e1*acc69(57)
      acc69(106)=Qspvae1l3*acc69(89)
      acc69(107)=Qspvak1e2*acc69(78)
      acc69(108)=Qspvae2k1*acc69(41)
      acc69(109)=Qspvak1e1*acc69(22)
      acc69(110)=Qspvae1k1*acc69(31)
      acc69(111)=Qspvak2e1*acc69(44)
      acc69(112)=Qspvae1k2*acc69(62)
      acc69(113)=Qspval4e1*acc69(21)
      acc69(114)=Qspvae1l4*acc69(19)
      acc69(115)=Qspvae1e2*acc69(64)
      acc69(116)=Qspvae1e2*acc69(85)
      acc69(116)=acc69(68)+acc69(116)
      acc69(116)=Qspvae2e1*acc69(116)
      acc69(117)=QspQ*acc69(45)
      acc69(99)=acc69(117)+acc69(116)+acc69(115)+acc69(114)+acc69(113)+acc69(11&
      &2)+acc69(111)+acc69(110)+acc69(109)+acc69(108)+acc69(107)+acc69(106)+acc&
      &69(105)+acc69(104)+acc69(103)+acc69(102)+acc69(101)+acc69(100)+acc69(15)&
      &+acc69(99)
      acc69(99)=QspQ*acc69(99)
      acc69(100)=-Qspvak2e2*acc69(71)
      acc69(101)=Qspval4e2*acc69(90)
      acc69(102)=Qspval3e2*acc69(96)
      acc69(103)=Qspval3e1*acc69(98)
      acc69(104)=Qspvak1e2*acc69(46)
      acc69(105)=Qspvak1e1*acc69(40)
      acc69(106)=Qspvak2e1*acc69(12)
      acc69(107)=Qspval4e1*acc69(43)
      acc69(100)=acc69(107)+acc69(106)+acc69(105)+acc69(104)+acc69(103)+acc69(1&
      &02)+acc69(101)+acc69(9)+acc69(100)
      acc69(100)=Qspvae1l4*acc69(100)
      acc69(101)=-Qspvae2k2*acc69(34)
      acc69(102)=Qspvae2l4*acc69(27)
      acc69(103)=Qspvae2l3*acc69(93)
      acc69(104)=Qspvae1l3*acc69(97)
      acc69(105)=Qspvae2k1*acc69(33)
      acc69(106)=Qspvae1k1*acc69(53)
      acc69(107)=Qspvae1k2*acc69(23)
      acc69(101)=acc69(107)+acc69(106)+acc69(105)+acc69(104)+acc69(103)+acc69(1&
      &02)+acc69(6)+acc69(101)
      acc69(101)=Qspval4e1*acc69(101)
      acc69(102)=Qspvae2k2*acc69(10)
      acc69(103)=-Qspvae2l4*acc69(75)
      acc69(104)=Qspvae2l3*acc69(65)
      acc69(105)=Qspvae1l3*acc69(59)
      acc69(106)=Qspvae2k1*acc69(3)
      acc69(107)=Qspvae1k1*acc69(42)
      acc69(102)=acc69(107)+acc69(106)+acc69(105)+acc69(104)+acc69(103)+acc69(7&
      &)+acc69(102)
      acc69(102)=Qspvak2e1*acc69(102)
      acc69(103)=Qspvak2e2*acc69(67)
      acc69(104)=-Qspval4e2*acc69(39)
      acc69(105)=Qspval3e2*acc69(70)
      acc69(106)=Qspval3e1*acc69(38)
      acc69(107)=Qspvak1e2*acc69(35)
      acc69(108)=Qspvak1e1*acc69(49)
      acc69(103)=acc69(108)+acc69(107)+acc69(106)+acc69(105)+acc69(104)+acc69(1&
      &1)+acc69(103)
      acc69(103)=Qspvae1k2*acc69(103)
      acc69(104)=Qspvae2k2*acc69(58)
      acc69(105)=Qspvae2l4*acc69(29)
      acc69(106)=Qspvae2l3*acc69(50)
      acc69(107)=Qspvae1l3*acc69(55)
      acc69(108)=Qspvae2k1*acc69(32)
      acc69(104)=acc69(108)+acc69(107)+acc69(106)+acc69(105)+acc69(18)+acc69(10&
      &4)
      acc69(104)=Qspvak1e1*acc69(104)
      acc69(105)=Qspvak2e2*acc69(13)
      acc69(106)=Qspval4e2*acc69(51)
      acc69(107)=Qspval3e2*acc69(54)
      acc69(108)=Qspval3e1*acc69(25)
      acc69(109)=Qspvak1e2*acc69(14)
      acc69(105)=acc69(109)+acc69(108)+acc69(107)+acc69(106)+acc69(5)+acc69(105)
      acc69(105)=Qspvae1k1*acc69(105)
      acc69(106)=-Qspval3e2*acc69(63)
      acc69(106)=acc69(30)+acc69(106)
      acc69(106)=Qspvae1l3*acc69(106)
      acc69(107)=Qspvak1e2*acc69(63)
      acc69(107)=acc69(36)+acc69(107)
      acc69(107)=Qspvae1k1*acc69(107)
      acc69(108)=-Qspvak2e2*acc69(77)
      acc69(108)=acc69(66)+acc69(108)
      acc69(108)=Qspvae1k2*acc69(108)
      acc69(109)=-Qspval4e2*acc69(63)
      acc69(109)=acc69(73)+acc69(109)
      acc69(109)=Qspvae1l4*acc69(109)
      acc69(110)=Qspvae1e2*acc69(83)
      acc69(106)=acc69(110)+acc69(109)+acc69(108)+acc69(107)+acc69(4)+acc69(106)
      acc69(106)=Qspvae2e1*acc69(106)
      acc69(107)=Qspvae2k2*acc69(82)
      acc69(108)=Qspvae2l4*acc69(79)
      acc69(109)=Qspvae2l3*acc69(80)
      acc69(110)=Qspvae1l3*acc69(81)
      acc69(107)=acc69(110)+acc69(109)+acc69(108)+acc69(61)+acc69(107)
      acc69(107)=Qspvak1e2*acc69(107)
      acc69(108)=Qspvak2e2*acc69(76)
      acc69(109)=Qspval4e2*acc69(47)
      acc69(110)=Qspval3e2*acc69(52)
      acc69(111)=Qspval3e1*acc69(72)
      acc69(108)=acc69(111)+acc69(110)+acc69(109)+acc69(28)+acc69(108)
      acc69(108)=Qspvae2k1*acc69(108)
      acc69(109)=-Qspvae2l3*acc69(63)
      acc69(109)=acc69(74)+acc69(109)
      acc69(109)=Qspval3e1*acc69(109)
      acc69(110)=Qspvae2k1*acc69(63)
      acc69(110)=acc69(1)+acc69(110)
      acc69(110)=Qspvak1e1*acc69(110)
      acc69(111)=-Qspvae2k2*acc69(77)
      acc69(111)=acc69(24)+acc69(111)
      acc69(111)=Qspvak2e1*acc69(111)
      acc69(112)=-Qspvae2l4*acc69(63)
      acc69(112)=acc69(26)+acc69(112)
      acc69(112)=Qspval4e1*acc69(112)
      acc69(109)=acc69(112)+acc69(111)+acc69(110)+acc69(20)+acc69(109)
      acc69(109)=Qspvae1e2*acc69(109)
      acc69(110)=Qspvak2e2*acc69(8)
      acc69(111)=Qspvae2k2*acc69(17)
      acc69(112)=Qspval4e2*acc69(87)
      acc69(113)=Qspvae2l4*acc69(60)
      acc69(114)=Qspval3e2*acc69(94)
      acc69(115)=Qspvae2l3*acc69(91)
      acc69(116)=Qspvae2l3*acc69(84)
      acc69(116)=acc69(37)+acc69(116)
      acc69(116)=Qspval3e1*acc69(116)
      acc69(117)=Qspval3e2*acc69(69)
      acc69(117)=acc69(48)+acc69(117)
      acc69(117)=Qspvae1l3*acc69(117)
      brack=acc69(2)+acc69(99)+acc69(100)+acc69(101)+acc69(102)+acc69(103)+acc6&
      &9(104)+acc69(105)+acc69(106)+acc69(107)+acc69(108)+acc69(109)+acc69(110)&
      &+acc69(111)+acc69(112)+acc69(113)+acc69(114)+acc69(115)+acc69(116)+acc69&
      &(117)
   end  function brack_1
!---#] function brack_1:
!---#[ numerator interfaces:
   !------#[ subroutine numerator_ninja:
   subroutine numerator_ninja(ncut, Q_ext, mu2_ext, numerator) &
   & bind(c, name="p0_gg_hhh_d69_0h0l1_ninja")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd69_0h0
      implicit none
      integer(c_int), intent(in) :: ncut
      complex(ki_nin), dimension(0:3), intent(in) :: Q_ext
      complex(ki_nin), intent(in) :: mu2_ext
      complex(ki_nin), intent(out) :: numerator
      complex(ki) :: d69
      ! The Q that goes into the diagram
      complex(ki), dimension(4) :: Q
      complex(ki) :: mu2
      real(ki), dimension(0:3) :: qshift
      qshift = k3+k5
      Q(1:4)  =cmplx(real(+Q_ext(0:3)  -qshift(:),  ki_nin), aimag(+Q_ext(0:3))&
      &, ki)
      d69 = 0.0_ki
      d69 = (cond(epspow.eq.0,brack_1,Q,mu2))
      numerator = cmplx(real(d69, ki), aimag(d69), ki_nin)
   end subroutine numerator_ninja
   !------#] subroutine numerator_ninja:
!---#] numerator interfaces:
end module p0_gg_hhh_d69_0h0l1
