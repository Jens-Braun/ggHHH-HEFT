module     p0_gg_hhh_d37_0h0l1
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d37_0h0l1 &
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
      use p0_gg_hhh_abbrevd37_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki) :: brack
      complex(ki) :: acc37(110)
      complex(ki) :: Qspvae2e1
      complex(ki) :: Qspvae1e2
      complex(ki) :: Qspvak1e1
      complex(ki) :: Qspvae1k1
      complex(ki) :: Qspvak2e1
      complex(ki) :: Qspval3e1
      complex(ki) :: Qspvae1l3
      complex(ki) :: Qspvae1k2
      complex(ki) :: Qspvae2k2
      complex(ki) :: Qspvae2k1
      complex(ki) :: Qspvak2e2
      complex(ki) :: Qspvak1e2
      complex(ki) :: Qspvae2l4
      complex(ki) :: Qspval4e2
      complex(ki) :: QspQ
      complex(ki) :: Qspk2
      complex(ki) :: Qspvak2k1
      complex(ki) :: Qspval3k2
      complex(ki) :: Qspval3k1
      complex(ki) :: Qspval4e1
      complex(ki) :: Qspvae1l4
      complex(ki) :: Qspvak1k2
      complex(ki) :: Qspvak2l3
      complex(ki) :: Qspvak1l3
      complex(ki) :: Qspvae2l3
      complex(ki) :: Qspval3e2
      Qspvae2e1 = dotproduct(Q,spvae2e1)
      Qspvae1e2 = dotproduct(Q,spvae1e2)
      Qspvak1e1 = dotproduct(Q,spvak1e1)
      Qspvae1k1 = dotproduct(Q,spvae1k1)
      Qspvak2e1 = dotproduct(Q,spvak2e1)
      Qspval3e1 = dotproduct(Q,spval3e1)
      Qspvae1l3 = dotproduct(Q,spvae1l3)
      Qspvae1k2 = dotproduct(Q,spvae1k2)
      Qspvae2k2 = dotproduct(Q,spvae2k2)
      Qspvae2k1 = dotproduct(Q,spvae2k1)
      Qspvak2e2 = dotproduct(Q,spvak2e2)
      Qspvak1e2 = dotproduct(Q,spvak1e2)
      Qspvae2l4 = dotproduct(Q,spvae2l4)
      Qspval4e2 = dotproduct(Q,spval4e2)
      QspQ = dotproduct(Q,Q)
      Qspk2 = dotproduct(Q,k2)
      Qspvak2k1 = dotproduct(Q,spvak2k1)
      Qspval3k2 = dotproduct(Q,spval3k2)
      Qspval3k1 = dotproduct(Q,spval3k1)
      Qspval4e1 = dotproduct(Q,spval4e1)
      Qspvae1l4 = dotproduct(Q,spvae1l4)
      Qspvak1k2 = dotproduct(Q,spvak1k2)
      Qspvak2l3 = dotproduct(Q,spvak2l3)
      Qspvak1l3 = dotproduct(Q,spvak1l3)
      Qspvae2l3 = dotproduct(Q,spvae2l3)
      Qspval3e2 = dotproduct(Q,spval3e2)
      acc37(1)=abb37(6)
      acc37(2)=abb37(7)
      acc37(3)=abb37(8)
      acc37(4)=abb37(9)
      acc37(5)=abb37(10)
      acc37(6)=abb37(11)
      acc37(7)=abb37(12)
      acc37(8)=abb37(13)
      acc37(9)=abb37(14)
      acc37(10)=abb37(15)
      acc37(11)=abb37(16)
      acc37(12)=abb37(17)
      acc37(13)=abb37(18)
      acc37(14)=abb37(19)
      acc37(15)=abb37(20)
      acc37(16)=abb37(21)
      acc37(17)=abb37(22)
      acc37(18)=abb37(23)
      acc37(19)=abb37(24)
      acc37(20)=abb37(25)
      acc37(21)=abb37(26)
      acc37(22)=abb37(27)
      acc37(23)=abb37(28)
      acc37(24)=abb37(29)
      acc37(25)=abb37(30)
      acc37(26)=abb37(31)
      acc37(27)=abb37(32)
      acc37(28)=abb37(33)
      acc37(29)=abb37(34)
      acc37(30)=abb37(35)
      acc37(31)=abb37(36)
      acc37(32)=abb37(37)
      acc37(33)=abb37(38)
      acc37(34)=abb37(39)
      acc37(35)=abb37(40)
      acc37(36)=abb37(41)
      acc37(37)=abb37(42)
      acc37(38)=abb37(43)
      acc37(39)=abb37(44)
      acc37(40)=abb37(45)
      acc37(41)=abb37(46)
      acc37(42)=abb37(47)
      acc37(43)=abb37(48)
      acc37(44)=abb37(49)
      acc37(45)=abb37(50)
      acc37(46)=abb37(51)
      acc37(47)=abb37(52)
      acc37(48)=abb37(53)
      acc37(49)=abb37(54)
      acc37(50)=abb37(55)
      acc37(51)=abb37(56)
      acc37(52)=abb37(57)
      acc37(53)=abb37(58)
      acc37(54)=abb37(59)
      acc37(55)=abb37(60)
      acc37(56)=abb37(61)
      acc37(57)=abb37(62)
      acc37(58)=abb37(63)
      acc37(59)=abb37(64)
      acc37(60)=abb37(65)
      acc37(61)=abb37(66)
      acc37(62)=abb37(67)
      acc37(63)=abb37(68)
      acc37(64)=abb37(69)
      acc37(65)=abb37(70)
      acc37(66)=abb37(71)
      acc37(67)=abb37(72)
      acc37(68)=abb37(73)
      acc37(69)=abb37(74)
      acc37(70)=abb37(75)
      acc37(71)=abb37(76)
      acc37(72)=abb37(77)
      acc37(73)=abb37(78)
      acc37(74)=abb37(79)
      acc37(75)=abb37(80)
      acc37(76)=abb37(81)
      acc37(77)=abb37(82)
      acc37(78)=abb37(83)
      acc37(79)=abb37(84)
      acc37(80)=abb37(85)
      acc37(81)=abb37(86)
      acc37(82)=abb37(87)
      acc37(83)=abb37(88)
      acc37(84)=abb37(89)
      acc37(85)=acc37(72)*Qspvae2e1
      acc37(85)=acc37(85)+acc37(32)
      acc37(85)=Qspvae1e2*acc37(85)
      acc37(86)=acc37(29)*Qspvak1e1
      acc37(87)=acc37(42)*Qspvae1k1
      acc37(88)=acc37(10)*Qspvak2e1
      acc37(89)=acc37(18)*Qspval3e1
      acc37(90)=acc37(22)*Qspvae1l3
      acc37(91)=acc37(40)*Qspvae2e1
      acc37(92)=acc37(44)*Qspvae1k2
      acc37(93)=acc37(51)*Qspvae2k2
      acc37(94)=acc37(60)*Qspvae2k1
      acc37(95)=acc37(65)*Qspvak2e2
      acc37(96)=acc37(66)*Qspvak1e2
      acc37(97)=acc37(78)*Qspvae2l4
      acc37(98)=acc37(81)*Qspval4e2
      acc37(85)=acc37(98)+acc37(97)+acc37(96)+acc37(95)+acc37(94)+acc37(93)+acc&
      &37(92)+acc37(91)+acc37(90)+acc37(89)+acc37(88)+acc37(1)+acc37(87)+acc37(&
      &86)+acc37(85)
      acc37(85)=QspQ*acc37(85)
      acc37(86)=acc37(2)*Qspvak2e1
      acc37(87)=acc37(30)*Qspk2
      acc37(88)=acc37(31)*Qspvak2k1
      acc37(89)=acc37(36)*Qspval3e1
      acc37(90)=acc37(41)*Qspvae2k1
      acc37(91)=acc37(49)*Qspvae2k2
      acc37(92)=acc37(62)*Qspvak1e1
      acc37(93)=acc37(67)*Qspvae2e1
      acc37(94)=acc37(73)*Qspval3k2
      acc37(95)=acc37(75)*Qspvae2l4
      acc37(96)=-acc37(80)*Qspval3k1
      acc37(97)=acc37(82)*Qspval4e1
      acc37(86)=acc37(97)+acc37(92)+acc37(96)+acc37(95)+acc37(94)+acc37(93)+acc&
      &37(91)+acc37(90)+acc37(89)+acc37(88)+acc37(87)+acc37(9)+acc37(86)
      acc37(86)=Qspvae1e2*acc37(86)
      acc37(87)=acc37(16)*Qspvae1l4
      acc37(88)=acc37(34)*Qspvak1k2
      acc37(89)=acc37(35)*Qspk2
      acc37(90)=acc37(39)*Qspvae1k2
      acc37(91)=acc37(43)*Qspvak1e2
      acc37(92)=acc37(46)*Qspvak2e2
      acc37(93)=acc37(54)*Qspvae1l3
      acc37(94)=acc37(59)*Qspvae1k1
      acc37(95)=acc37(68)*Qspvak2l3
      acc37(96)=acc37(69)*Qspval4e2
      acc37(97)=-acc37(74)*Qspvak1l3
      acc37(87)=acc37(94)+acc37(87)+acc37(97)+acc37(96)+acc37(95)+acc37(93)+acc&
      &37(92)+acc37(91)+acc37(90)+acc37(89)+acc37(88)+acc37(27)
      acc37(87)=Qspvae2e1*acc37(87)
      acc37(88)=Qspval3k1*acc37(42)
      acc37(89)=-acc37(33)*Qspval3k2
      acc37(90)=acc37(48)*Qspvae2k2
      acc37(91)=acc37(58)*Qspvae2l4
      acc37(92)=acc37(63)*Qspvae2k1
      acc37(88)=acc37(92)+acc37(91)+acc37(90)+acc37(89)+acc37(5)+acc37(88)
      acc37(88)=Qspvae1l3*acc37(88)
      acc37(89)=Qspvak1l3*acc37(29)
      acc37(90)=-acc37(14)*Qspvak2l3
      acc37(91)=acc37(45)*Qspval4e2
      acc37(92)=acc37(55)*Qspvak2e2
      acc37(93)=acc37(83)*Qspvak1e2
      acc37(89)=acc37(93)+acc37(92)+acc37(91)+acc37(17)+acc37(90)+acc37(89)
      acc37(89)=Qspval3e1*acc37(89)
      acc37(90)=acc37(20)*Qspk2
      acc37(91)=acc37(50)*Qspvae2l4
      acc37(92)=acc37(70)*Qspvak2e2
      acc37(93)=acc37(71)*Qspvak2k1
      acc37(94)=acc37(77)*Qspvae2k1
      acc37(90)=acc37(94)+acc37(93)+acc37(92)+acc37(91)+acc37(90)+acc37(15)
      acc37(90)=Qspvae1k2*acc37(90)
      acc37(91)=acc37(7)*Qspvae2k2
      acc37(92)=acc37(12)*Qspk2
      acc37(93)=acc37(13)*Qspvak1k2
      acc37(94)=acc37(47)*Qspval4e2
      acc37(95)=acc37(84)*Qspvak1e2
      acc37(91)=acc37(95)+acc37(94)+acc37(93)+acc37(92)+acc37(8)+acc37(91)
      acc37(91)=Qspvak2e1*acc37(91)
      acc37(92)=Qspvae1k1*Qspvak1e2
      acc37(93)=Qspvae1l4*Qspval4e2
      acc37(92)=acc37(92)-acc37(93)
      acc37(93)=acc37(4)*Qspvae2e1
      acc37(93)=acc37(93)-acc37(52)
      acc37(92)=acc37(92)*acc37(93)
      acc37(94)=Qspvak1e1*Qspvae2k1
      acc37(95)=Qspval4e1*Qspvae2l4
      acc37(94)=acc37(94)-acc37(95)
      acc37(95)=acc37(4)*Qspvae1e2
      acc37(95)=acc37(95)-acc37(56)
      acc37(94)=acc37(94)*acc37(95)
      acc37(96)=Qspvae2k2*Qspvak2e1*Qspvae1e2
      acc37(97)=Qspvak2e2*Qspvae1k2*Qspvae2e1
      acc37(96)=acc37(96)+acc37(97)
      acc37(96)=acc37(6)*acc37(96)
      acc37(95)=Qspval3e1*acc37(95)
      acc37(95)=acc37(61)+acc37(95)
      acc37(95)=Qspvae2l3*acc37(95)
      acc37(93)=Qspvae1l3*acc37(93)
      acc37(93)=acc37(64)+acc37(93)
      acc37(93)=Qspval3e2*acc37(93)
      acc37(97)=acc37(11)*Qspk2
      acc37(98)=acc37(19)*Qspvae2k1
      acc37(99)=acc37(21)*Qspvak1e1
      acc37(100)=acc37(23)*QspQ**2
      acc37(101)=acc37(24)*Qspvak1e2
      acc37(102)=acc37(25)*Qspval4e1
      acc37(103)=acc37(26)*Qspvae1k1
      acc37(104)=acc37(28)*Qspvae1l4
      acc37(105)=acc37(37)*Qspvak2e2
      acc37(106)=acc37(38)*Qspvae2k2
      acc37(107)=acc37(53)*Qspvak2l3
      acc37(108)=acc37(57)*Qspval3k2
      acc37(109)=acc37(76)*Qspvae2l4
      acc37(110)=acc37(79)*Qspval4e2
      brack=acc37(3)+acc37(85)+acc37(86)+acc37(87)+acc37(88)+acc37(89)+acc37(90&
      &)+acc37(91)+acc37(92)+acc37(93)+acc37(94)+acc37(95)+acc37(96)+acc37(97)+&
      &acc37(98)+acc37(99)+acc37(100)+acc37(101)+acc37(102)+acc37(103)+acc37(10&
      &4)+acc37(105)+acc37(106)+acc37(107)+acc37(108)+acc37(109)+acc37(110)
   end  function brack_1
!---#] function brack_1:
!---#[ numerator interfaces:
   !------#[ subroutine numerator_ninja:
   subroutine numerator_ninja(ncut, Q_ext, mu2_ext, numerator) &
   & bind(c, name="p0_gg_hhh_d37_0h0l1_ninja")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd37_0h0
      implicit none
      integer(c_int), intent(in) :: ncut
      complex(ki_nin), dimension(0:3), intent(in) :: Q_ext
      complex(ki_nin), intent(in) :: mu2_ext
      complex(ki_nin), intent(out) :: numerator
      complex(ki) :: d37
      ! The Q that goes into the diagram
      complex(ki), dimension(4) :: Q
      complex(ki) :: mu2
      real(ki), dimension(0:3) :: qshift
      qshift = k3+k4+k5
      Q(1:4)  =cmplx(real(+Q_ext(0:3)  -qshift(:),  ki_nin), aimag(+Q_ext(0:3))&
      &, ki)
      d37 = 0.0_ki
      d37 = (cond(epspow.eq.0,brack_1,Q,mu2))
      numerator = cmplx(real(d37, ki), aimag(d37), ki_nin)
   end subroutine numerator_ninja
   !------#] subroutine numerator_ninja:
!---#] numerator interfaces:
end module p0_gg_hhh_d37_0h0l1
