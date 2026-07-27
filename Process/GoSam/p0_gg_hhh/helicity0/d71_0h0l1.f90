module     p0_gg_hhh_d71_0h0l1
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d71_0h0l1 &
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
      use p0_gg_hhh_abbrevd71_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki) :: brack
      complex(ki) :: acc71(126)
      complex(ki) :: Qspvak1e2
      complex(ki) :: Qspvae2k1
      complex(ki) :: Qspvak2e2
      complex(ki) :: Qspvae2k2
      complex(ki) :: Qspval4e2
      complex(ki) :: Qspvae2l4
      complex(ki) :: Qspval3e1
      complex(ki) :: Qspvae1l3
      complex(ki) :: Qspvak1e1
      complex(ki) :: Qspvae1k1
      complex(ki) :: Qspvak2e1
      complex(ki) :: Qspvae1k2
      complex(ki) :: Qspval4e1
      complex(ki) :: Qspvae1l4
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
      Qspval4e2 = dotproduct(Q,spval4e2)
      Qspvae2l4 = dotproduct(Q,spvae2l4)
      Qspval3e1 = dotproduct(Q,spval3e1)
      Qspvae1l3 = dotproduct(Q,spvae1l3)
      Qspvak1e1 = dotproduct(Q,spvak1e1)
      Qspvae1k1 = dotproduct(Q,spvae1k1)
      Qspvak2e1 = dotproduct(Q,spvak2e1)
      Qspvae1k2 = dotproduct(Q,spvae1k2)
      Qspval4e1 = dotproduct(Q,spval4e1)
      Qspvae1l4 = dotproduct(Q,spvae1l4)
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
      acc71(1)=abb71(6)
      acc71(2)=abb71(7)
      acc71(3)=abb71(8)
      acc71(4)=abb71(9)
      acc71(5)=abb71(10)
      acc71(6)=abb71(11)
      acc71(7)=abb71(12)
      acc71(8)=abb71(13)
      acc71(9)=abb71(14)
      acc71(10)=abb71(15)
      acc71(11)=abb71(16)
      acc71(12)=abb71(17)
      acc71(13)=abb71(18)
      acc71(14)=abb71(19)
      acc71(15)=abb71(20)
      acc71(16)=abb71(21)
      acc71(17)=abb71(22)
      acc71(18)=abb71(23)
      acc71(19)=abb71(24)
      acc71(20)=abb71(25)
      acc71(21)=abb71(26)
      acc71(22)=abb71(27)
      acc71(23)=abb71(28)
      acc71(24)=abb71(29)
      acc71(25)=abb71(30)
      acc71(26)=abb71(31)
      acc71(27)=abb71(32)
      acc71(28)=abb71(33)
      acc71(29)=abb71(34)
      acc71(30)=abb71(35)
      acc71(31)=abb71(36)
      acc71(32)=abb71(37)
      acc71(33)=abb71(38)
      acc71(34)=abb71(39)
      acc71(35)=abb71(40)
      acc71(36)=abb71(41)
      acc71(37)=abb71(42)
      acc71(38)=abb71(43)
      acc71(39)=abb71(44)
      acc71(40)=abb71(45)
      acc71(41)=abb71(46)
      acc71(42)=abb71(47)
      acc71(43)=abb71(48)
      acc71(44)=abb71(49)
      acc71(45)=abb71(50)
      acc71(46)=abb71(51)
      acc71(47)=abb71(52)
      acc71(48)=abb71(53)
      acc71(49)=abb71(54)
      acc71(50)=abb71(55)
      acc71(51)=abb71(56)
      acc71(52)=abb71(57)
      acc71(53)=abb71(58)
      acc71(54)=abb71(59)
      acc71(55)=abb71(60)
      acc71(56)=abb71(61)
      acc71(57)=abb71(62)
      acc71(58)=abb71(63)
      acc71(59)=abb71(64)
      acc71(60)=abb71(65)
      acc71(61)=abb71(66)
      acc71(62)=abb71(67)
      acc71(63)=abb71(68)
      acc71(64)=abb71(71)
      acc71(65)=abb71(75)
      acc71(66)=abb71(79)
      acc71(67)=abb71(80)
      acc71(68)=abb71(81)
      acc71(69)=abb71(84)
      acc71(70)=abb71(85)
      acc71(71)=abb71(87)
      acc71(72)=abb71(91)
      acc71(73)=abb71(96)
      acc71(74)=abb71(98)
      acc71(75)=abb71(100)
      acc71(76)=abb71(105)
      acc71(77)=abb71(106)
      acc71(78)=abb71(108)
      acc71(79)=abb71(112)
      acc71(80)=abb71(118)
      acc71(81)=abb71(120)
      acc71(82)=abb71(122)
      acc71(83)=abb71(125)
      acc71(84)=abb71(127)
      acc71(85)=abb71(130)
      acc71(86)=abb71(131)
      acc71(87)=abb71(133)
      acc71(88)=abb71(134)
      acc71(89)=abb71(136)
      acc71(90)=abb71(138)
      acc71(91)=abb71(139)
      acc71(92)=abb71(142)
      acc71(93)=abb71(143)
      acc71(94)=abb71(146)
      acc71(95)=abb71(147)
      acc71(96)=abb71(150)
      acc71(97)=abb71(152)
      acc71(98)=abb71(153)
      acc71(99)=abb71(155)
      acc71(100)=abb71(156)
      acc71(101)=abb71(157)
      acc71(102)=abb71(159)
      acc71(103)=Qspvak1e2*acc71(44)
      acc71(104)=Qspvae2k1*acc71(45)
      acc71(105)=Qspvak2e2*acc71(68)
      acc71(106)=Qspvae2k2*acc71(50)
      acc71(107)=Qspval4e2*acc71(5)
      acc71(108)=Qspvae2l4*acc71(75)
      acc71(109)=Qspval3e1*acc71(60)
      acc71(110)=Qspvae1l3*acc71(79)
      acc71(111)=Qspvak1e1*acc71(15)
      acc71(112)=Qspvae1k1*acc71(65)
      acc71(113)=Qspvak2e1*acc71(25)
      acc71(114)=Qspvae1k2*acc71(36)
      acc71(115)=Qspval4e1*acc71(27)
      acc71(116)=Qspvae1l4*acc71(93)
      acc71(117)=Qspvae1e2*acc71(80)
      acc71(118)=Qspvae1e2*acc71(86)
      acc71(118)=acc71(87)+acc71(118)
      acc71(118)=Qspvae2e1*acc71(118)
      acc71(119)=QspQ*acc71(83)
      acc71(103)=acc71(119)+acc71(118)+acc71(117)+acc71(116)+acc71(115)+acc71(1&
      &14)+acc71(113)+acc71(112)+acc71(111)+acc71(110)+acc71(109)+acc71(108)+ac&
      &c71(107)+acc71(106)+acc71(105)+acc71(104)+acc71(46)+acc71(103)
      acc71(103)=QspQ*acc71(103)
      acc71(104)=Qspvak2k1*acc71(53)
      acc71(105)=Qspval3k1*acc71(24)
      acc71(106)=Qspval4k1*acc71(23)
      acc71(107)=Qspk1*acc71(9)
      acc71(108)=Qspvak2e2*acc71(69)
      acc71(109)=Qspval4e2*acc71(76)
      acc71(110)=Qspvak1e2*acc71(84)
      acc71(110)=acc71(14)+acc71(110)
      acc71(110)=Qspvae1k1*acc71(110)
      acc71(111)=-Qspvak2e2*acc71(82)
      acc71(111)=acc71(51)+acc71(111)
      acc71(111)=Qspvae1k2*acc71(111)
      acc71(112)=-Qspval4e2*acc71(84)
      acc71(112)=acc71(78)+acc71(112)
      acc71(112)=Qspvae1l4*acc71(112)
      acc71(113)=Qspvae1e2*acc71(85)
      acc71(104)=acc71(113)+acc71(112)+acc71(111)+acc71(110)+acc71(109)+acc71(1&
      &08)+acc71(107)+acc71(106)+acc71(105)+acc71(3)+acc71(104)
      acc71(104)=Qspvae2e1*acc71(104)
      acc71(105)=Qspvak1k2*acc71(49)
      acc71(106)=-Qspvak1l3*acc71(88)
      acc71(107)=Qspvak1l4*acc71(56)
      acc71(108)=Qspk1*acc71(37)
      acc71(109)=Qspvae2k2*acc71(77)
      acc71(110)=Qspvae2l4*acc71(90)
      acc71(111)=Qspvae2k1*acc71(84)
      acc71(111)=acc71(11)+acc71(111)
      acc71(111)=Qspvak1e1*acc71(111)
      acc71(112)=-Qspvae2k2*acc71(82)
      acc71(112)=acc71(29)+acc71(112)
      acc71(112)=Qspvak2e1*acc71(112)
      acc71(113)=-Qspvae2l4*acc71(84)
      acc71(113)=acc71(13)+acc71(113)
      acc71(113)=Qspval4e1*acc71(113)
      acc71(105)=acc71(113)+acc71(112)+acc71(111)+acc71(110)+acc71(109)+acc71(1&
      &08)+acc71(107)+acc71(106)+acc71(26)+acc71(105)
      acc71(105)=Qspvae1e2*acc71(105)
      acc71(106)=Qspvak1e2*acc71(92)
      acc71(107)=Qspvak2e2*acc71(101)
      acc71(108)=Qspval4e2*acc71(94)
      acc71(109)=Qspval3e1*acc71(97)
      acc71(110)=Qspvak1e1*acc71(39)
      acc71(111)=Qspvak2e1*acc71(32)
      acc71(112)=Qspval4e1*acc71(96)
      acc71(106)=acc71(112)+acc71(111)+acc71(110)+acc71(109)+acc71(108)+acc71(1&
      &07)+acc71(62)+acc71(106)
      acc71(106)=Qspvae1l4*acc71(106)
      acc71(107)=Qspvae2k1*acc71(57)
      acc71(108)=Qspvae2k2*acc71(99)
      acc71(109)=Qspvae2l4*acc71(95)
      acc71(110)=Qspvae1l3*acc71(70)
      acc71(111)=Qspvae1k1*acc71(47)
      acc71(112)=Qspvae1k2*acc71(74)
      acc71(107)=acc71(112)+acc71(111)+acc71(110)+acc71(109)+acc71(108)+acc71(1&
      &6)+acc71(107)
      acc71(107)=Qspval4e1*acc71(107)
      acc71(108)=Qspvae2k1*acc71(28)
      acc71(109)=Qspvae2k2*acc71(42)
      acc71(110)=Qspvae2l4*acc71(31)
      acc71(111)=Qspvae1l3*acc71(33)
      acc71(112)=Qspvae1k1*acc71(8)
      acc71(108)=acc71(112)+acc71(111)+acc71(110)+acc71(109)+acc71(7)+acc71(108)
      acc71(108)=Qspvak2e1*acc71(108)
      acc71(109)=Qspvak1e2*acc71(71)
      acc71(110)=Qspvak2e2*acc71(41)
      acc71(111)=-Qspval4e2*acc71(102)
      acc71(112)=Qspval3e1*acc71(67)
      acc71(113)=Qspvak1e1*acc71(35)
      acc71(109)=acc71(113)+acc71(112)+acc71(111)+acc71(110)+acc71(6)+acc71(109)
      acc71(109)=Qspvae1k2*acc71(109)
      acc71(110)=Qspvak1e2*acc71(66)
      acc71(111)=-Qspvak2e2*acc71(98)
      acc71(112)=Qspval4e2*acc71(81)
      acc71(113)=Qspval3e1*acc71(73)
      acc71(110)=acc71(113)+acc71(112)+acc71(111)+acc71(48)+acc71(110)
      acc71(110)=Qspvae1l3*acc71(110)
      acc71(111)=Qspvae2k1*acc71(21)
      acc71(112)=Qspvae2k2*acc71(63)
      acc71(113)=Qspvae2l4*acc71(17)
      acc71(114)=Qspvae1l3*acc71(61)
      acc71(111)=acc71(114)+acc71(113)+acc71(112)+acc71(10)+acc71(111)
      acc71(111)=Qspvak1e1*acc71(111)
      acc71(112)=Qspvak1e2*acc71(54)
      acc71(113)=Qspvak2e2*acc71(52)
      acc71(114)=Qspval4e2*acc71(20)
      acc71(115)=Qspval3e1*acc71(38)
      acc71(112)=acc71(115)+acc71(114)+acc71(113)+acc71(40)+acc71(112)
      acc71(112)=Qspvae1k1*acc71(112)
      acc71(113)=Qspvae2k1*acc71(58)
      acc71(114)=Qspvae2k2*acc71(100)
      acc71(115)=Qspvae2l4*acc71(72)
      acc71(113)=acc71(115)+acc71(114)+acc71(34)+acc71(113)
      acc71(113)=Qspval3e1*acc71(113)
      acc71(114)=Qspvak1k2*acc71(18)
      acc71(115)=Qspvak1l3*acc71(64)
      acc71(116)=Qspvak1l4*acc71(43)
      acc71(117)=Qspvak2k1*acc71(1)
      acc71(118)=Qspval3k1*acc71(55)
      acc71(119)=Qspval4k1*acc71(19)
      acc71(120)=Qspk1*acc71(4)
      acc71(121)=Qspvak1e2*acc71(59)
      acc71(122)=Qspvae2k1*acc71(30)
      acc71(123)=Qspvak2e2*acc71(22)
      acc71(124)=Qspvae2k2*acc71(12)
      acc71(125)=Qspval4e2*acc71(91)
      acc71(126)=Qspvae2l4*acc71(89)
      brack=acc71(2)+acc71(103)+acc71(104)+acc71(105)+acc71(106)+acc71(107)+acc&
      &71(108)+acc71(109)+acc71(110)+acc71(111)+acc71(112)+acc71(113)+acc71(114&
      &)+acc71(115)+acc71(116)+acc71(117)+acc71(118)+acc71(119)+acc71(120)+acc7&
      &1(121)+acc71(122)+acc71(123)+acc71(124)+acc71(125)+acc71(126)
   end  function brack_1
!---#] function brack_1:
!---#[ numerator interfaces:
   !------#[ subroutine numerator_ninja:
   subroutine numerator_ninja(ncut, Q_ext, mu2_ext, numerator) &
   & bind(c, name="p0_gg_hhh_d71_0h0l1_ninja")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd71_0h0
      implicit none
      integer(c_int), intent(in) :: ncut
      complex(ki_nin), dimension(0:3), intent(in) :: Q_ext
      complex(ki_nin), intent(in) :: mu2_ext
      complex(ki_nin), intent(out) :: numerator
      complex(ki) :: d71
      ! The Q that goes into the diagram
      complex(ki), dimension(4) :: Q
      complex(ki) :: mu2
      real(ki), dimension(0:3) :: qshift
      qshift = -k2+k5
      Q(1:4)  =cmplx(real(-Q_ext(0:3)  -qshift(:),  ki_nin), aimag(-Q_ext(0:3))&
      &, ki)
      d71 = 0.0_ki
      d71 = (cond(epspow.eq.0,brack_1,Q,mu2))
      numerator = cmplx(real(d71, ki), aimag(d71), ki_nin)
   end subroutine numerator_ninja
   !------#] subroutine numerator_ninja:
!---#] numerator interfaces:
end module p0_gg_hhh_d71_0h0l1
