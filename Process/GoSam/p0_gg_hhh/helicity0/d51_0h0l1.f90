module     p0_gg_hhh_d51_0h0l1
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d51_0h0l1 &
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
      use p0_gg_hhh_abbrevd51_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki) :: brack
      complex(ki) :: acc51(129)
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
      complex(ki) :: Qspval4e2
      complex(ki) :: Qspvae1k1
      complex(ki) :: Qspvae1k2
      complex(ki) :: Qspvae1l4
      complex(ki) :: Qspval3e2
      complex(ki) :: Qspvae1l3
      complex(ki) :: QspQ
      complex(ki) :: Qspvae1e2
      complex(ki) :: Qspvae2e1
      complex(ki) :: Qspval3k1
      complex(ki) :: Qspval4k1
      complex(ki) :: Qspval3k2
      complex(ki) :: Qspval4k2
      complex(ki) :: Qspvae2k1
      complex(ki) :: Qspvae2k2
      complex(ki) :: Qspvae2l4
      complex(ki) :: Qspvak1e1
      complex(ki) :: Qspvak2e1
      complex(ki) :: Qspval4e1
      complex(ki) :: Qspvae2l3
      complex(ki) :: Qspval3e1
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
      Qspval4e2 = dotproduct(Q,spval4e2)
      Qspvae1k1 = dotproduct(Q,spvae1k1)
      Qspvae1k2 = dotproduct(Q,spvae1k2)
      Qspvae1l4 = dotproduct(Q,spvae1l4)
      Qspval3e2 = dotproduct(Q,spval3e2)
      Qspvae1l3 = dotproduct(Q,spvae1l3)
      QspQ = dotproduct(Q,Q)
      Qspvae1e2 = dotproduct(Q,spvae1e2)
      Qspvae2e1 = dotproduct(Q,spvae2e1)
      Qspval3k1 = dotproduct(Q,spval3k1)
      Qspval4k1 = dotproduct(Q,spval4k1)
      Qspval3k2 = dotproduct(Q,spval3k2)
      Qspval4k2 = dotproduct(Q,spval4k2)
      Qspvae2k1 = dotproduct(Q,spvae2k1)
      Qspvae2k2 = dotproduct(Q,spvae2k2)
      Qspvae2l4 = dotproduct(Q,spvae2l4)
      Qspvak1e1 = dotproduct(Q,spvak1e1)
      Qspvak2e1 = dotproduct(Q,spvak2e1)
      Qspval4e1 = dotproduct(Q,spval4e1)
      Qspvae2l3 = dotproduct(Q,spvae2l3)
      Qspval3e1 = dotproduct(Q,spval3e1)
      acc51(1)=abb51(6)
      acc51(2)=abb51(7)
      acc51(3)=abb51(8)
      acc51(4)=abb51(9)
      acc51(5)=abb51(10)
      acc51(6)=abb51(11)
      acc51(7)=abb51(12)
      acc51(8)=abb51(13)
      acc51(9)=abb51(14)
      acc51(10)=abb51(15)
      acc51(11)=abb51(16)
      acc51(12)=abb51(17)
      acc51(13)=abb51(18)
      acc51(14)=abb51(19)
      acc51(15)=abb51(20)
      acc51(16)=abb51(21)
      acc51(17)=abb51(22)
      acc51(18)=abb51(23)
      acc51(19)=abb51(24)
      acc51(20)=abb51(25)
      acc51(21)=abb51(26)
      acc51(22)=abb51(27)
      acc51(23)=abb51(28)
      acc51(24)=abb51(29)
      acc51(25)=abb51(30)
      acc51(26)=abb51(31)
      acc51(27)=abb51(32)
      acc51(28)=abb51(33)
      acc51(29)=abb51(34)
      acc51(30)=abb51(35)
      acc51(31)=abb51(36)
      acc51(32)=abb51(37)
      acc51(33)=abb51(38)
      acc51(34)=abb51(39)
      acc51(35)=abb51(40)
      acc51(36)=abb51(41)
      acc51(37)=abb51(42)
      acc51(38)=abb51(43)
      acc51(39)=abb51(44)
      acc51(40)=abb51(45)
      acc51(41)=abb51(46)
      acc51(42)=abb51(47)
      acc51(43)=abb51(48)
      acc51(44)=abb51(49)
      acc51(45)=abb51(50)
      acc51(46)=abb51(51)
      acc51(47)=abb51(52)
      acc51(48)=abb51(53)
      acc51(49)=abb51(54)
      acc51(50)=abb51(55)
      acc51(51)=abb51(56)
      acc51(52)=abb51(57)
      acc51(53)=abb51(58)
      acc51(54)=abb51(59)
      acc51(55)=abb51(60)
      acc51(56)=abb51(61)
      acc51(57)=abb51(62)
      acc51(58)=abb51(63)
      acc51(59)=abb51(64)
      acc51(60)=abb51(65)
      acc51(61)=abb51(66)
      acc51(62)=abb51(67)
      acc51(63)=abb51(69)
      acc51(64)=abb51(70)
      acc51(65)=abb51(71)
      acc51(66)=abb51(72)
      acc51(67)=abb51(73)
      acc51(68)=abb51(74)
      acc51(69)=abb51(75)
      acc51(70)=abb51(76)
      acc51(71)=abb51(77)
      acc51(72)=abb51(79)
      acc51(73)=abb51(80)
      acc51(74)=abb51(81)
      acc51(75)=abb51(83)
      acc51(76)=abb51(84)
      acc51(77)=abb51(85)
      acc51(78)=abb51(86)
      acc51(79)=abb51(87)
      acc51(80)=abb51(88)
      acc51(81)=abb51(89)
      acc51(82)=abb51(90)
      acc51(83)=abb51(91)
      acc51(84)=abb51(93)
      acc51(85)=abb51(94)
      acc51(86)=abb51(98)
      acc51(87)=abb51(99)
      acc51(88)=abb51(100)
      acc51(89)=abb51(102)
      acc51(90)=abb51(104)
      acc51(91)=abb51(105)
      acc51(92)=abb51(106)
      acc51(93)=abb51(108)
      acc51(94)=abb51(109)
      acc51(95)=abb51(110)
      acc51(96)=abb51(111)
      acc51(97)=abb51(112)
      acc51(98)=abb51(113)
      acc51(99)=abb51(114)
      acc51(100)=abb51(116)
      acc51(101)=abb51(118)
      acc51(102)=abb51(119)
      acc51(103)=abb51(121)
      acc51(104)=abb51(122)
      acc51(105)=abb51(123)
      acc51(106)=Qspvak1l3*acc51(18)
      acc51(107)=Qspvak1l4*acc51(67)
      acc51(108)=Qspvak2l3*acc51(83)
      acc51(109)=Qspvak2l4*acc51(82)
      acc51(110)=-Qspk1*acc51(56)
      acc51(111)=Qspvak1k2*acc51(49)
      acc51(112)=Qspvak2k1*acc51(53)
      acc51(113)=Qspk2*acc51(47)
      acc51(114)=Qspvak1e2*acc51(60)
      acc51(115)=Qspvak2e2*acc51(16)
      acc51(116)=Qspval4e2*acc51(51)
      acc51(117)=Qspvak1e2*acc51(92)
      acc51(117)=acc51(59)+acc51(117)
      acc51(117)=Qspvae1k1*acc51(117)
      acc51(118)=-Qspvak2e2*acc51(89)
      acc51(118)=acc51(25)+acc51(118)
      acc51(118)=Qspvae1k2*acc51(118)
      acc51(119)=-Qspval4e2*acc51(92)
      acc51(119)=acc51(70)+acc51(119)
      acc51(119)=Qspvae1l4*acc51(119)
      acc51(120)=-Qspval3e2*acc51(71)
      acc51(120)=acc51(15)+acc51(120)
      acc51(120)=Qspvae1l3*acc51(120)
      acc51(121)=QspQ*acc51(68)
      acc51(122)=QspQ*acc51(80)
      acc51(122)=acc51(77)+acc51(122)
      acc51(122)=Qspvae1e2*acc51(122)
      acc51(106)=acc51(122)+acc51(121)+acc51(120)+acc51(119)+acc51(118)+acc51(1&
      &17)+acc51(116)+acc51(115)+acc51(114)+acc51(113)+acc51(112)+acc51(111)+ac&
      &c51(110)+acc51(109)+acc51(108)+acc51(107)+acc51(29)+acc51(106)
      acc51(106)=Qspvae2e1*acc51(106)
      acc51(107)=Qspval3k1*acc51(36)
      acc51(108)=Qspval4k1*acc51(75)
      acc51(109)=Qspval3k2*acc51(79)
      acc51(110)=Qspval4k2*acc51(74)
      acc51(111)=-Qspk1*acc51(64)
      acc51(112)=Qspvak1k2*acc51(61)
      acc51(113)=Qspvak2k1*acc51(63)
      acc51(114)=Qspk2*acc51(46)
      acc51(115)=Qspvae2k1*acc51(69)
      acc51(116)=Qspvae2k2*acc51(97)
      acc51(117)=Qspvae2l4*acc51(50)
      acc51(118)=Qspvae2k1*acc51(92)
      acc51(118)=acc51(42)+acc51(118)
      acc51(118)=Qspvak1e1*acc51(118)
      acc51(119)=-Qspvae2k2*acc51(89)
      acc51(119)=acc51(24)+acc51(119)
      acc51(119)=Qspvak2e1*acc51(119)
      acc51(120)=-Qspvae2l4*acc51(92)
      acc51(120)=acc51(78)+acc51(120)
      acc51(120)=Qspval4e1*acc51(120)
      acc51(121)=-Qspvae2l3*acc51(71)
      acc51(121)=acc51(34)+acc51(121)
      acc51(121)=Qspval3e1*acc51(121)
      acc51(122)=QspQ*acc51(62)
      acc51(107)=acc51(122)+acc51(121)+acc51(120)+acc51(119)+acc51(118)+acc51(1&
      &17)+acc51(116)+acc51(115)+acc51(114)+acc51(113)+acc51(112)+acc51(111)+ac&
      &c51(110)+acc51(109)+acc51(108)+acc51(3)+acc51(107)
      acc51(107)=Qspvae1e2*acc51(107)
      acc51(108)=Qspvak1e2*acc51(22)
      acc51(109)=Qspvae2k1*acc51(30)
      acc51(110)=Qspvak2e2*acc51(103)
      acc51(111)=Qspvae2k2*acc51(100)
      acc51(112)=Qspval4e2*acc51(88)
      acc51(113)=Qspvae2l4*acc51(85)
      acc51(114)=Qspvak1e1*acc51(26)
      acc51(115)=Qspvae1k1*acc51(43)
      acc51(116)=Qspvak2e1*acc51(9)
      acc51(117)=Qspvae1k2*acc51(27)
      acc51(118)=Qspval4e1*acc51(93)
      acc51(119)=Qspvae1l4*acc51(90)
      acc51(120)=Qspval3e1*acc51(99)
      acc51(121)=Qspvae1l3*acc51(96)
      acc51(122)=QspQ*acc51(41)
      acc51(108)=acc51(122)+acc51(121)+acc51(120)+acc51(119)+acc51(118)+acc51(1&
      &17)+acc51(116)+acc51(115)+acc51(114)+acc51(113)+acc51(112)+acc51(111)+ac&
      &c51(110)+acc51(109)+acc51(11)+acc51(108)
      acc51(108)=QspQ*acc51(108)
      acc51(109)=-acc51(2)*Qspvak1l3
      acc51(110)=Qspvae2l3*acc51(56)
      acc51(111)=acc51(17)*Qspvak2l3
      acc51(112)=Qspvak1e2*acc51(14)
      acc51(113)=Qspvak2e2*acc51(105)
      acc51(114)=Qspval4e2*acc51(95)
      acc51(109)=acc51(114)+acc51(113)+acc51(112)+acc51(111)+acc51(110)+acc51(2&
      &3)+acc51(109)
      acc51(109)=Qspval3e1*acc51(109)
      acc51(110)=-acc51(7)*Qspval3k1
      acc51(111)=Qspval3e2*acc51(64)
      acc51(112)=acc51(35)*Qspval3k2
      acc51(113)=Qspvae2k1*acc51(33)
      acc51(114)=Qspvae2k2*acc51(102)
      acc51(115)=Qspvae2l4*acc51(98)
      acc51(110)=acc51(115)+acc51(114)+acc51(113)+acc51(112)+acc51(111)+acc51(4&
      &0)+acc51(110)
      acc51(110)=Qspvae1l3*acc51(110)
      acc51(111)=Qspk1*acc51(26)
      acc51(112)=-Qspvak2k1*acc51(17)
      acc51(113)=-Qspvae2k1*acc51(94)
      acc51(114)=Qspvak2e2*acc51(44)
      acc51(115)=-Qspval4e2*acc51(73)
      acc51(111)=acc51(115)+acc51(114)+acc51(113)+acc51(112)+acc51(5)+acc51(111)
      acc51(111)=Qspvak1e1*acc51(111)
      acc51(112)=Qspk1*acc51(43)
      acc51(113)=-Qspvak1k2*acc51(35)
      acc51(114)=-Qspvak1e2*acc51(91)
      acc51(115)=Qspvae2k2*acc51(66)
      acc51(116)=-Qspvae2l4*acc51(72)
      acc51(112)=acc51(116)+acc51(115)+acc51(114)+acc51(113)+acc51(28)+acc51(11&
      &2)
      acc51(112)=Qspvae1k1*acc51(112)
      acc51(113)=Qspvak1k2*acc51(52)
      acc51(114)=Qspk2*acc51(48)
      acc51(115)=Qspvak1e2*acc51(37)
      acc51(116)=Qspvae2k2*acc51(65)
      acc51(117)=Qspval4e2*acc51(55)
      acc51(113)=acc51(117)+acc51(116)+acc51(115)+acc51(114)+acc51(6)+acc51(113)
      acc51(113)=Qspvak2e1*acc51(113)
      acc51(114)=Qspvak2k1*acc51(58)
      acc51(115)=Qspk2*acc51(45)
      acc51(116)=Qspvae2k1*acc51(54)
      acc51(117)=Qspvak2e2*acc51(86)
      acc51(118)=Qspvae2l4*acc51(76)
      acc51(114)=acc51(118)+acc51(117)+acc51(116)+acc51(115)+acc51(10)+acc51(11&
      &4)
      acc51(114)=Qspvae1k2*acc51(114)
      acc51(115)=-acc51(2)*Qspvak1l4
      acc51(116)=acc51(17)*Qspvak2l4
      acc51(117)=Qspvak1e2*acc51(73)
      acc51(118)=Qspvak2e2*acc51(104)
      acc51(119)=Qspvae2l4*acc51(94)
      acc51(115)=acc51(119)+acc51(118)+acc51(117)+acc51(116)+acc51(21)+acc51(11&
      &5)
      acc51(115)=Qspval4e1*acc51(115)
      acc51(116)=-acc51(7)*Qspval4k1
      acc51(117)=acc51(35)*Qspval4k2
      acc51(118)=Qspvae2k1*acc51(72)
      acc51(119)=Qspvae2k2*acc51(101)
      acc51(120)=Qspval4e2*acc51(91)
      acc51(116)=acc51(120)+acc51(119)+acc51(118)+acc51(117)+acc51(39)+acc51(11&
      &6)
      acc51(116)=Qspvae1l4*acc51(116)
      acc51(117)=Qspvak2l3*acc51(38)
      acc51(118)=Qspvak2l4*acc51(81)
      acc51(119)=Qspval3k2*acc51(20)
      acc51(120)=Qspval4k2*acc51(57)
      acc51(121)=Qspval3e2*acc51(13)
      acc51(122)=Qspvae2l3*acc51(32)
      acc51(123)=Qspk2*acc51(4)
      acc51(124)=Qspvak1e2*acc51(8)
      acc51(125)=Qspvae2k1*acc51(19)
      acc51(126)=Qspvak2e2*acc51(12)
      acc51(127)=Qspvae2k2*acc51(31)
      acc51(128)=Qspval4e2*acc51(87)
      acc51(129)=Qspvae2l4*acc51(84)
      brack=acc51(1)+acc51(106)+acc51(107)+acc51(108)+acc51(109)+acc51(110)+acc&
      &51(111)+acc51(112)+acc51(113)+acc51(114)+acc51(115)+acc51(116)+acc51(117&
      &)+acc51(118)+acc51(119)+acc51(120)+acc51(121)+acc51(122)+acc51(123)+acc5&
      &1(124)+acc51(125)+acc51(126)+acc51(127)+acc51(128)+acc51(129)
   end  function brack_1
!---#] function brack_1:
!---#[ numerator interfaces:
   !------#[ subroutine numerator_ninja:
   subroutine numerator_ninja(ncut, Q_ext, mu2_ext, numerator) &
   & bind(c, name="p0_gg_hhh_d51_0h0l1_ninja")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd51_0h0
      implicit none
      integer(c_int), intent(in) :: ncut
      complex(ki_nin), dimension(0:3), intent(in) :: Q_ext
      complex(ki_nin), intent(in) :: mu2_ext
      complex(ki_nin), intent(out) :: numerator
      complex(ki) :: d51
      ! The Q that goes into the diagram
      complex(ki), dimension(4) :: Q
      complex(ki) :: mu2
      real(ki), dimension(0:3) :: qshift
      qshift = k3+k4+k5
      Q(1:4)  =cmplx(real(+Q_ext(0:3)  -qshift(:),  ki_nin), aimag(+Q_ext(0:3))&
      &, ki)
      d51 = 0.0_ki
      d51 = (cond(epspow.eq.0,brack_1,Q,mu2))
      numerator = cmplx(real(d51, ki), aimag(d51), ki_nin)
   end subroutine numerator_ninja
   !------#] subroutine numerator_ninja:
!---#] numerator interfaces:
end module p0_gg_hhh_d51_0h0l1
