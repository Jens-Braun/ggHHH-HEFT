module     p0_gg_hhh_d43_0h0l1
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d43_0h0l1 &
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
      use p0_gg_hhh_abbrevd43_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki) :: brack
      complex(ki) :: acc43(110)
      complex(ki) :: Qspvae2e1
      complex(ki) :: Qspvae1e2
      complex(ki) :: Qspvak1e1
      complex(ki) :: Qspvae1k1
      complex(ki) :: Qspvak2e1
      complex(ki) :: Qspvae1l4
      complex(ki) :: Qspvae1k2
      complex(ki) :: Qspval4e1
      complex(ki) :: Qspvae2k2
      complex(ki) :: Qspvae2k1
      complex(ki) :: Qspvae2l3
      complex(ki) :: Qspvak1e2
      complex(ki) :: Qspval3e2
      complex(ki) :: Qspvak2e2
      complex(ki) :: QspQ
      complex(ki) :: Qspk2
      complex(ki) :: Qspvak2k1
      complex(ki) :: Qspval3e1
      complex(ki) :: Qspval4k2
      complex(ki) :: Qspval4k1
      complex(ki) :: Qspvae1l3
      complex(ki) :: Qspvak1k2
      complex(ki) :: Qspvak2l4
      complex(ki) :: Qspvak1l4
      complex(ki) :: Qspvae2l4
      complex(ki) :: Qspval4e2
      Qspvae2e1 = dotproduct(Q,spvae2e1)
      Qspvae1e2 = dotproduct(Q,spvae1e2)
      Qspvak1e1 = dotproduct(Q,spvak1e1)
      Qspvae1k1 = dotproduct(Q,spvae1k1)
      Qspvak2e1 = dotproduct(Q,spvak2e1)
      Qspvae1l4 = dotproduct(Q,spvae1l4)
      Qspvae1k2 = dotproduct(Q,spvae1k2)
      Qspval4e1 = dotproduct(Q,spval4e1)
      Qspvae2k2 = dotproduct(Q,spvae2k2)
      Qspvae2k1 = dotproduct(Q,spvae2k1)
      Qspvae2l3 = dotproduct(Q,spvae2l3)
      Qspvak1e2 = dotproduct(Q,spvak1e2)
      Qspval3e2 = dotproduct(Q,spval3e2)
      Qspvak2e2 = dotproduct(Q,spvak2e2)
      QspQ = dotproduct(Q,Q)
      Qspk2 = dotproduct(Q,k2)
      Qspvak2k1 = dotproduct(Q,spvak2k1)
      Qspval3e1 = dotproduct(Q,spval3e1)
      Qspval4k2 = dotproduct(Q,spval4k2)
      Qspval4k1 = dotproduct(Q,spval4k1)
      Qspvae1l3 = dotproduct(Q,spvae1l3)
      Qspvak1k2 = dotproduct(Q,spvak1k2)
      Qspvak2l4 = dotproduct(Q,spvak2l4)
      Qspvak1l4 = dotproduct(Q,spvak1l4)
      Qspvae2l4 = dotproduct(Q,spvae2l4)
      Qspval4e2 = dotproduct(Q,spval4e2)
      acc43(1)=abb43(6)
      acc43(2)=abb43(7)
      acc43(3)=abb43(8)
      acc43(4)=abb43(9)
      acc43(5)=abb43(10)
      acc43(6)=abb43(11)
      acc43(7)=abb43(12)
      acc43(8)=abb43(13)
      acc43(9)=abb43(14)
      acc43(10)=abb43(15)
      acc43(11)=abb43(16)
      acc43(12)=abb43(17)
      acc43(13)=abb43(18)
      acc43(14)=abb43(19)
      acc43(15)=abb43(20)
      acc43(16)=abb43(21)
      acc43(17)=abb43(22)
      acc43(18)=abb43(23)
      acc43(19)=abb43(24)
      acc43(20)=abb43(25)
      acc43(21)=abb43(26)
      acc43(22)=abb43(27)
      acc43(23)=abb43(28)
      acc43(24)=abb43(29)
      acc43(25)=abb43(30)
      acc43(26)=abb43(31)
      acc43(27)=abb43(32)
      acc43(28)=abb43(33)
      acc43(29)=abb43(34)
      acc43(30)=abb43(35)
      acc43(31)=abb43(36)
      acc43(32)=abb43(37)
      acc43(33)=abb43(38)
      acc43(34)=abb43(39)
      acc43(35)=abb43(40)
      acc43(36)=abb43(41)
      acc43(37)=abb43(42)
      acc43(38)=abb43(43)
      acc43(39)=abb43(44)
      acc43(40)=abb43(45)
      acc43(41)=abb43(46)
      acc43(42)=abb43(47)
      acc43(43)=abb43(48)
      acc43(44)=abb43(49)
      acc43(45)=abb43(50)
      acc43(46)=abb43(51)
      acc43(47)=abb43(52)
      acc43(48)=abb43(53)
      acc43(49)=abb43(54)
      acc43(50)=abb43(55)
      acc43(51)=abb43(56)
      acc43(52)=abb43(57)
      acc43(53)=abb43(58)
      acc43(54)=abb43(59)
      acc43(55)=abb43(60)
      acc43(56)=abb43(61)
      acc43(57)=abb43(62)
      acc43(58)=abb43(63)
      acc43(59)=abb43(64)
      acc43(60)=abb43(65)
      acc43(61)=abb43(66)
      acc43(62)=abb43(67)
      acc43(63)=abb43(68)
      acc43(64)=abb43(69)
      acc43(65)=abb43(70)
      acc43(66)=abb43(71)
      acc43(67)=abb43(72)
      acc43(68)=abb43(73)
      acc43(69)=abb43(74)
      acc43(70)=abb43(75)
      acc43(71)=abb43(76)
      acc43(72)=abb43(77)
      acc43(73)=abb43(78)
      acc43(74)=abb43(79)
      acc43(75)=abb43(80)
      acc43(76)=abb43(81)
      acc43(77)=abb43(82)
      acc43(78)=abb43(83)
      acc43(79)=abb43(84)
      acc43(80)=abb43(85)
      acc43(81)=abb43(86)
      acc43(82)=abb43(87)
      acc43(83)=abb43(88)
      acc43(84)=abb43(89)
      acc43(85)=acc43(72)*Qspvae2e1
      acc43(85)=acc43(85)+acc43(32)
      acc43(85)=Qspvae1e2*acc43(85)
      acc43(86)=acc43(29)*Qspvak1e1
      acc43(87)=acc43(42)*Qspvae1k1
      acc43(88)=acc43(10)*Qspvak2e1
      acc43(89)=acc43(36)*Qspvae1l4
      acc43(90)=acc43(40)*Qspvae2e1
      acc43(91)=acc43(44)*Qspvae1k2
      acc43(92)=acc43(45)*Qspval4e1
      acc43(93)=acc43(55)*Qspvae2k2
      acc43(94)=acc43(60)*Qspvae2k1
      acc43(95)=acc43(63)*Qspvae2l3
      acc43(96)=acc43(66)*Qspvak1e2
      acc43(97)=acc43(76)*Qspval3e2
      acc43(98)=acc43(77)*Qspvak2e2
      acc43(85)=acc43(98)+acc43(97)+acc43(96)+acc43(95)+acc43(94)+acc43(93)+acc&
      &43(92)+acc43(91)+acc43(90)+acc43(89)+acc43(88)+acc43(1)+acc43(87)+acc43(&
      &86)+acc43(85)
      acc43(85)=QspQ*acc43(85)
      acc43(86)=acc43(2)*Qspvak2e1
      acc43(87)=acc43(30)*Qspk2
      acc43(88)=acc43(31)*Qspvak2k1
      acc43(89)=acc43(41)*Qspvae2k1
      acc43(90)=acc43(48)*Qspval4e1
      acc43(91)=acc43(49)*Qspvae2k2
      acc43(92)=acc43(51)*Qspval3e1
      acc43(93)=acc43(62)*Qspvak1e1
      acc43(94)=acc43(65)*Qspvae2l3
      acc43(95)=acc43(67)*Qspvae2e1
      acc43(96)=acc43(73)*Qspval4k2
      acc43(97)=-acc43(80)*Qspval4k1
      acc43(86)=acc43(93)+acc43(92)+acc43(97)+acc43(96)+acc43(95)+acc43(94)+acc&
      &43(91)+acc43(90)+acc43(89)+acc43(88)+acc43(87)+acc43(9)+acc43(86)
      acc43(86)=Qspvae1e2*acc43(86)
      acc43(87)=acc43(16)*Qspvae1l3
      acc43(88)=acc43(34)*Qspvak1k2
      acc43(89)=acc43(35)*Qspk2
      acc43(90)=acc43(39)*Qspvae1k2
      acc43(91)=acc43(43)*Qspvak1e2
      acc43(92)=acc43(46)*Qspvak2e2
      acc43(93)=acc43(58)*Qspvae1l4
      acc43(94)=acc43(59)*Qspvae1k1
      acc43(95)=acc43(68)*Qspvak2l4
      acc43(96)=acc43(69)*Qspval3e2
      acc43(97)=-acc43(74)*Qspvak1l4
      acc43(87)=acc43(94)+acc43(87)+acc43(97)+acc43(96)+acc43(95)+acc43(93)+acc&
      &43(92)+acc43(91)+acc43(90)+acc43(89)+acc43(88)+acc43(27)
      acc43(87)=Qspvae2e1*acc43(87)
      acc43(88)=Qspval4k1*acc43(42)
      acc43(89)=-acc43(33)*Qspval4k2
      acc43(90)=acc43(52)*Qspvae2k2
      acc43(91)=acc43(71)*Qspvae2k1
      acc43(92)=acc43(75)*Qspvae2l3
      acc43(88)=acc43(92)+acc43(91)+acc43(90)+acc43(89)+acc43(5)+acc43(88)
      acc43(88)=Qspvae1l4*acc43(88)
      acc43(89)=Qspvak1l4*acc43(29)
      acc43(90)=-acc43(14)*Qspvak2l4
      acc43(91)=acc43(56)*Qspvak2e2
      acc43(92)=acc43(78)*Qspval3e2
      acc43(93)=acc43(83)*Qspvak1e2
      acc43(89)=acc43(93)+acc43(92)+acc43(91)+acc43(18)+acc43(90)+acc43(89)
      acc43(89)=Qspval4e1*acc43(89)
      acc43(90)=acc43(20)*Qspk2
      acc43(91)=acc43(50)*Qspvae2l3
      acc43(92)=acc43(79)*Qspvak2e2
      acc43(93)=acc43(81)*Qspvak2k1
      acc43(94)=acc43(82)*Qspvae2k1
      acc43(90)=acc43(94)+acc43(93)+acc43(92)+acc43(91)+acc43(90)+acc43(15)
      acc43(90)=Qspvae1k2*acc43(90)
      acc43(91)=acc43(7)*Qspvae2k2
      acc43(92)=acc43(12)*Qspk2
      acc43(93)=acc43(13)*Qspvak1k2
      acc43(94)=acc43(47)*Qspval3e2
      acc43(95)=acc43(84)*Qspvak1e2
      acc43(91)=acc43(95)+acc43(94)+acc43(93)+acc43(92)+acc43(8)+acc43(91)
      acc43(91)=Qspvak2e1*acc43(91)
      acc43(92)=Qspvae1k1*Qspvak1e2
      acc43(93)=Qspvae1l3*Qspval3e2
      acc43(92)=acc43(92)-acc43(93)
      acc43(93)=acc43(4)*Qspvae2e1
      acc43(93)=acc43(93)-acc43(70)
      acc43(92)=acc43(92)*acc43(93)
      acc43(94)=Qspvak1e1*Qspvae2k1
      acc43(95)=Qspval3e1*Qspvae2l3
      acc43(94)=acc43(94)-acc43(95)
      acc43(95)=acc43(4)*Qspvae1e2
      acc43(95)=acc43(95)-acc43(54)
      acc43(94)=acc43(94)*acc43(95)
      acc43(96)=Qspvae2k2*Qspvak2e1*Qspvae1e2
      acc43(97)=Qspvak2e2*Qspvae1k2*Qspvae2e1
      acc43(96)=acc43(96)+acc43(97)
      acc43(96)=acc43(6)*acc43(96)
      acc43(95)=Qspval4e1*acc43(95)
      acc43(95)=acc43(61)+acc43(95)
      acc43(95)=Qspvae2l4*acc43(95)
      acc43(93)=Qspvae1l4*acc43(93)
      acc43(93)=acc43(64)+acc43(93)
      acc43(93)=Qspval4e2*acc43(93)
      acc43(97)=acc43(11)*Qspk2
      acc43(98)=acc43(17)*Qspval3e2
      acc43(99)=acc43(19)*Qspvae2k1
      acc43(100)=acc43(21)*Qspvak1e1
      acc43(101)=acc43(22)*Qspvae2l3
      acc43(102)=acc43(23)*QspQ**2
      acc43(103)=acc43(24)*Qspvak1e2
      acc43(104)=acc43(25)*Qspval3e1
      acc43(105)=acc43(26)*Qspvae1k1
      acc43(106)=acc43(28)*Qspvae1l3
      acc43(107)=acc43(37)*Qspvak2e2
      acc43(108)=acc43(38)*Qspvae2k2
      acc43(109)=acc43(53)*Qspvak2l4
      acc43(110)=acc43(57)*Qspval4k2
      brack=acc43(3)+acc43(85)+acc43(86)+acc43(87)+acc43(88)+acc43(89)+acc43(90&
      &)+acc43(91)+acc43(92)+acc43(93)+acc43(94)+acc43(95)+acc43(96)+acc43(97)+&
      &acc43(98)+acc43(99)+acc43(100)+acc43(101)+acc43(102)+acc43(103)+acc43(10&
      &4)+acc43(105)+acc43(106)+acc43(107)+acc43(108)+acc43(109)+acc43(110)
   end  function brack_1
!---#] function brack_1:
!---#[ numerator interfaces:
   !------#[ subroutine numerator_ninja:
   subroutine numerator_ninja(ncut, Q_ext, mu2_ext, numerator) &
   & bind(c, name="p0_gg_hhh_d43_0h0l1_ninja")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd43_0h0
      implicit none
      integer(c_int), intent(in) :: ncut
      complex(ki_nin), dimension(0:3), intent(in) :: Q_ext
      complex(ki_nin), intent(in) :: mu2_ext
      complex(ki_nin), intent(out) :: numerator
      complex(ki) :: d43
      ! The Q that goes into the diagram
      complex(ki), dimension(4) :: Q
      complex(ki) :: mu2
      real(ki), dimension(0:3) :: qshift
      qshift = k3+k4+k5
      Q(1:4)  =cmplx(real(+Q_ext(0:3)  -qshift(:),  ki_nin), aimag(+Q_ext(0:3))&
      &, ki)
      d43 = 0.0_ki
      d43 = (cond(epspow.eq.0,brack_1,Q,mu2))
      numerator = cmplx(real(d43, ki), aimag(d43), ki_nin)
   end subroutine numerator_ninja
   !------#] subroutine numerator_ninja:
!---#] numerator interfaces:
end module p0_gg_hhh_d43_0h0l1
