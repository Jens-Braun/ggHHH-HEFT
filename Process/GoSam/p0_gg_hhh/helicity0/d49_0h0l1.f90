module     p0_gg_hhh_d49_0h0l1
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d49_0h0l1 &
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
      use p0_gg_hhh_abbrevd49_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki) :: brack
      complex(ki) :: acc49(129)
      complex(ki) :: Qspvak1l3
      complex(ki) :: Qspvak1l4
      complex(ki) :: Qspvak2l3
      complex(ki) :: Qspvak2l4
      complex(ki) :: Qspk1
      complex(ki) :: Qspvak1k2
      complex(ki) :: Qspvak2k1
      complex(ki) :: Qspk2
      complex(ki) :: Qspvak1e2
      complex(ki) :: Qspvak2e2
      complex(ki) :: Qspval3e2
      complex(ki) :: Qspvae1k1
      complex(ki) :: Qspvae1k2
      complex(ki) :: Qspvae1l3
      complex(ki) :: Qspval4e2
      complex(ki) :: Qspvae1l4
      complex(ki) :: QspQ
      complex(ki) :: Qspvae1e2
      complex(ki) :: Qspvae2e1
      complex(ki) :: Qspval3k1
      complex(ki) :: Qspval4k1
      complex(ki) :: Qspval3k2
      complex(ki) :: Qspval4k2
      complex(ki) :: Qspvae2k1
      complex(ki) :: Qspvae2k2
      complex(ki) :: Qspvae2l3
      complex(ki) :: Qspvak1e1
      complex(ki) :: Qspvak2e1
      complex(ki) :: Qspval3e1
      complex(ki) :: Qspvae2l4
      complex(ki) :: Qspval4e1
      Qspvak1l3 = dotproduct(Q,spvak1l3)
      Qspvak1l4 = dotproduct(Q,spvak1l4)
      Qspvak2l3 = dotproduct(Q,spvak2l3)
      Qspvak2l4 = dotproduct(Q,spvak2l4)
      Qspk1 = dotproduct(Q,k1)
      Qspvak1k2 = dotproduct(Q,spvak1k2)
      Qspvak2k1 = dotproduct(Q,spvak2k1)
      Qspk2 = dotproduct(Q,k2)
      Qspvak1e2 = dotproduct(Q,spvak1e2)
      Qspvak2e2 = dotproduct(Q,spvak2e2)
      Qspval3e2 = dotproduct(Q,spval3e2)
      Qspvae1k1 = dotproduct(Q,spvae1k1)
      Qspvae1k2 = dotproduct(Q,spvae1k2)
      Qspvae1l3 = dotproduct(Q,spvae1l3)
      Qspval4e2 = dotproduct(Q,spval4e2)
      Qspvae1l4 = dotproduct(Q,spvae1l4)
      QspQ = dotproduct(Q,Q)
      Qspvae1e2 = dotproduct(Q,spvae1e2)
      Qspvae2e1 = dotproduct(Q,spvae2e1)
      Qspval3k1 = dotproduct(Q,spval3k1)
      Qspval4k1 = dotproduct(Q,spval4k1)
      Qspval3k2 = dotproduct(Q,spval3k2)
      Qspval4k2 = dotproduct(Q,spval4k2)
      Qspvae2k1 = dotproduct(Q,spvae2k1)
      Qspvae2k2 = dotproduct(Q,spvae2k2)
      Qspvae2l3 = dotproduct(Q,spvae2l3)
      Qspvak1e1 = dotproduct(Q,spvak1e1)
      Qspvak2e1 = dotproduct(Q,spvak2e1)
      Qspval3e1 = dotproduct(Q,spval3e1)
      Qspvae2l4 = dotproduct(Q,spvae2l4)
      Qspval4e1 = dotproduct(Q,spval4e1)
      acc49(1)=abb49(6)
      acc49(2)=abb49(7)
      acc49(3)=abb49(8)
      acc49(4)=abb49(9)
      acc49(5)=abb49(10)
      acc49(6)=abb49(11)
      acc49(7)=abb49(12)
      acc49(8)=abb49(13)
      acc49(9)=abb49(14)
      acc49(10)=abb49(15)
      acc49(11)=abb49(16)
      acc49(12)=abb49(17)
      acc49(13)=abb49(18)
      acc49(14)=abb49(19)
      acc49(15)=abb49(20)
      acc49(16)=abb49(21)
      acc49(17)=abb49(22)
      acc49(18)=abb49(23)
      acc49(19)=abb49(24)
      acc49(20)=abb49(25)
      acc49(21)=abb49(26)
      acc49(22)=abb49(27)
      acc49(23)=abb49(28)
      acc49(24)=abb49(29)
      acc49(25)=abb49(30)
      acc49(26)=abb49(31)
      acc49(27)=abb49(32)
      acc49(28)=abb49(33)
      acc49(29)=abb49(34)
      acc49(30)=abb49(35)
      acc49(31)=abb49(36)
      acc49(32)=abb49(37)
      acc49(33)=abb49(38)
      acc49(34)=abb49(39)
      acc49(35)=abb49(40)
      acc49(36)=abb49(41)
      acc49(37)=abb49(42)
      acc49(38)=abb49(43)
      acc49(39)=abb49(44)
      acc49(40)=abb49(45)
      acc49(41)=abb49(46)
      acc49(42)=abb49(47)
      acc49(43)=abb49(48)
      acc49(44)=abb49(49)
      acc49(45)=abb49(50)
      acc49(46)=abb49(51)
      acc49(47)=abb49(52)
      acc49(48)=abb49(53)
      acc49(49)=abb49(54)
      acc49(50)=abb49(55)
      acc49(51)=abb49(56)
      acc49(52)=abb49(57)
      acc49(53)=abb49(58)
      acc49(54)=abb49(59)
      acc49(55)=abb49(60)
      acc49(56)=abb49(61)
      acc49(57)=abb49(62)
      acc49(58)=abb49(63)
      acc49(59)=abb49(64)
      acc49(60)=abb49(65)
      acc49(61)=abb49(66)
      acc49(62)=abb49(67)
      acc49(63)=abb49(69)
      acc49(64)=abb49(70)
      acc49(65)=abb49(71)
      acc49(66)=abb49(72)
      acc49(67)=abb49(73)
      acc49(68)=abb49(74)
      acc49(69)=abb49(75)
      acc49(70)=abb49(76)
      acc49(71)=abb49(77)
      acc49(72)=abb49(79)
      acc49(73)=abb49(80)
      acc49(74)=abb49(81)
      acc49(75)=abb49(83)
      acc49(76)=abb49(84)
      acc49(77)=abb49(85)
      acc49(78)=abb49(86)
      acc49(79)=abb49(87)
      acc49(80)=abb49(88)
      acc49(81)=abb49(89)
      acc49(82)=abb49(90)
      acc49(83)=abb49(91)
      acc49(84)=abb49(92)
      acc49(85)=abb49(93)
      acc49(86)=abb49(94)
      acc49(87)=abb49(95)
      acc49(88)=abb49(96)
      acc49(89)=abb49(98)
      acc49(90)=abb49(101)
      acc49(91)=abb49(102)
      acc49(92)=abb49(103)
      acc49(93)=abb49(105)
      acc49(94)=abb49(107)
      acc49(95)=abb49(108)
      acc49(96)=abb49(109)
      acc49(97)=abb49(110)
      acc49(98)=abb49(112)
      acc49(99)=abb49(113)
      acc49(100)=abb49(114)
      acc49(101)=abb49(116)
      acc49(102)=abb49(117)
      acc49(103)=abb49(119)
      acc49(104)=abb49(121)
      acc49(105)=abb49(123)
      acc49(106)=Qspvak1l3*acc49(18)
      acc49(107)=Qspvak1l4*acc49(67)
      acc49(108)=Qspvak2l3*acc49(85)
      acc49(109)=Qspvak2l4*acc49(84)
      acc49(110)=-Qspk1*acc49(56)
      acc49(111)=Qspvak1k2*acc49(49)
      acc49(112)=Qspvak2k1*acc49(53)
      acc49(113)=Qspk2*acc49(47)
      acc49(114)=Qspvak1e2*acc49(60)
      acc49(115)=Qspvak2e2*acc49(16)
      acc49(116)=Qspval3e2*acc49(51)
      acc49(117)=Qspvak1e2*acc49(97)
      acc49(117)=acc49(59)+acc49(117)
      acc49(117)=Qspvae1k1*acc49(117)
      acc49(118)=-Qspvak2e2*acc49(94)
      acc49(118)=acc49(25)+acc49(118)
      acc49(118)=Qspvae1k2*acc49(118)
      acc49(119)=-Qspval3e2*acc49(97)
      acc49(119)=acc49(70)+acc49(119)
      acc49(119)=Qspvae1l3*acc49(119)
      acc49(120)=-Qspval4e2*acc49(71)
      acc49(120)=acc49(15)+acc49(120)
      acc49(120)=Qspvae1l4*acc49(120)
      acc49(121)=QspQ*acc49(68)
      acc49(122)=QspQ*acc49(80)
      acc49(122)=acc49(77)+acc49(122)
      acc49(122)=Qspvae1e2*acc49(122)
      acc49(106)=acc49(122)+acc49(121)+acc49(120)+acc49(119)+acc49(118)+acc49(1&
      &17)+acc49(116)+acc49(115)+acc49(114)+acc49(113)+acc49(112)+acc49(111)+ac&
      &c49(110)+acc49(109)+acc49(108)+acc49(107)+acc49(29)+acc49(106)
      acc49(106)=Qspvae2e1*acc49(106)
      acc49(107)=Qspval3k1*acc49(36)
      acc49(108)=Qspval4k1*acc49(79)
      acc49(109)=Qspval3k2*acc49(81)
      acc49(110)=Qspval4k2*acc49(74)
      acc49(111)=-Qspk1*acc49(64)
      acc49(112)=Qspvak1k2*acc49(61)
      acc49(113)=Qspvak2k1*acc49(63)
      acc49(114)=Qspk2*acc49(46)
      acc49(115)=Qspvae2k1*acc49(69)
      acc49(116)=Qspvae2k2*acc49(100)
      acc49(117)=Qspvae2l3*acc49(50)
      acc49(118)=Qspvae2k1*acc49(97)
      acc49(118)=acc49(42)+acc49(118)
      acc49(118)=Qspvak1e1*acc49(118)
      acc49(119)=-Qspvae2k2*acc49(94)
      acc49(119)=acc49(24)+acc49(119)
      acc49(119)=Qspvak2e1*acc49(119)
      acc49(120)=-Qspvae2l3*acc49(97)
      acc49(120)=acc49(78)+acc49(120)
      acc49(120)=Qspval3e1*acc49(120)
      acc49(121)=-Qspvae2l4*acc49(71)
      acc49(121)=acc49(34)+acc49(121)
      acc49(121)=Qspval4e1*acc49(121)
      acc49(122)=QspQ*acc49(62)
      acc49(107)=acc49(122)+acc49(121)+acc49(120)+acc49(119)+acc49(118)+acc49(1&
      &17)+acc49(116)+acc49(115)+acc49(114)+acc49(113)+acc49(112)+acc49(111)+ac&
      &c49(110)+acc49(109)+acc49(108)+acc49(3)+acc49(107)
      acc49(107)=Qspvae1e2*acc49(107)
      acc49(108)=Qspvak1e2*acc49(22)
      acc49(109)=Qspvae2k1*acc49(30)
      acc49(110)=Qspvak2e2*acc49(104)
      acc49(111)=Qspvae2k2*acc49(101)
      acc49(112)=Qspval3e2*acc49(92)
      acc49(113)=Qspvae2l3*acc49(88)
      acc49(114)=Qspvak1e1*acc49(26)
      acc49(115)=Qspvae1k1*acc49(43)
      acc49(116)=Qspvak2e1*acc49(9)
      acc49(117)=Qspvae1k2*acc49(27)
      acc49(118)=Qspval3e1*acc49(98)
      acc49(119)=Qspvae1l3*acc49(95)
      acc49(120)=Qspval4e1*acc49(86)
      acc49(121)=Qspvae1l4*acc49(83)
      acc49(122)=QspQ*acc49(41)
      acc49(108)=acc49(122)+acc49(121)+acc49(120)+acc49(119)+acc49(118)+acc49(1&
      &17)+acc49(116)+acc49(115)+acc49(114)+acc49(113)+acc49(112)+acc49(111)+ac&
      &c49(110)+acc49(109)+acc49(11)+acc49(108)
      acc49(108)=QspQ*acc49(108)
      acc49(109)=-acc49(2)*Qspvak1l4
      acc49(110)=Qspvae2l4*acc49(56)
      acc49(111)=acc49(17)*Qspvak2l4
      acc49(112)=Qspvak1e2*acc49(73)
      acc49(113)=Qspvak2e2*acc49(75)
      acc49(114)=Qspval3e2*acc49(93)
      acc49(109)=acc49(114)+acc49(113)+acc49(112)+acc49(111)+acc49(110)+acc49(2&
      &3)+acc49(109)
      acc49(109)=Qspval4e1*acc49(109)
      acc49(110)=-acc49(7)*Qspval4k1
      acc49(111)=Qspval4e2*acc49(64)
      acc49(112)=acc49(35)*Qspval4k2
      acc49(113)=Qspvae2k1*acc49(72)
      acc49(114)=Qspvae2k2*acc49(102)
      acc49(115)=Qspvae2l3*acc49(89)
      acc49(110)=acc49(115)+acc49(114)+acc49(113)+acc49(112)+acc49(111)+acc49(4&
      &0)+acc49(110)
      acc49(110)=Qspvae1l4*acc49(110)
      acc49(111)=Qspk1*acc49(26)
      acc49(112)=-Qspvak2k1*acc49(17)
      acc49(113)=-Qspvae2k1*acc49(99)
      acc49(114)=Qspvak2e2*acc49(44)
      acc49(115)=-Qspval3e2*acc49(14)
      acc49(111)=acc49(115)+acc49(114)+acc49(113)+acc49(112)+acc49(5)+acc49(111)
      acc49(111)=Qspvak1e1*acc49(111)
      acc49(112)=Qspk1*acc49(43)
      acc49(113)=-Qspvak1k2*acc49(35)
      acc49(114)=-Qspvak1e2*acc49(96)
      acc49(115)=Qspvae2k2*acc49(66)
      acc49(116)=-Qspvae2l3*acc49(33)
      acc49(112)=acc49(116)+acc49(115)+acc49(114)+acc49(113)+acc49(28)+acc49(11&
      &2)
      acc49(112)=Qspvae1k1*acc49(112)
      acc49(113)=Qspvak1k2*acc49(52)
      acc49(114)=Qspk2*acc49(48)
      acc49(115)=Qspvak1e2*acc49(37)
      acc49(116)=Qspvae2k2*acc49(65)
      acc49(117)=Qspval3e2*acc49(55)
      acc49(113)=acc49(117)+acc49(116)+acc49(115)+acc49(114)+acc49(6)+acc49(113)
      acc49(113)=Qspvak2e1*acc49(113)
      acc49(114)=Qspvak2k1*acc49(58)
      acc49(115)=Qspk2*acc49(45)
      acc49(116)=Qspvae2k1*acc49(54)
      acc49(117)=Qspvak2e2*acc49(90)
      acc49(118)=Qspvae2l3*acc49(76)
      acc49(114)=acc49(118)+acc49(117)+acc49(116)+acc49(115)+acc49(10)+acc49(11&
      &4)
      acc49(114)=Qspvae1k2*acc49(114)
      acc49(115)=-acc49(2)*Qspvak1l3
      acc49(116)=acc49(17)*Qspvak2l3
      acc49(117)=Qspvak1e2*acc49(14)
      acc49(118)=Qspvak2e2*acc49(105)
      acc49(119)=Qspvae2l3*acc49(99)
      acc49(115)=acc49(119)+acc49(118)+acc49(117)+acc49(116)+acc49(21)+acc49(11&
      &5)
      acc49(115)=Qspval3e1*acc49(115)
      acc49(116)=-acc49(7)*Qspval3k1
      acc49(117)=acc49(35)*Qspval3k2
      acc49(118)=Qspvae2k1*acc49(33)
      acc49(119)=Qspvae2k2*acc49(103)
      acc49(120)=Qspval3e2*acc49(96)
      acc49(116)=acc49(120)+acc49(119)+acc49(118)+acc49(117)+acc49(39)+acc49(11&
      &6)
      acc49(116)=Qspvae1l3*acc49(116)
      acc49(117)=Qspvak2l3*acc49(38)
      acc49(118)=Qspvak2l4*acc49(82)
      acc49(119)=Qspval3k2*acc49(20)
      acc49(120)=Qspval4k2*acc49(57)
      acc49(121)=Qspval4e2*acc49(13)
      acc49(122)=Qspvae2l4*acc49(32)
      acc49(123)=Qspk2*acc49(4)
      acc49(124)=Qspvak1e2*acc49(8)
      acc49(125)=Qspvae2k1*acc49(19)
      acc49(126)=Qspvak2e2*acc49(12)
      acc49(127)=Qspvae2k2*acc49(31)
      acc49(128)=Qspval3e2*acc49(91)
      acc49(129)=Qspvae2l3*acc49(87)
      brack=acc49(1)+acc49(106)+acc49(107)+acc49(108)+acc49(109)+acc49(110)+acc&
      &49(111)+acc49(112)+acc49(113)+acc49(114)+acc49(115)+acc49(116)+acc49(117&
      &)+acc49(118)+acc49(119)+acc49(120)+acc49(121)+acc49(122)+acc49(123)+acc4&
      &9(124)+acc49(125)+acc49(126)+acc49(127)+acc49(128)+acc49(129)
   end  function brack_1
!---#] function brack_1:
!---#[ numerator interfaces:
   !------#[ subroutine numerator_ninja:
   subroutine numerator_ninja(ncut, Q_ext, mu2_ext, numerator) &
   & bind(c, name="p0_gg_hhh_d49_0h0l1_ninja")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd49_0h0
      implicit none
      integer(c_int), intent(in) :: ncut
      complex(ki_nin), dimension(0:3), intent(in) :: Q_ext
      complex(ki_nin), intent(in) :: mu2_ext
      complex(ki_nin), intent(out) :: numerator
      complex(ki) :: d49
      ! The Q that goes into the diagram
      complex(ki), dimension(4) :: Q
      complex(ki) :: mu2
      real(ki), dimension(0:3) :: qshift
      qshift = k3+k4+k5
      Q(1:4)  =cmplx(real(+Q_ext(0:3)  -qshift(:),  ki_nin), aimag(+Q_ext(0:3))&
      &, ki)
      d49 = 0.0_ki
      d49 = (cond(epspow.eq.0,brack_1,Q,mu2))
      numerator = cmplx(real(d49, ki), aimag(d49), ki_nin)
   end subroutine numerator_ninja
   !------#] subroutine numerator_ninja:
!---#] numerator interfaces:
end module p0_gg_hhh_d49_0h0l1
