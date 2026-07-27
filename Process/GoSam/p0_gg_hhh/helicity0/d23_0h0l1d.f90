module     p0_gg_hhh_d23_0h0l1d
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d23_0h0l1 &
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
      use p0_gg_hhh_abbrevd23_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki), dimension(57) :: acd23
      complex(ki) :: brack
      acd23(1)=dotproduct(qshift,qshift)
      acd23(2)=abb23(36)
      acd23(3)=dotproduct(qshift,spvak1e1)
      acd23(4)=abb23(31)
      acd23(5)=dotproduct(qshift,spvae1k1)
      acd23(6)=abb23(26)
      acd23(7)=dotproduct(qshift,spvak1e2)
      acd23(8)=abb23(21)
      acd23(9)=dotproduct(qshift,spvae2k1)
      acd23(10)=abb23(6)
      acd23(11)=dotproduct(qshift,spvak2e1)
      acd23(12)=abb23(44)
      acd23(13)=dotproduct(qshift,spvae1k2)
      acd23(14)=abb23(41)
      acd23(15)=dotproduct(qshift,spval3e1)
      acd23(16)=abb23(33)
      acd23(17)=dotproduct(qshift,spvae1l3)
      acd23(18)=abb23(29)
      acd23(19)=abb23(9)
      acd23(20)=abb23(5)
      acd23(21)=abb23(37)
      acd23(22)=abb23(35)
      acd23(23)=abb23(24)
      acd23(24)=abb23(20)
      acd23(25)=abb23(34)
      acd23(26)=abb23(30)
      acd23(27)=abb23(14)
      acd23(28)=abb23(40)
      acd23(29)=abb23(8)
      acd23(30)=abb23(32)
      acd23(31)=abb23(28)
      acd23(32)=abb23(19)
      acd23(33)=abb23(18)
      acd23(34)=abb23(13)
      acd23(35)=abb23(15)
      acd23(36)=abb23(23)
      acd23(37)=abb23(25)
      acd23(38)=abb23(38)
      acd23(39)=abb23(27)
      acd23(40)=abb23(22)
      acd23(41)=dotproduct(qshift,spvae1e2)
      acd23(42)=dotproduct(qshift,spvae2e1)
      acd23(43)=abb23(16)
      acd23(44)=abb23(17)
      acd23(45)=abb23(12)
      acd23(46)=abb23(10)
      acd23(47)=-acd23(13)*acd23(14)
      acd23(48)=-acd23(11)*acd23(12)
      acd23(49)=-acd23(9)*acd23(10)
      acd23(50)=-acd23(7)*acd23(8)
      acd23(51)=-acd23(5)*acd23(6)
      acd23(52)=-acd23(3)*acd23(4)
      acd23(53)=-acd23(17)*acd23(18)
      acd23(54)=-acd23(15)*acd23(16)
      acd23(55)=acd23(1)*acd23(2)
      acd23(47)=acd23(55)+acd23(54)+acd23(53)+acd23(52)+acd23(51)+acd23(50)+acd&
      &23(49)+acd23(48)+acd23(19)+acd23(47)
      acd23(47)=acd23(1)*acd23(47)
      acd23(48)=acd23(13)*acd23(36)
      acd23(49)=acd23(9)*acd23(32)
      acd23(50)=acd23(5)*acd23(26)
      acd23(51)=acd23(17)*acd23(38)
      acd23(48)=acd23(51)+acd23(50)+acd23(49)-acd23(39)+acd23(48)
      acd23(48)=acd23(15)*acd23(48)
      acd23(49)=acd23(11)*acd23(34)
      acd23(50)=acd23(7)*acd23(29)
      acd23(51)=acd23(3)*acd23(22)
      acd23(49)=acd23(51)+acd23(50)-acd23(40)+acd23(49)
      acd23(49)=acd23(17)*acd23(49)
      acd23(50)=acd23(11)*acd23(25)
      acd23(51)=acd23(7)*acd23(24)
      acd23(50)=acd23(51)-acd23(27)+acd23(50)
      acd23(50)=acd23(5)*acd23(50)
      acd23(51)=acd23(13)*acd23(21)
      acd23(52)=acd23(9)*acd23(20)
      acd23(51)=acd23(52)-acd23(23)+acd23(51)
      acd23(51)=acd23(3)*acd23(51)
      acd23(52)=-acd23(42)*acd23(45)
      acd23(53)=acd23(42)*acd23(43)
      acd23(53)=-acd23(44)+acd23(53)
      acd23(53)=acd23(41)*acd23(53)
      acd23(54)=-acd23(13)*acd23(37)
      acd23(55)=-acd23(11)*acd23(35)
      acd23(56)=acd23(11)*acd23(31)
      acd23(56)=-acd23(33)+acd23(56)
      acd23(56)=acd23(9)*acd23(56)
      acd23(57)=acd23(13)*acd23(28)
      acd23(57)=-acd23(30)+acd23(57)
      acd23(57)=acd23(7)*acd23(57)
      brack=acd23(46)+acd23(47)+acd23(48)+acd23(49)+acd23(50)+acd23(51)+acd23(5&
      &2)+acd23(53)+acd23(54)+acd23(55)+acd23(56)+acd23(57)
   end function brack_1
!---#] function brack_1:
!---#[ function brack_2:
   function brack_2(Q, mu2) result(brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd23_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki), dimension(70) :: acd23
      complex(ki) :: brack
      acd23(1)=qshift(iv1)
      acd23(2)=dotproduct(qshift,qshift)
      acd23(3)=abb23(36)
      acd23(4)=dotproduct(qshift,spvak1e1)
      acd23(5)=abb23(31)
      acd23(6)=dotproduct(qshift,spvae1k1)
      acd23(7)=abb23(26)
      acd23(8)=dotproduct(qshift,spvak1e2)
      acd23(9)=abb23(21)
      acd23(10)=dotproduct(qshift,spvae2k1)
      acd23(11)=abb23(6)
      acd23(12)=dotproduct(qshift,spvak2e1)
      acd23(13)=abb23(44)
      acd23(14)=dotproduct(qshift,spvae1k2)
      acd23(15)=abb23(41)
      acd23(16)=dotproduct(qshift,spval3e1)
      acd23(17)=abb23(33)
      acd23(18)=dotproduct(qshift,spvae1l3)
      acd23(19)=abb23(29)
      acd23(20)=abb23(9)
      acd23(21)=spvak1e1(iv1)
      acd23(22)=abb23(5)
      acd23(23)=abb23(37)
      acd23(24)=abb23(35)
      acd23(25)=abb23(24)
      acd23(26)=spvae1k1(iv1)
      acd23(27)=abb23(20)
      acd23(28)=abb23(34)
      acd23(29)=abb23(30)
      acd23(30)=abb23(14)
      acd23(31)=spvak1e2(iv1)
      acd23(32)=abb23(40)
      acd23(33)=abb23(8)
      acd23(34)=abb23(32)
      acd23(35)=spvae2k1(iv1)
      acd23(36)=abb23(28)
      acd23(37)=abb23(19)
      acd23(38)=abb23(18)
      acd23(39)=spvak2e1(iv1)
      acd23(40)=abb23(13)
      acd23(41)=abb23(15)
      acd23(42)=spvae1k2(iv1)
      acd23(43)=abb23(23)
      acd23(44)=abb23(25)
      acd23(45)=spval3e1(iv1)
      acd23(46)=abb23(38)
      acd23(47)=abb23(27)
      acd23(48)=spvae1l3(iv1)
      acd23(49)=abb23(22)
      acd23(50)=spvae1e2(iv1)
      acd23(51)=dotproduct(qshift,spvae2e1)
      acd23(52)=abb23(16)
      acd23(53)=abb23(17)
      acd23(54)=spvae2e1(iv1)
      acd23(55)=dotproduct(qshift,spvae1e2)
      acd23(56)=abb23(12)
      acd23(57)=-acd23(14)*acd23(15)
      acd23(58)=-acd23(12)*acd23(13)
      acd23(59)=-acd23(10)*acd23(11)
      acd23(60)=-acd23(8)*acd23(9)
      acd23(61)=-acd23(6)*acd23(7)
      acd23(62)=-acd23(4)*acd23(5)
      acd23(63)=-acd23(18)*acd23(19)
      acd23(64)=-acd23(16)*acd23(17)
      acd23(65)=acd23(2)*acd23(3)
      acd23(57)=2.0_ki*acd23(65)+acd23(64)+acd23(63)+acd23(62)+acd23(61)+acd23(&
      &60)+acd23(59)+acd23(58)+acd23(20)+acd23(57)
      acd23(57)=acd23(1)*acd23(57)
      acd23(58)=-acd23(42)*acd23(15)
      acd23(59)=-acd23(39)*acd23(13)
      acd23(60)=-acd23(35)*acd23(11)
      acd23(61)=-acd23(31)*acd23(9)
      acd23(62)=-acd23(26)*acd23(7)
      acd23(63)=-acd23(21)*acd23(5)
      acd23(64)=-acd23(48)*acd23(19)
      acd23(65)=-acd23(45)*acd23(17)
      acd23(58)=acd23(65)+acd23(64)+acd23(63)+acd23(62)+acd23(61)+acd23(60)+acd&
      &23(58)+acd23(59)
      acd23(58)=acd23(2)*acd23(58)
      acd23(59)=acd23(12)*acd23(40)
      acd23(60)=acd23(8)*acd23(33)
      acd23(61)=acd23(4)*acd23(24)
      acd23(62)=acd23(16)*acd23(46)
      acd23(59)=acd23(62)+acd23(61)+acd23(60)-acd23(49)+acd23(59)
      acd23(59)=acd23(48)*acd23(59)
      acd23(60)=acd23(14)*acd23(43)
      acd23(61)=acd23(10)*acd23(37)
      acd23(62)=acd23(6)*acd23(29)
      acd23(63)=acd23(18)*acd23(46)
      acd23(60)=acd23(63)+acd23(62)+acd23(61)-acd23(47)+acd23(60)
      acd23(60)=acd23(45)*acd23(60)
      acd23(61)=acd23(39)*acd23(40)
      acd23(62)=acd23(31)*acd23(33)
      acd23(63)=acd23(21)*acd23(24)
      acd23(61)=acd23(63)+acd23(61)+acd23(62)
      acd23(61)=acd23(18)*acd23(61)
      acd23(62)=acd23(42)*acd23(43)
      acd23(63)=acd23(35)*acd23(37)
      acd23(64)=acd23(26)*acd23(29)
      acd23(62)=acd23(64)+acd23(62)+acd23(63)
      acd23(62)=acd23(16)*acd23(62)
      acd23(63)=acd23(8)*acd23(32)
      acd23(64)=acd23(4)*acd23(23)
      acd23(63)=acd23(64)-acd23(44)+acd23(63)
      acd23(63)=acd23(42)*acd23(63)
      acd23(64)=acd23(10)*acd23(36)
      acd23(65)=acd23(6)*acd23(28)
      acd23(64)=acd23(65)-acd23(41)+acd23(64)
      acd23(64)=acd23(39)*acd23(64)
      acd23(65)=acd23(12)*acd23(36)
      acd23(66)=acd23(4)*acd23(22)
      acd23(65)=acd23(66)-acd23(38)+acd23(65)
      acd23(65)=acd23(35)*acd23(65)
      acd23(66)=acd23(14)*acd23(32)
      acd23(67)=acd23(6)*acd23(27)
      acd23(66)=acd23(67)-acd23(34)+acd23(66)
      acd23(66)=acd23(31)*acd23(66)
      acd23(67)=acd23(12)*acd23(28)
      acd23(68)=acd23(8)*acd23(27)
      acd23(67)=acd23(68)-acd23(30)+acd23(67)
      acd23(67)=acd23(26)*acd23(67)
      acd23(68)=acd23(14)*acd23(23)
      acd23(69)=acd23(10)*acd23(22)
      acd23(68)=acd23(69)-acd23(25)+acd23(68)
      acd23(68)=acd23(21)*acd23(68)
      acd23(69)=acd23(52)*acd23(55)
      acd23(69)=-acd23(56)+acd23(69)
      acd23(69)=acd23(54)*acd23(69)
      acd23(70)=acd23(52)*acd23(51)
      acd23(70)=-acd23(53)+acd23(70)
      acd23(70)=acd23(50)*acd23(70)
      brack=2.0_ki*acd23(57)+acd23(58)+acd23(59)+acd23(60)+acd23(61)+acd23(62)+&
      &acd23(63)+acd23(64)+acd23(65)+acd23(66)+acd23(67)+acd23(68)+acd23(69)+ac&
      &d23(70)
   end function brack_2
!---#] function brack_2:
!---#[ function brack_3:
   function brack_3(Q, mu2) result(brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd23_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki), dimension(69) :: acd23
      complex(ki) :: brack
      acd23(1)=d(iv1,iv2)
      acd23(2)=dotproduct(qshift,qshift)
      acd23(3)=abb23(36)
      acd23(4)=dotproduct(qshift,spvak1e1)
      acd23(5)=abb23(31)
      acd23(6)=dotproduct(qshift,spvae1k1)
      acd23(7)=abb23(26)
      acd23(8)=dotproduct(qshift,spvak1e2)
      acd23(9)=abb23(21)
      acd23(10)=dotproduct(qshift,spvae2k1)
      acd23(11)=abb23(6)
      acd23(12)=dotproduct(qshift,spvak2e1)
      acd23(13)=abb23(44)
      acd23(14)=dotproduct(qshift,spvae1k2)
      acd23(15)=abb23(41)
      acd23(16)=dotproduct(qshift,spval3e1)
      acd23(17)=abb23(33)
      acd23(18)=dotproduct(qshift,spvae1l3)
      acd23(19)=abb23(29)
      acd23(20)=abb23(9)
      acd23(21)=qshift(iv1)
      acd23(22)=qshift(iv2)
      acd23(23)=spvak1e1(iv2)
      acd23(24)=spvae1k1(iv2)
      acd23(25)=spvak1e2(iv2)
      acd23(26)=spvae2k1(iv2)
      acd23(27)=spvak2e1(iv2)
      acd23(28)=spvae1k2(iv2)
      acd23(29)=spval3e1(iv2)
      acd23(30)=spvae1l3(iv2)
      acd23(31)=spvak1e1(iv1)
      acd23(32)=spvae1k1(iv1)
      acd23(33)=spvak1e2(iv1)
      acd23(34)=spvae2k1(iv1)
      acd23(35)=spvak2e1(iv1)
      acd23(36)=spvae1k2(iv1)
      acd23(37)=spval3e1(iv1)
      acd23(38)=spvae1l3(iv1)
      acd23(39)=abb23(5)
      acd23(40)=abb23(37)
      acd23(41)=abb23(35)
      acd23(42)=abb23(20)
      acd23(43)=abb23(34)
      acd23(44)=abb23(30)
      acd23(45)=abb23(40)
      acd23(46)=abb23(8)
      acd23(47)=abb23(28)
      acd23(48)=abb23(19)
      acd23(49)=abb23(13)
      acd23(50)=abb23(23)
      acd23(51)=abb23(38)
      acd23(52)=spvae1e2(iv1)
      acd23(53)=spvae2e1(iv2)
      acd23(54)=abb23(16)
      acd23(55)=spvae1e2(iv2)
      acd23(56)=spvae2e1(iv1)
      acd23(57)=-acd23(28)*acd23(15)
      acd23(58)=-acd23(27)*acd23(13)
      acd23(59)=-acd23(26)*acd23(11)
      acd23(60)=-acd23(25)*acd23(9)
      acd23(61)=-acd23(24)*acd23(7)
      acd23(62)=-acd23(23)*acd23(5)
      acd23(63)=-acd23(30)*acd23(19)
      acd23(64)=-acd23(29)*acd23(17)
      acd23(65)=acd23(22)*acd23(3)
      acd23(57)=4.0_ki*acd23(65)+acd23(64)+acd23(63)+acd23(62)+acd23(61)+acd23(&
      &60)+acd23(59)+acd23(57)+acd23(58)
      acd23(57)=acd23(21)*acd23(57)
      acd23(58)=acd23(3)*acd23(2)
      acd23(59)=-acd23(19)*acd23(18)
      acd23(60)=-acd23(17)*acd23(16)
      acd23(61)=-acd23(15)*acd23(14)
      acd23(62)=-acd23(13)*acd23(12)
      acd23(63)=-acd23(11)*acd23(10)
      acd23(64)=-acd23(9)*acd23(8)
      acd23(65)=-acd23(7)*acd23(6)
      acd23(66)=-acd23(5)*acd23(4)
      acd23(58)=acd23(66)+acd23(65)+acd23(64)+acd23(63)+acd23(62)+acd23(61)+acd&
      &23(60)+acd23(59)+acd23(20)+2.0_ki*acd23(58)
      acd23(58)=acd23(1)*acd23(58)
      acd23(59)=-acd23(36)*acd23(15)
      acd23(60)=-acd23(35)*acd23(13)
      acd23(61)=-acd23(34)*acd23(11)
      acd23(62)=-acd23(33)*acd23(9)
      acd23(63)=-acd23(32)*acd23(7)
      acd23(64)=-acd23(31)*acd23(5)
      acd23(65)=-acd23(38)*acd23(19)
      acd23(66)=-acd23(37)*acd23(17)
      acd23(59)=acd23(66)+acd23(65)+acd23(64)+acd23(63)+acd23(62)+acd23(61)+acd&
      &23(59)+acd23(60)
      acd23(59)=acd23(22)*acd23(59)
      acd23(57)=acd23(58)+acd23(59)+acd23(57)
      acd23(58)=acd23(35)*acd23(49)
      acd23(59)=acd23(33)*acd23(46)
      acd23(60)=acd23(31)*acd23(41)
      acd23(61)=acd23(37)*acd23(51)
      acd23(58)=acd23(61)+acd23(60)+acd23(58)+acd23(59)
      acd23(58)=acd23(30)*acd23(58)
      acd23(59)=acd23(36)*acd23(50)
      acd23(60)=acd23(34)*acd23(48)
      acd23(61)=acd23(32)*acd23(44)
      acd23(62)=acd23(38)*acd23(51)
      acd23(59)=acd23(62)+acd23(61)+acd23(59)+acd23(60)
      acd23(59)=acd23(29)*acd23(59)
      acd23(60)=acd23(27)*acd23(49)
      acd23(61)=acd23(25)*acd23(46)
      acd23(62)=acd23(23)*acd23(41)
      acd23(60)=acd23(62)+acd23(60)+acd23(61)
      acd23(60)=acd23(38)*acd23(60)
      acd23(61)=acd23(28)*acd23(50)
      acd23(62)=acd23(26)*acd23(48)
      acd23(63)=acd23(24)*acd23(44)
      acd23(61)=acd23(63)+acd23(61)+acd23(62)
      acd23(61)=acd23(37)*acd23(61)
      acd23(62)=acd23(55)*acd23(56)
      acd23(63)=acd23(52)*acd23(53)
      acd23(62)=acd23(62)+acd23(63)
      acd23(62)=acd23(54)*acd23(62)
      acd23(63)=acd23(33)*acd23(45)
      acd23(64)=acd23(31)*acd23(40)
      acd23(63)=acd23(63)+acd23(64)
      acd23(63)=acd23(28)*acd23(63)
      acd23(64)=acd23(34)*acd23(47)
      acd23(65)=acd23(32)*acd23(43)
      acd23(64)=acd23(64)+acd23(65)
      acd23(64)=acd23(27)*acd23(64)
      acd23(65)=acd23(35)*acd23(47)
      acd23(66)=acd23(31)*acd23(39)
      acd23(65)=acd23(65)+acd23(66)
      acd23(65)=acd23(26)*acd23(65)
      acd23(66)=acd23(36)*acd23(45)
      acd23(67)=acd23(32)*acd23(42)
      acd23(66)=acd23(66)+acd23(67)
      acd23(66)=acd23(25)*acd23(66)
      acd23(67)=acd23(35)*acd23(43)
      acd23(68)=acd23(33)*acd23(42)
      acd23(67)=acd23(67)+acd23(68)
      acd23(67)=acd23(24)*acd23(67)
      acd23(68)=acd23(36)*acd23(40)
      acd23(69)=acd23(34)*acd23(39)
      acd23(68)=acd23(68)+acd23(69)
      acd23(68)=acd23(23)*acd23(68)
      brack=2.0_ki*acd23(57)+acd23(58)+acd23(59)+acd23(60)+acd23(61)+acd23(62)+&
      &acd23(63)+acd23(64)+acd23(65)+acd23(66)+acd23(67)+acd23(68)
   end function brack_3
!---#] function brack_3:
!---#[ function brack_4:
   function brack_4(Q, mu2) result(brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd23_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki), dimension(50) :: acd23
      complex(ki) :: brack
      acd23(1)=d(iv1,iv2)
      acd23(2)=qshift(iv3)
      acd23(3)=abb23(36)
      acd23(4)=spvak1e1(iv3)
      acd23(5)=abb23(31)
      acd23(6)=spvae1k1(iv3)
      acd23(7)=abb23(26)
      acd23(8)=spvak1e2(iv3)
      acd23(9)=abb23(21)
      acd23(10)=spvae2k1(iv3)
      acd23(11)=abb23(6)
      acd23(12)=spvak2e1(iv3)
      acd23(13)=abb23(44)
      acd23(14)=spvae1k2(iv3)
      acd23(15)=abb23(41)
      acd23(16)=spval3e1(iv3)
      acd23(17)=abb23(33)
      acd23(18)=spvae1l3(iv3)
      acd23(19)=abb23(29)
      acd23(20)=d(iv1,iv3)
      acd23(21)=qshift(iv2)
      acd23(22)=spvak1e1(iv2)
      acd23(23)=spvae1k1(iv2)
      acd23(24)=spvak1e2(iv2)
      acd23(25)=spvae2k1(iv2)
      acd23(26)=spvak2e1(iv2)
      acd23(27)=spvae1k2(iv2)
      acd23(28)=spval3e1(iv2)
      acd23(29)=spvae1l3(iv2)
      acd23(30)=d(iv2,iv3)
      acd23(31)=qshift(iv1)
      acd23(32)=spvak1e1(iv1)
      acd23(33)=spvae1k1(iv1)
      acd23(34)=spvak1e2(iv1)
      acd23(35)=spvae2k1(iv1)
      acd23(36)=spvak2e1(iv1)
      acd23(37)=spvae1k2(iv1)
      acd23(38)=spval3e1(iv1)
      acd23(39)=spvae1l3(iv1)
      acd23(40)=4.0_ki*acd23(3)
      acd23(41)=acd23(2)*acd23(40)
      acd23(42)=-acd23(4)*acd23(5)
      acd23(43)=-acd23(6)*acd23(7)
      acd23(44)=-acd23(8)*acd23(9)
      acd23(45)=-acd23(10)*acd23(11)
      acd23(46)=-acd23(12)*acd23(13)
      acd23(47)=-acd23(14)*acd23(15)
      acd23(48)=-acd23(16)*acd23(17)
      acd23(49)=-acd23(18)*acd23(19)
      acd23(41)=acd23(49)+acd23(48)+acd23(47)+acd23(46)+acd23(45)+acd23(44)+acd&
      &23(43)+acd23(41)+acd23(42)
      acd23(41)=acd23(1)*acd23(41)
      acd23(42)=acd23(21)*acd23(40)
      acd23(43)=-acd23(22)*acd23(5)
      acd23(44)=-acd23(23)*acd23(7)
      acd23(45)=-acd23(24)*acd23(9)
      acd23(46)=-acd23(25)*acd23(11)
      acd23(47)=-acd23(26)*acd23(13)
      acd23(48)=-acd23(27)*acd23(15)
      acd23(49)=-acd23(28)*acd23(17)
      acd23(50)=-acd23(29)*acd23(19)
      acd23(42)=acd23(50)+acd23(49)+acd23(48)+acd23(47)+acd23(46)+acd23(45)+acd&
      &23(44)+acd23(43)+acd23(42)
      acd23(42)=acd23(20)*acd23(42)
      acd23(40)=acd23(31)*acd23(40)
      acd23(43)=-acd23(32)*acd23(5)
      acd23(44)=-acd23(33)*acd23(7)
      acd23(45)=-acd23(34)*acd23(9)
      acd23(46)=-acd23(35)*acd23(11)
      acd23(47)=-acd23(36)*acd23(13)
      acd23(48)=-acd23(37)*acd23(15)
      acd23(49)=-acd23(38)*acd23(17)
      acd23(50)=-acd23(39)*acd23(19)
      acd23(40)=acd23(50)+acd23(49)+acd23(48)+acd23(47)+acd23(46)+acd23(45)+acd&
      &23(44)+acd23(43)+acd23(40)
      acd23(40)=acd23(30)*acd23(40)
      acd23(40)=acd23(40)+acd23(42)+acd23(41)
      brack=2.0_ki*acd23(40)
   end function brack_4
!---#] function brack_4:
!---#[ function brack_5:
   function brack_5(Q, mu2) result(brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd23_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki), dimension(10) :: acd23
      complex(ki) :: brack
      acd23(1)=d(iv1,iv2)
      acd23(2)=d(iv3,iv4)
      acd23(3)=abb23(36)
      acd23(4)=d(iv1,iv3)
      acd23(5)=d(iv2,iv4)
      acd23(6)=d(iv1,iv4)
      acd23(7)=d(iv2,iv3)
      acd23(8)=acd23(2)*acd23(1)
      acd23(9)=acd23(5)*acd23(4)
      acd23(10)=acd23(7)*acd23(6)
      acd23(8)=acd23(10)+acd23(8)+acd23(9)
      brack=8.0_ki*acd23(8)*acd23(3)
   end function brack_5
!---#] function brack_5:
!---#[ function derivative:
   function derivative(mu2,i1,i2,i3,i4) result(numerator)
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd23_0h0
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
      qshift = -k2+k4+k5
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
end module     p0_gg_hhh_d23_0h0l1d
