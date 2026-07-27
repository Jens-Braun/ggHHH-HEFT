module     p0_gg_hhh_d65_0h0l1
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d65_0h0l1 &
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
      use p0_gg_hhh_abbrevd65_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki) :: brack
      complex(ki) :: acc65(126)
      complex(ki) :: Qspvak1e2
      complex(ki) :: Qspvae2k1
      complex(ki) :: Qspvak2e2
      complex(ki) :: Qspvae2k2
      complex(ki) :: Qspval3e2
      complex(ki) :: Qspvae2l3
      complex(ki) :: Qspval4e1
      complex(ki) :: Qspvae1l4
      complex(ki) :: Qspvak1e1
      complex(ki) :: Qspvae1k1
      complex(ki) :: Qspvak2e1
      complex(ki) :: Qspvae1k2
      complex(ki) :: Qspval3e1
      complex(ki) :: Qspvae1l3
      complex(ki) :: Qspvae1e2
      complex(ki) :: Qspvae2e1
      complex(ki) :: QspQ
      complex(ki) :: Qspvak2k1
      complex(ki) :: Qspval3k1
      complex(ki) :: Qspval4k1
      complex(ki) :: Qspk1
      complex(ki) :: Qspvak1k2
      complex(ki) :: Qspvak1l3
      complex(ki) :: Qspvak1l4
      Qspvak1e2 = dotproduct(Q,spvak1e2)
      Qspvae2k1 = dotproduct(Q,spvae2k1)
      Qspvak2e2 = dotproduct(Q,spvak2e2)
      Qspvae2k2 = dotproduct(Q,spvae2k2)
      Qspval3e2 = dotproduct(Q,spval3e2)
      Qspvae2l3 = dotproduct(Q,spvae2l3)
      Qspval4e1 = dotproduct(Q,spval4e1)
      Qspvae1l4 = dotproduct(Q,spvae1l4)
      Qspvak1e1 = dotproduct(Q,spvak1e1)
      Qspvae1k1 = dotproduct(Q,spvae1k1)
      Qspvak2e1 = dotproduct(Q,spvak2e1)
      Qspvae1k2 = dotproduct(Q,spvae1k2)
      Qspval3e1 = dotproduct(Q,spval3e1)
      Qspvae1l3 = dotproduct(Q,spvae1l3)
      Qspvae1e2 = dotproduct(Q,spvae1e2)
      Qspvae2e1 = dotproduct(Q,spvae2e1)
      QspQ = dotproduct(Q,Q)
      Qspvak2k1 = dotproduct(Q,spvak2k1)
      Qspval3k1 = dotproduct(Q,spval3k1)
      Qspval4k1 = dotproduct(Q,spval4k1)
      Qspk1 = dotproduct(Q,k1)
      Qspvak1k2 = dotproduct(Q,spvak1k2)
      Qspvak1l3 = dotproduct(Q,spvak1l3)
      Qspvak1l4 = dotproduct(Q,spvak1l4)
      acc65(1)=abb65(6)
      acc65(2)=abb65(7)
      acc65(3)=abb65(8)
      acc65(4)=abb65(9)
      acc65(5)=abb65(10)
      acc65(6)=abb65(11)
      acc65(7)=abb65(12)
      acc65(8)=abb65(13)
      acc65(9)=abb65(14)
      acc65(10)=abb65(15)
      acc65(11)=abb65(16)
      acc65(12)=abb65(17)
      acc65(13)=abb65(18)
      acc65(14)=abb65(19)
      acc65(15)=abb65(20)
      acc65(16)=abb65(21)
      acc65(17)=abb65(22)
      acc65(18)=abb65(23)
      acc65(19)=abb65(24)
      acc65(20)=abb65(25)
      acc65(21)=abb65(26)
      acc65(22)=abb65(27)
      acc65(23)=abb65(28)
      acc65(24)=abb65(29)
      acc65(25)=abb65(30)
      acc65(26)=abb65(31)
      acc65(27)=abb65(32)
      acc65(28)=abb65(33)
      acc65(29)=abb65(34)
      acc65(30)=abb65(35)
      acc65(31)=abb65(36)
      acc65(32)=abb65(37)
      acc65(33)=abb65(38)
      acc65(34)=abb65(39)
      acc65(35)=abb65(40)
      acc65(36)=abb65(41)
      acc65(37)=abb65(42)
      acc65(38)=abb65(43)
      acc65(39)=abb65(44)
      acc65(40)=abb65(45)
      acc65(41)=abb65(46)
      acc65(42)=abb65(47)
      acc65(43)=abb65(48)
      acc65(44)=abb65(49)
      acc65(45)=abb65(50)
      acc65(46)=abb65(51)
      acc65(47)=abb65(52)
      acc65(48)=abb65(53)
      acc65(49)=abb65(54)
      acc65(50)=abb65(55)
      acc65(51)=abb65(56)
      acc65(52)=abb65(57)
      acc65(53)=abb65(58)
      acc65(54)=abb65(59)
      acc65(55)=abb65(60)
      acc65(56)=abb65(61)
      acc65(57)=abb65(62)
      acc65(58)=abb65(63)
      acc65(59)=abb65(64)
      acc65(60)=abb65(65)
      acc65(61)=abb65(67)
      acc65(62)=abb65(71)
      acc65(63)=abb65(72)
      acc65(64)=abb65(75)
      acc65(65)=abb65(79)
      acc65(66)=abb65(80)
      acc65(67)=abb65(81)
      acc65(68)=abb65(84)
      acc65(69)=abb65(85)
      acc65(70)=abb65(96)
      acc65(71)=abb65(98)
      acc65(72)=abb65(99)
      acc65(73)=abb65(100)
      acc65(74)=abb65(101)
      acc65(75)=abb65(105)
      acc65(76)=abb65(106)
      acc65(77)=abb65(108)
      acc65(78)=abb65(112)
      acc65(79)=abb65(114)
      acc65(80)=abb65(117)
      acc65(81)=abb65(118)
      acc65(82)=abb65(120)
      acc65(83)=abb65(122)
      acc65(84)=abb65(124)
      acc65(85)=abb65(125)
      acc65(86)=abb65(126)
      acc65(87)=abb65(127)
      acc65(88)=abb65(130)
      acc65(89)=abb65(131)
      acc65(90)=abb65(133)
      acc65(91)=abb65(134)
      acc65(92)=abb65(141)
      acc65(93)=abb65(142)
      acc65(94)=abb65(145)
      acc65(95)=abb65(146)
      acc65(96)=abb65(147)
      acc65(97)=abb65(151)
      acc65(98)=abb65(152)
      acc65(99)=abb65(155)
      acc65(100)=abb65(156)
      acc65(101)=abb65(157)
      acc65(102)=abb65(159)
      acc65(103)=Qspvak1e2*acc65(44)
      acc65(104)=Qspvae2k1*acc65(45)
      acc65(105)=Qspvak2e2*acc65(67)
      acc65(106)=Qspvae2k2*acc65(50)
      acc65(107)=Qspval3e2*acc65(5)
      acc65(108)=Qspvae2l3*acc65(73)
      acc65(109)=Qspval4e1*acc65(74)
      acc65(110)=Qspvae1l4*acc65(82)
      acc65(111)=Qspvak1e1*acc65(15)
      acc65(112)=Qspvae1k1*acc65(64)
      acc65(113)=Qspvak2e1*acc65(29)
      acc65(114)=Qspvae1k2*acc65(41)
      acc65(115)=Qspval3e1*acc65(27)
      acc65(116)=Qspvae1l3*acc65(78)
      acc65(117)=Qspvae1e2*acc65(81)
      acc65(118)=Qspvae1e2*acc65(89)
      acc65(118)=acc65(90)+acc65(118)
      acc65(118)=Qspvae2e1*acc65(118)
      acc65(119)=QspQ*acc65(85)
      acc65(103)=acc65(119)+acc65(118)+acc65(117)+acc65(116)+acc65(115)+acc65(1&
      &14)+acc65(113)+acc65(112)+acc65(111)+acc65(110)+acc65(109)+acc65(108)+ac&
      &c65(107)+acc65(106)+acc65(105)+acc65(104)+acc65(46)+acc65(103)
      acc65(103)=QspQ*acc65(103)
      acc65(104)=Qspvak2k1*acc65(53)
      acc65(105)=Qspval3k1*acc65(23)
      acc65(106)=Qspval4k1*acc65(34)
      acc65(107)=Qspk1*acc65(9)
      acc65(108)=Qspvak2e2*acc65(68)
      acc65(109)=Qspval3e2*acc65(75)
      acc65(110)=Qspvak1e2*acc65(87)
      acc65(110)=acc65(14)+acc65(110)
      acc65(110)=Qspvae1k1*acc65(110)
      acc65(111)=-Qspvak2e2*acc65(83)
      acc65(111)=acc65(71)+acc65(111)
      acc65(111)=Qspvae1k2*acc65(111)
      acc65(112)=-Qspval3e2*acc65(87)
      acc65(112)=acc65(77)+acc65(112)
      acc65(112)=Qspvae1l3*acc65(112)
      acc65(113)=Qspvae1e2*acc65(88)
      acc65(104)=acc65(113)+acc65(112)+acc65(111)+acc65(110)+acc65(109)+acc65(1&
      &08)+acc65(107)+acc65(106)+acc65(105)+acc65(3)+acc65(104)
      acc65(104)=Qspvae2e1*acc65(104)
      acc65(105)=Qspvak1k2*acc65(49)
      acc65(106)=Qspvak1l3*acc65(56)
      acc65(107)=-Qspvak1l4*acc65(91)
      acc65(108)=Qspk1*acc65(37)
      acc65(109)=Qspvae2k2*acc65(76)
      acc65(110)=Qspvae2l3*acc65(94)
      acc65(111)=Qspvae2k1*acc65(87)
      acc65(111)=acc65(11)+acc65(111)
      acc65(111)=Qspvak1e1*acc65(111)
      acc65(112)=-Qspvae2k2*acc65(83)
      acc65(112)=acc65(31)+acc65(112)
      acc65(112)=Qspvak2e1*acc65(112)
      acc65(113)=-Qspvae2l3*acc65(87)
      acc65(113)=acc65(13)+acc65(113)
      acc65(113)=Qspval3e1*acc65(113)
      acc65(105)=acc65(113)+acc65(112)+acc65(111)+acc65(110)+acc65(109)+acc65(1&
      &08)+acc65(107)+acc65(106)+acc65(26)+acc65(105)
      acc65(105)=Qspvae1e2*acc65(105)
      acc65(106)=Qspvak1e2*acc65(80)
      acc65(107)=Qspvak2e2*acc65(101)
      acc65(108)=Qspval3e2*acc65(97)
      acc65(109)=Qspval4e1*acc65(79)
      acc65(110)=Qspvak1e1*acc65(39)
      acc65(111)=Qspvak2e1*acc65(35)
      acc65(112)=Qspval3e1*acc65(98)
      acc65(106)=acc65(112)+acc65(111)+acc65(110)+acc65(109)+acc65(108)+acc65(1&
      &07)+acc65(6)+acc65(106)
      acc65(106)=Qspvae1l3*acc65(106)
      acc65(107)=Qspvae2k1*acc65(58)
      acc65(108)=Qspvae2k2*acc65(100)
      acc65(109)=Qspvae2l3*acc65(72)
      acc65(110)=Qspvae1l4*acc65(24)
      acc65(111)=Qspvae1k1*acc65(52)
      acc65(112)=Qspvae1k2*acc65(84)
      acc65(107)=acc65(112)+acc65(111)+acc65(110)+acc65(109)+acc65(108)+acc65(1&
      &6)+acc65(107)
      acc65(107)=Qspval3e1*acc65(107)
      acc65(108)=Qspvae2k1*acc65(28)
      acc65(109)=Qspvae2k2*acc65(42)
      acc65(110)=Qspvae2l3*acc65(33)
      acc65(111)=Qspvae1l4*acc65(32)
      acc65(112)=Qspvae1k1*acc65(25)
      acc65(108)=acc65(112)+acc65(111)+acc65(110)+acc65(109)+acc65(7)+acc65(108)
      acc65(108)=Qspvak2e1*acc65(108)
      acc65(109)=Qspvak1e2*acc65(61)
      acc65(110)=Qspvak2e2*acc65(51)
      acc65(111)=-Qspval3e2*acc65(102)
      acc65(112)=Qspval4e1*acc65(66)
      acc65(113)=Qspvak1e1*acc65(36)
      acc65(109)=acc65(113)+acc65(112)+acc65(111)+acc65(110)+acc65(8)+acc65(109)
      acc65(109)=Qspvae1k2*acc65(109)
      acc65(110)=Qspvak1e2*acc65(65)
      acc65(111)=-Qspvak2e2*acc65(92)
      acc65(112)=Qspval3e2*acc65(86)
      acc65(113)=Qspval4e1*acc65(70)
      acc65(110)=acc65(113)+acc65(112)+acc65(111)+acc65(69)+acc65(110)
      acc65(110)=Qspvae1l4*acc65(110)
      acc65(111)=Qspvae2k1*acc65(21)
      acc65(112)=Qspvae2k2*acc65(48)
      acc65(113)=Qspvae2l3*acc65(38)
      acc65(114)=Qspvae1l4*acc65(17)
      acc65(111)=acc65(114)+acc65(113)+acc65(112)+acc65(10)+acc65(111)
      acc65(111)=Qspvak1e1*acc65(111)
      acc65(112)=Qspvak1e2*acc65(63)
      acc65(113)=Qspvak2e2*acc65(54)
      acc65(114)=Qspval3e2*acc65(47)
      acc65(115)=Qspval4e1*acc65(20)
      acc65(112)=acc65(115)+acc65(114)+acc65(113)+acc65(40)+acc65(112)
      acc65(112)=Qspvae1k1*acc65(112)
      acc65(113)=Qspvae2k1*acc65(57)
      acc65(114)=Qspvae2k2*acc65(99)
      acc65(115)=Qspvae2l3*acc65(95)
      acc65(113)=acc65(115)+acc65(114)+acc65(60)+acc65(113)
      acc65(113)=Qspval4e1*acc65(113)
      acc65(114)=Qspvak1k2*acc65(18)
      acc65(115)=Qspvak1l3*acc65(43)
      acc65(116)=Qspvak1l4*acc65(62)
      acc65(117)=Qspvak2k1*acc65(1)
      acc65(118)=Qspval3k1*acc65(19)
      acc65(119)=Qspval4k1*acc65(55)
      acc65(120)=Qspk1*acc65(4)
      acc65(121)=Qspvak1e2*acc65(59)
      acc65(122)=Qspvae2k1*acc65(30)
      acc65(123)=Qspvak2e2*acc65(22)
      acc65(124)=Qspvae2k2*acc65(12)
      acc65(125)=Qspval3e2*acc65(96)
      acc65(126)=Qspvae2l3*acc65(93)
      brack=acc65(2)+acc65(103)+acc65(104)+acc65(105)+acc65(106)+acc65(107)+acc&
      &65(108)+acc65(109)+acc65(110)+acc65(111)+acc65(112)+acc65(113)+acc65(114&
      &)+acc65(115)+acc65(116)+acc65(117)+acc65(118)+acc65(119)+acc65(120)+acc6&
      &5(121)+acc65(122)+acc65(123)+acc65(124)+acc65(125)+acc65(126)
   end  function brack_1
!---#] function brack_1:
!---#[ numerator interfaces:
   !------#[ subroutine numerator_ninja:
   subroutine numerator_ninja(ncut, Q_ext, mu2_ext, numerator) &
   & bind(c, name="p0_gg_hhh_d65_0h0l1_ninja")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd65_0h0
      implicit none
      integer(c_int), intent(in) :: ncut
      complex(ki_nin), dimension(0:3), intent(in) :: Q_ext
      complex(ki_nin), intent(in) :: mu2_ext
      complex(ki_nin), intent(out) :: numerator
      complex(ki) :: d65
      ! The Q that goes into the diagram
      complex(ki), dimension(4) :: Q
      complex(ki) :: mu2
      real(ki), dimension(0:3) :: qshift
      qshift = -k2+k5
      Q(1:4)  =cmplx(real(-Q_ext(0:3)  -qshift(:),  ki_nin), aimag(-Q_ext(0:3))&
      &, ki)
      d65 = 0.0_ki
      d65 = (cond(epspow.eq.0,brack_1,Q,mu2))
      numerator = cmplx(real(d65, ki), aimag(d65), ki_nin)
   end subroutine numerator_ninja
   !------#] subroutine numerator_ninja:
!---#] numerator interfaces:
end module p0_gg_hhh_d65_0h0l1
