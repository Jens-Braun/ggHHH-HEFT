module     p0_gg_hhh_d27_0h0l1d
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d27_0h0l1 &
   ! &d.f90
   ! generator: buildfortran_d.py
   use config, only: ki
   use p0_gg_hhh_util, only: cond, d => metric_tensor
   implicit none
   private
   complex(ki), parameter :: i_ = (0.0_ki, 1.0_ki)
   integer, private :: iv0
   integer, private :: iv1
   integer, private :: iv2
   integer, private :: iv3
   integer, private :: iv4
   real(ki), dimension(4), private :: qshift
   public :: derivative
contains
!---#[ function brack_1:
   function brack_1(Q, mu2) result(brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd27_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki), dimension(58) :: acd27
      complex(ki) :: brack
      acd27(1)=dotproduct(qshift,qshift)
      acd27(2)=abb27(26)
      acd27(3)=dotproduct(qshift,spvak1e2)
      acd27(4)=abb27(22)
      acd27(5)=dotproduct(qshift,spvae2k1)
      acd27(6)=abb27(31)
      acd27(7)=dotproduct(qshift,spvak2e1)
      acd27(8)=abb27(28)
      acd27(9)=dotproduct(qshift,spvae1k2)
      acd27(10)=abb27(38)
      acd27(11)=dotproduct(qshift,spval3e1)
      acd27(12)=abb27(19)
      acd27(13)=dotproduct(qshift,spvae1l3)
      acd27(14)=abb27(32)
      acd27(15)=dotproduct(qshift,spval4e1)
      acd27(16)=abb27(36)
      acd27(17)=dotproduct(qshift,spvae1l4)
      acd27(18)=abb27(34)
      acd27(19)=abb27(11)
      acd27(20)=abb27(27)
      acd27(21)=abb27(24)
      acd27(22)=abb27(43)
      acd27(23)=abb27(30)
      acd27(24)=abb27(15)
      acd27(25)=abb27(10)
      acd27(26)=abb27(42)
      acd27(27)=abb27(12)
      acd27(28)=abb27(14)
      acd27(29)=abb27(35)
      acd27(30)=abb27(9)
      acd27(31)=abb27(29)
      acd27(32)=abb27(41)
      acd27(33)=abb27(17)
      acd27(34)=abb27(18)
      acd27(35)=abb27(37)
      acd27(36)=abb27(20)
      acd27(37)=abb27(40)
      acd27(38)=abb27(21)
      acd27(39)=abb27(39)
      acd27(40)=abb27(33)
      acd27(41)=abb27(25)
      acd27(42)=dotproduct(qshift,spvae1e2)
      acd27(43)=dotproduct(qshift,spvae2e1)
      acd27(44)=abb27(7)
      acd27(45)=abb27(16)
      acd27(46)=abb27(23)
      acd27(47)=abb27(13)
      acd27(48)=-acd27(9)*acd27(10)
      acd27(49)=-acd27(7)*acd27(8)
      acd27(50)=-acd27(5)*acd27(6)
      acd27(51)=-acd27(3)*acd27(4)
      acd27(52)=-acd27(17)*acd27(18)
      acd27(53)=-acd27(15)*acd27(16)
      acd27(54)=-acd27(13)*acd27(14)
      acd27(55)=-acd27(11)*acd27(12)
      acd27(56)=acd27(1)*acd27(2)
      acd27(48)=acd27(56)+acd27(55)+acd27(54)+acd27(53)+acd27(52)+acd27(51)+acd&
      &27(50)+acd27(49)+acd27(19)+acd27(48)
      acd27(48)=acd27(1)*acd27(48)
      acd27(49)=acd27(9)*acd27(31)
      acd27(50)=acd27(5)*acd27(25)
      acd27(51)=acd27(17)*acd27(35)
      acd27(52)=acd27(13)*acd27(34)
      acd27(49)=acd27(52)+acd27(51)+acd27(50)-acd27(36)+acd27(49)
      acd27(49)=acd27(11)*acd27(49)
      acd27(50)=acd27(9)*acd27(32)
      acd27(51)=acd27(5)*acd27(26)
      acd27(52)=acd27(17)*acd27(39)
      acd27(50)=acd27(52)+acd27(51)-acd27(40)+acd27(50)
      acd27(50)=acd27(15)*acd27(50)
      acd27(51)=acd27(7)*acd27(28)
      acd27(52)=acd27(3)*acd27(21)
      acd27(53)=acd27(15)*acd27(37)
      acd27(51)=acd27(53)+acd27(52)-acd27(38)+acd27(51)
      acd27(51)=acd27(13)*acd27(51)
      acd27(52)=acd27(7)*acd27(29)
      acd27(53)=acd27(3)*acd27(22)
      acd27(52)=acd27(53)-acd27(41)+acd27(52)
      acd27(52)=acd27(17)*acd27(52)
      acd27(53)=-acd27(43)*acd27(46)
      acd27(54)=acd27(43)*acd27(44)
      acd27(54)=-acd27(45)+acd27(54)
      acd27(54)=acd27(42)*acd27(54)
      acd27(55)=-acd27(9)*acd27(33)
      acd27(56)=-acd27(7)*acd27(30)
      acd27(57)=-acd27(7)*acd27(24)
      acd27(57)=-acd27(27)+acd27(57)
      acd27(57)=acd27(5)*acd27(57)
      acd27(58)=-acd27(9)*acd27(20)
      acd27(58)=-acd27(23)+acd27(58)
      acd27(58)=acd27(3)*acd27(58)
      brack=acd27(47)+acd27(48)+acd27(49)+acd27(50)+acd27(51)+acd27(52)+acd27(5&
      &3)+acd27(54)+acd27(55)+acd27(56)+acd27(57)+acd27(58)
   end function brack_1
!---#] function brack_1:
!---#[ function brack_2:
   function brack_2(Q, mu2) result(brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd27_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki), dimension(73) :: acd27
      complex(ki) :: brack
      acd27(1)=qshift(iv1)
      acd27(2)=dotproduct(qshift,qshift)
      acd27(3)=abb27(26)
      acd27(4)=dotproduct(qshift,spvak1e2)
      acd27(5)=abb27(22)
      acd27(6)=dotproduct(qshift,spvae2k1)
      acd27(7)=abb27(31)
      acd27(8)=dotproduct(qshift,spvak2e1)
      acd27(9)=abb27(28)
      acd27(10)=dotproduct(qshift,spvae1k2)
      acd27(11)=abb27(38)
      acd27(12)=dotproduct(qshift,spval3e1)
      acd27(13)=abb27(19)
      acd27(14)=dotproduct(qshift,spvae1l3)
      acd27(15)=abb27(32)
      acd27(16)=dotproduct(qshift,spval4e1)
      acd27(17)=abb27(36)
      acd27(18)=dotproduct(qshift,spvae1l4)
      acd27(19)=abb27(34)
      acd27(20)=abb27(11)
      acd27(21)=spvak1e2(iv1)
      acd27(22)=abb27(27)
      acd27(23)=abb27(24)
      acd27(24)=abb27(43)
      acd27(25)=abb27(30)
      acd27(26)=spvae2k1(iv1)
      acd27(27)=abb27(15)
      acd27(28)=abb27(10)
      acd27(29)=abb27(42)
      acd27(30)=abb27(12)
      acd27(31)=spvak2e1(iv1)
      acd27(32)=abb27(14)
      acd27(33)=abb27(35)
      acd27(34)=abb27(9)
      acd27(35)=spvae1k2(iv1)
      acd27(36)=abb27(29)
      acd27(37)=abb27(41)
      acd27(38)=abb27(17)
      acd27(39)=spval3e1(iv1)
      acd27(40)=abb27(18)
      acd27(41)=abb27(37)
      acd27(42)=abb27(20)
      acd27(43)=spvae1l3(iv1)
      acd27(44)=abb27(40)
      acd27(45)=abb27(21)
      acd27(46)=spval4e1(iv1)
      acd27(47)=abb27(39)
      acd27(48)=abb27(33)
      acd27(49)=spvae1l4(iv1)
      acd27(50)=abb27(25)
      acd27(51)=spvae1e2(iv1)
      acd27(52)=dotproduct(qshift,spvae2e1)
      acd27(53)=abb27(7)
      acd27(54)=abb27(16)
      acd27(55)=spvae2e1(iv1)
      acd27(56)=dotproduct(qshift,spvae1e2)
      acd27(57)=abb27(23)
      acd27(58)=acd27(10)*acd27(11)
      acd27(59)=acd27(8)*acd27(9)
      acd27(60)=acd27(6)*acd27(7)
      acd27(61)=acd27(4)*acd27(5)
      acd27(62)=acd27(18)*acd27(19)
      acd27(63)=acd27(16)*acd27(17)
      acd27(64)=acd27(14)*acd27(15)
      acd27(65)=acd27(12)*acd27(13)
      acd27(66)=acd27(2)*acd27(3)
      acd27(58)=-2.0_ki*acd27(66)+acd27(65)+acd27(64)+acd27(63)+acd27(62)+acd27&
      &(61)+acd27(60)+acd27(59)-acd27(20)+acd27(58)
      acd27(58)=acd27(1)*acd27(58)
      acd27(59)=acd27(35)*acd27(11)
      acd27(60)=acd27(31)*acd27(9)
      acd27(61)=acd27(26)*acd27(7)
      acd27(62)=acd27(21)*acd27(5)
      acd27(63)=acd27(49)*acd27(19)
      acd27(64)=acd27(46)*acd27(17)
      acd27(65)=acd27(43)*acd27(15)
      acd27(66)=acd27(39)*acd27(13)
      acd27(59)=acd27(66)+acd27(65)+acd27(64)+acd27(63)+acd27(62)+acd27(61)+acd&
      &27(59)+acd27(60)
      acd27(59)=acd27(2)*acd27(59)
      acd27(60)=-acd27(8)*acd27(33)
      acd27(61)=-acd27(4)*acd27(24)
      acd27(62)=-acd27(16)*acd27(47)
      acd27(63)=-acd27(12)*acd27(41)
      acd27(60)=acd27(63)+acd27(62)+acd27(61)+acd27(50)+acd27(60)
      acd27(60)=acd27(49)*acd27(60)
      acd27(61)=-acd27(10)*acd27(37)
      acd27(62)=-acd27(6)*acd27(29)
      acd27(63)=-acd27(18)*acd27(47)
      acd27(64)=-acd27(14)*acd27(44)
      acd27(61)=acd27(64)+acd27(63)+acd27(62)+acd27(48)+acd27(61)
      acd27(61)=acd27(46)*acd27(61)
      acd27(62)=-acd27(8)*acd27(32)
      acd27(63)=-acd27(4)*acd27(23)
      acd27(64)=-acd27(16)*acd27(44)
      acd27(65)=-acd27(12)*acd27(40)
      acd27(62)=acd27(65)+acd27(64)+acd27(63)+acd27(45)+acd27(62)
      acd27(62)=acd27(43)*acd27(62)
      acd27(63)=-acd27(10)*acd27(36)
      acd27(64)=-acd27(6)*acd27(28)
      acd27(65)=-acd27(18)*acd27(41)
      acd27(66)=-acd27(14)*acd27(40)
      acd27(63)=acd27(66)+acd27(65)+acd27(64)+acd27(42)+acd27(63)
      acd27(63)=acd27(39)*acd27(63)
      acd27(64)=-acd27(31)*acd27(33)
      acd27(65)=-acd27(21)*acd27(24)
      acd27(64)=acd27(64)+acd27(65)
      acd27(64)=acd27(18)*acd27(64)
      acd27(65)=-acd27(35)*acd27(37)
      acd27(66)=-acd27(26)*acd27(29)
      acd27(65)=acd27(65)+acd27(66)
      acd27(65)=acd27(16)*acd27(65)
      acd27(66)=-acd27(31)*acd27(32)
      acd27(67)=-acd27(21)*acd27(23)
      acd27(66)=acd27(66)+acd27(67)
      acd27(66)=acd27(14)*acd27(66)
      acd27(67)=-acd27(35)*acd27(36)
      acd27(68)=-acd27(26)*acd27(28)
      acd27(67)=acd27(67)+acd27(68)
      acd27(67)=acd27(12)*acd27(67)
      acd27(68)=-acd27(53)*acd27(56)
      acd27(68)=acd27(57)+acd27(68)
      acd27(68)=acd27(55)*acd27(68)
      acd27(69)=-acd27(53)*acd27(52)
      acd27(69)=acd27(54)+acd27(69)
      acd27(69)=acd27(51)*acd27(69)
      acd27(70)=acd27(4)*acd27(22)
      acd27(70)=acd27(38)+acd27(70)
      acd27(70)=acd27(35)*acd27(70)
      acd27(71)=acd27(6)*acd27(27)
      acd27(71)=acd27(34)+acd27(71)
      acd27(71)=acd27(31)*acd27(71)
      acd27(72)=acd27(8)*acd27(27)
      acd27(72)=acd27(30)+acd27(72)
      acd27(72)=acd27(26)*acd27(72)
      acd27(73)=acd27(10)*acd27(22)
      acd27(73)=acd27(25)+acd27(73)
      acd27(73)=acd27(21)*acd27(73)
      brack=2.0_ki*acd27(58)+acd27(59)+acd27(60)+acd27(61)+acd27(62)+acd27(63)+&
      &acd27(64)+acd27(65)+acd27(66)+acd27(67)+acd27(68)+acd27(69)+acd27(70)+ac&
      &d27(71)+acd27(72)+acd27(73)
   end function brack_2
!---#] function brack_2:
!---#[ function brack_3:
   function brack_3(Q, mu2) result(brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd27_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki), dimension(70) :: acd27
      complex(ki) :: brack
      acd27(1)=d(iv1,iv2)
      acd27(2)=dotproduct(qshift,qshift)
      acd27(3)=abb27(26)
      acd27(4)=dotproduct(qshift,spvak1e2)
      acd27(5)=abb27(22)
      acd27(6)=dotproduct(qshift,spvae2k1)
      acd27(7)=abb27(31)
      acd27(8)=dotproduct(qshift,spvak2e1)
      acd27(9)=abb27(28)
      acd27(10)=dotproduct(qshift,spvae1k2)
      acd27(11)=abb27(38)
      acd27(12)=dotproduct(qshift,spval3e1)
      acd27(13)=abb27(19)
      acd27(14)=dotproduct(qshift,spvae1l3)
      acd27(15)=abb27(32)
      acd27(16)=dotproduct(qshift,spval4e1)
      acd27(17)=abb27(36)
      acd27(18)=dotproduct(qshift,spvae1l4)
      acd27(19)=abb27(34)
      acd27(20)=abb27(11)
      acd27(21)=qshift(iv1)
      acd27(22)=qshift(iv2)
      acd27(23)=spvak1e2(iv2)
      acd27(24)=spvae2k1(iv2)
      acd27(25)=spvak2e1(iv2)
      acd27(26)=spvae1k2(iv2)
      acd27(27)=spval3e1(iv2)
      acd27(28)=spvae1l3(iv2)
      acd27(29)=spval4e1(iv2)
      acd27(30)=spvae1l4(iv2)
      acd27(31)=spvak1e2(iv1)
      acd27(32)=spvae2k1(iv1)
      acd27(33)=spvak2e1(iv1)
      acd27(34)=spvae1k2(iv1)
      acd27(35)=spval3e1(iv1)
      acd27(36)=spvae1l3(iv1)
      acd27(37)=spval4e1(iv1)
      acd27(38)=spvae1l4(iv1)
      acd27(39)=abb27(27)
      acd27(40)=abb27(24)
      acd27(41)=abb27(43)
      acd27(42)=abb27(15)
      acd27(43)=abb27(10)
      acd27(44)=abb27(42)
      acd27(45)=abb27(14)
      acd27(46)=abb27(35)
      acd27(47)=abb27(29)
      acd27(48)=abb27(41)
      acd27(49)=abb27(18)
      acd27(50)=abb27(37)
      acd27(51)=abb27(40)
      acd27(52)=abb27(39)
      acd27(53)=spvae1e2(iv1)
      acd27(54)=spvae2e1(iv2)
      acd27(55)=abb27(7)
      acd27(56)=spvae1e2(iv2)
      acd27(57)=spvae2e1(iv1)
      acd27(58)=-acd27(26)*acd27(11)
      acd27(59)=-acd27(25)*acd27(9)
      acd27(60)=-acd27(24)*acd27(7)
      acd27(61)=-acd27(23)*acd27(5)
      acd27(62)=-acd27(30)*acd27(19)
      acd27(63)=-acd27(29)*acd27(17)
      acd27(64)=-acd27(28)*acd27(15)
      acd27(65)=-acd27(27)*acd27(13)
      acd27(66)=acd27(22)*acd27(3)
      acd27(58)=4.0_ki*acd27(66)+acd27(65)+acd27(64)+acd27(63)+acd27(62)+acd27(&
      &61)+acd27(60)+acd27(58)+acd27(59)
      acd27(58)=acd27(21)*acd27(58)
      acd27(59)=acd27(3)*acd27(2)
      acd27(60)=-acd27(19)*acd27(18)
      acd27(61)=-acd27(17)*acd27(16)
      acd27(62)=-acd27(15)*acd27(14)
      acd27(63)=-acd27(13)*acd27(12)
      acd27(64)=-acd27(11)*acd27(10)
      acd27(65)=-acd27(9)*acd27(8)
      acd27(66)=-acd27(7)*acd27(6)
      acd27(67)=-acd27(5)*acd27(4)
      acd27(59)=acd27(67)+acd27(66)+acd27(65)+acd27(64)+acd27(63)+acd27(62)+acd&
      &27(61)+acd27(60)+acd27(20)+2.0_ki*acd27(59)
      acd27(59)=acd27(1)*acd27(59)
      acd27(60)=-acd27(34)*acd27(11)
      acd27(61)=-acd27(33)*acd27(9)
      acd27(62)=-acd27(32)*acd27(7)
      acd27(63)=-acd27(31)*acd27(5)
      acd27(64)=-acd27(38)*acd27(19)
      acd27(65)=-acd27(37)*acd27(17)
      acd27(66)=-acd27(36)*acd27(15)
      acd27(67)=-acd27(35)*acd27(13)
      acd27(60)=acd27(67)+acd27(66)+acd27(65)+acd27(64)+acd27(63)+acd27(62)+acd&
      &27(60)+acd27(61)
      acd27(60)=acd27(22)*acd27(60)
      acd27(58)=acd27(59)+acd27(60)+acd27(58)
      acd27(59)=acd27(33)*acd27(46)
      acd27(60)=acd27(31)*acd27(41)
      acd27(61)=acd27(37)*acd27(52)
      acd27(62)=acd27(35)*acd27(50)
      acd27(59)=acd27(62)+acd27(61)+acd27(59)+acd27(60)
      acd27(59)=acd27(30)*acd27(59)
      acd27(60)=acd27(34)*acd27(48)
      acd27(61)=acd27(32)*acd27(44)
      acd27(62)=acd27(38)*acd27(52)
      acd27(63)=acd27(36)*acd27(51)
      acd27(60)=acd27(63)+acd27(62)+acd27(60)+acd27(61)
      acd27(60)=acd27(29)*acd27(60)
      acd27(61)=acd27(33)*acd27(45)
      acd27(62)=acd27(31)*acd27(40)
      acd27(63)=acd27(37)*acd27(51)
      acd27(64)=acd27(35)*acd27(49)
      acd27(61)=acd27(64)+acd27(63)+acd27(61)+acd27(62)
      acd27(61)=acd27(28)*acd27(61)
      acd27(62)=acd27(34)*acd27(47)
      acd27(63)=acd27(32)*acd27(43)
      acd27(64)=acd27(38)*acd27(50)
      acd27(65)=acd27(36)*acd27(49)
      acd27(62)=acd27(65)+acd27(64)+acd27(62)+acd27(63)
      acd27(62)=acd27(27)*acd27(62)
      acd27(63)=-acd27(25)*acd27(32)
      acd27(64)=-acd27(24)*acd27(33)
      acd27(63)=acd27(64)+acd27(63)
      acd27(63)=acd27(42)*acd27(63)
      acd27(64)=-acd27(26)*acd27(31)
      acd27(65)=-acd27(23)*acd27(34)
      acd27(64)=acd27(65)+acd27(64)
      acd27(64)=acd27(39)*acd27(64)
      acd27(65)=acd27(56)*acd27(57)
      acd27(66)=acd27(53)*acd27(54)
      acd27(65)=acd27(65)+acd27(66)
      acd27(65)=acd27(55)*acd27(65)
      acd27(66)=acd27(25)*acd27(46)
      acd27(67)=acd27(23)*acd27(41)
      acd27(66)=acd27(66)+acd27(67)
      acd27(66)=acd27(38)*acd27(66)
      acd27(67)=acd27(26)*acd27(48)
      acd27(68)=acd27(24)*acd27(44)
      acd27(67)=acd27(67)+acd27(68)
      acd27(67)=acd27(37)*acd27(67)
      acd27(68)=acd27(25)*acd27(45)
      acd27(69)=acd27(23)*acd27(40)
      acd27(68)=acd27(68)+acd27(69)
      acd27(68)=acd27(36)*acd27(68)
      acd27(69)=acd27(26)*acd27(47)
      acd27(70)=acd27(24)*acd27(43)
      acd27(69)=acd27(69)+acd27(70)
      acd27(69)=acd27(35)*acd27(69)
      brack=2.0_ki*acd27(58)+acd27(59)+acd27(60)+acd27(61)+acd27(62)+acd27(63)+&
      &acd27(64)+acd27(65)+acd27(66)+acd27(67)+acd27(68)+acd27(69)
   end function brack_3
!---#] function brack_3:
!---#[ function brack_4:
   function brack_4(Q, mu2) result(brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd27_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki), dimension(50) :: acd27
      complex(ki) :: brack
      acd27(1)=d(iv1,iv2)
      acd27(2)=qshift(iv3)
      acd27(3)=abb27(26)
      acd27(4)=spvak1e2(iv3)
      acd27(5)=abb27(22)
      acd27(6)=spvae2k1(iv3)
      acd27(7)=abb27(31)
      acd27(8)=spvak2e1(iv3)
      acd27(9)=abb27(28)
      acd27(10)=spvae1k2(iv3)
      acd27(11)=abb27(38)
      acd27(12)=spval3e1(iv3)
      acd27(13)=abb27(19)
      acd27(14)=spvae1l3(iv3)
      acd27(15)=abb27(32)
      acd27(16)=spval4e1(iv3)
      acd27(17)=abb27(36)
      acd27(18)=spvae1l4(iv3)
      acd27(19)=abb27(34)
      acd27(20)=d(iv1,iv3)
      acd27(21)=qshift(iv2)
      acd27(22)=spvak1e2(iv2)
      acd27(23)=spvae2k1(iv2)
      acd27(24)=spvak2e1(iv2)
      acd27(25)=spvae1k2(iv2)
      acd27(26)=spval3e1(iv2)
      acd27(27)=spvae1l3(iv2)
      acd27(28)=spval4e1(iv2)
      acd27(29)=spvae1l4(iv2)
      acd27(30)=d(iv2,iv3)
      acd27(31)=qshift(iv1)
      acd27(32)=spvak1e2(iv1)
      acd27(33)=spvae2k1(iv1)
      acd27(34)=spvak2e1(iv1)
      acd27(35)=spvae1k2(iv1)
      acd27(36)=spval3e1(iv1)
      acd27(37)=spvae1l3(iv1)
      acd27(38)=spval4e1(iv1)
      acd27(39)=spvae1l4(iv1)
      acd27(40)=4.0_ki*acd27(3)
      acd27(41)=-acd27(2)*acd27(40)
      acd27(42)=acd27(4)*acd27(5)
      acd27(43)=acd27(6)*acd27(7)
      acd27(44)=acd27(8)*acd27(9)
      acd27(45)=acd27(10)*acd27(11)
      acd27(46)=acd27(12)*acd27(13)
      acd27(47)=acd27(14)*acd27(15)
      acd27(48)=acd27(16)*acd27(17)
      acd27(49)=acd27(18)*acd27(19)
      acd27(41)=acd27(49)+acd27(48)+acd27(47)+acd27(46)+acd27(45)+acd27(44)+acd&
      &27(43)+acd27(41)+acd27(42)
      acd27(41)=acd27(1)*acd27(41)
      acd27(42)=-acd27(21)*acd27(40)
      acd27(43)=acd27(22)*acd27(5)
      acd27(44)=acd27(23)*acd27(7)
      acd27(45)=acd27(24)*acd27(9)
      acd27(46)=acd27(25)*acd27(11)
      acd27(47)=acd27(26)*acd27(13)
      acd27(48)=acd27(27)*acd27(15)
      acd27(49)=acd27(28)*acd27(17)
      acd27(50)=acd27(29)*acd27(19)
      acd27(42)=acd27(50)+acd27(49)+acd27(48)+acd27(47)+acd27(46)+acd27(45)+acd&
      &27(44)+acd27(43)+acd27(42)
      acd27(42)=acd27(20)*acd27(42)
      acd27(40)=-acd27(31)*acd27(40)
      acd27(43)=acd27(32)*acd27(5)
      acd27(44)=acd27(33)*acd27(7)
      acd27(45)=acd27(34)*acd27(9)
      acd27(46)=acd27(35)*acd27(11)
      acd27(47)=acd27(36)*acd27(13)
      acd27(48)=acd27(37)*acd27(15)
      acd27(49)=acd27(38)*acd27(17)
      acd27(50)=acd27(39)*acd27(19)
      acd27(40)=acd27(50)+acd27(49)+acd27(48)+acd27(47)+acd27(46)+acd27(45)+acd&
      &27(44)+acd27(43)+acd27(40)
      acd27(40)=acd27(30)*acd27(40)
      acd27(40)=acd27(40)+acd27(42)+acd27(41)
      brack=2.0_ki*acd27(40)
   end function brack_4
!---#] function brack_4:
!---#[ function brack_5:
   function brack_5(Q, mu2) result(brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd27_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki), dimension(10) :: acd27
      complex(ki) :: brack
      acd27(1)=d(iv1,iv2)
      acd27(2)=d(iv3,iv4)
      acd27(3)=abb27(26)
      acd27(4)=d(iv1,iv3)
      acd27(5)=d(iv2,iv4)
      acd27(6)=d(iv1,iv4)
      acd27(7)=d(iv2,iv3)
      acd27(8)=acd27(2)*acd27(1)
      acd27(9)=acd27(5)*acd27(4)
      acd27(10)=acd27(7)*acd27(6)
      acd27(8)=acd27(10)+acd27(8)+acd27(9)
      brack=8.0_ki*acd27(8)*acd27(3)
   end function brack_5
!---#] function brack_5:
!---#[ function derivative:
   function derivative(mu2,i1,i2,i3,i4) result(numerator)
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd27_0h0
      implicit none
      complex(ki), intent(in) :: mu2
      integer, intent(in), optional :: i1
      integer, intent(in), optional :: i2
      integer, intent(in), optional :: i3
      integer, intent(in), optional :: i4
      complex(ki) :: numerator
      complex(ki) :: loc
      integer :: t1
      integer :: deg
      complex(ki), dimension(4), parameter :: Q = (/ (0.0_ki,0.0_ki),(0.0_ki,0.&
      &0_ki),(0.0_ki,0.0_ki),(0.0_ki,0.0_ki)/)
      qshift = k3+k4
      numerator = 0.0_ki
      deg = 0
      if(present(i1)) then
          iv1=i1
          deg=1
      else
          iv1=1
      end if
      if(present(i2)) then
          iv2=i2
          deg=2
      else
          iv2=1
      end if
      if(present(i3)) then
          iv3=i3
          deg=3
      else
          iv3=1
      end if
      if(present(i4)) then
          iv4=i4
          deg=4
      else
          iv4=1
      end if
      t1 = 0
      if(deg.eq.0) then
         numerator = cond(epspow.eq.t1,brack_1,Q,mu2)
         return
      end if
      if(deg.eq.1) then
         numerator = cond(epspow.eq.t1,brack_2,Q,mu2)
         return
      end if
      if(deg.eq.2) then
         numerator = cond(epspow.eq.t1,brack_3,Q,mu2)
         return
      end if
      if(deg.eq.3) then
         numerator = cond(epspow.eq.t1,brack_4,Q,mu2)
         return
      end if
      if(deg.eq.4) then
         numerator = cond(epspow.eq.t1,brack_5,Q,mu2)
         return
      end if
   end function derivative
!---#] function derivative:
end module     p0_gg_hhh_d27_0h0l1d
