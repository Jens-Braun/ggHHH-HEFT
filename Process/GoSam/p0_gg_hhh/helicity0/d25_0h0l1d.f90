module     p0_gg_hhh_d25_0h0l1d
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d25_0h0l1 &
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
      use p0_gg_hhh_abbrevd25_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki), dimension(57) :: acd25
      complex(ki) :: brack
      acd25(1)=dotproduct(qshift,qshift)
      acd25(2)=abb25(36)
      acd25(3)=dotproduct(qshift,spvak1e1)
      acd25(4)=abb25(31)
      acd25(5)=dotproduct(qshift,spvae1k1)
      acd25(6)=abb25(26)
      acd25(7)=dotproduct(qshift,spvak1e2)
      acd25(8)=abb25(21)
      acd25(9)=dotproduct(qshift,spvae2k1)
      acd25(10)=abb25(6)
      acd25(11)=dotproduct(qshift,spvak2e1)
      acd25(12)=abb25(44)
      acd25(13)=dotproduct(qshift,spvae1k2)
      acd25(14)=abb25(41)
      acd25(15)=dotproduct(qshift,spval4e1)
      acd25(16)=abb25(33)
      acd25(17)=dotproduct(qshift,spvae1l4)
      acd25(18)=abb25(29)
      acd25(19)=abb25(9)
      acd25(20)=abb25(5)
      acd25(21)=abb25(37)
      acd25(22)=abb25(35)
      acd25(23)=abb25(24)
      acd25(24)=abb25(20)
      acd25(25)=abb25(34)
      acd25(26)=abb25(30)
      acd25(27)=abb25(14)
      acd25(28)=abb25(40)
      acd25(29)=abb25(8)
      acd25(30)=abb25(32)
      acd25(31)=abb25(28)
      acd25(32)=abb25(19)
      acd25(33)=abb25(18)
      acd25(34)=abb25(13)
      acd25(35)=abb25(15)
      acd25(36)=abb25(23)
      acd25(37)=abb25(25)
      acd25(38)=abb25(38)
      acd25(39)=abb25(27)
      acd25(40)=abb25(22)
      acd25(41)=dotproduct(qshift,spvae1e2)
      acd25(42)=dotproduct(qshift,spvae2e1)
      acd25(43)=abb25(16)
      acd25(44)=abb25(17)
      acd25(45)=abb25(12)
      acd25(46)=abb25(10)
      acd25(47)=-acd25(13)*acd25(14)
      acd25(48)=-acd25(11)*acd25(12)
      acd25(49)=-acd25(9)*acd25(10)
      acd25(50)=-acd25(7)*acd25(8)
      acd25(51)=-acd25(5)*acd25(6)
      acd25(52)=-acd25(3)*acd25(4)
      acd25(53)=-acd25(17)*acd25(18)
      acd25(54)=-acd25(15)*acd25(16)
      acd25(55)=acd25(1)*acd25(2)
      acd25(47)=acd25(55)+acd25(54)+acd25(53)+acd25(52)+acd25(51)+acd25(50)+acd&
      &25(49)+acd25(48)+acd25(19)+acd25(47)
      acd25(47)=acd25(1)*acd25(47)
      acd25(48)=acd25(13)*acd25(36)
      acd25(49)=acd25(9)*acd25(32)
      acd25(50)=acd25(5)*acd25(26)
      acd25(51)=acd25(17)*acd25(38)
      acd25(48)=acd25(51)+acd25(50)+acd25(49)-acd25(39)+acd25(48)
      acd25(48)=acd25(15)*acd25(48)
      acd25(49)=acd25(11)*acd25(34)
      acd25(50)=acd25(7)*acd25(29)
      acd25(51)=acd25(3)*acd25(22)
      acd25(49)=acd25(51)+acd25(50)-acd25(40)+acd25(49)
      acd25(49)=acd25(17)*acd25(49)
      acd25(50)=acd25(11)*acd25(25)
      acd25(51)=acd25(7)*acd25(24)
      acd25(50)=acd25(51)-acd25(27)+acd25(50)
      acd25(50)=acd25(5)*acd25(50)
      acd25(51)=acd25(13)*acd25(21)
      acd25(52)=acd25(9)*acd25(20)
      acd25(51)=acd25(52)-acd25(23)+acd25(51)
      acd25(51)=acd25(3)*acd25(51)
      acd25(52)=-acd25(42)*acd25(45)
      acd25(53)=acd25(42)*acd25(43)
      acd25(53)=-acd25(44)+acd25(53)
      acd25(53)=acd25(41)*acd25(53)
      acd25(54)=-acd25(13)*acd25(37)
      acd25(55)=-acd25(11)*acd25(35)
      acd25(56)=acd25(11)*acd25(31)
      acd25(56)=-acd25(33)+acd25(56)
      acd25(56)=acd25(9)*acd25(56)
      acd25(57)=acd25(13)*acd25(28)
      acd25(57)=-acd25(30)+acd25(57)
      acd25(57)=acd25(7)*acd25(57)
      brack=acd25(46)+acd25(47)+acd25(48)+acd25(49)+acd25(50)+acd25(51)+acd25(5&
      &2)+acd25(53)+acd25(54)+acd25(55)+acd25(56)+acd25(57)
   end function brack_1
!---#] function brack_1:
!---#[ function brack_2:
   function brack_2(Q, mu2) result(brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd25_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki), dimension(70) :: acd25
      complex(ki) :: brack
      acd25(1)=qshift(iv1)
      acd25(2)=dotproduct(qshift,qshift)
      acd25(3)=abb25(36)
      acd25(4)=dotproduct(qshift,spvak1e1)
      acd25(5)=abb25(31)
      acd25(6)=dotproduct(qshift,spvae1k1)
      acd25(7)=abb25(26)
      acd25(8)=dotproduct(qshift,spvak1e2)
      acd25(9)=abb25(21)
      acd25(10)=dotproduct(qshift,spvae2k1)
      acd25(11)=abb25(6)
      acd25(12)=dotproduct(qshift,spvak2e1)
      acd25(13)=abb25(44)
      acd25(14)=dotproduct(qshift,spvae1k2)
      acd25(15)=abb25(41)
      acd25(16)=dotproduct(qshift,spval4e1)
      acd25(17)=abb25(33)
      acd25(18)=dotproduct(qshift,spvae1l4)
      acd25(19)=abb25(29)
      acd25(20)=abb25(9)
      acd25(21)=spvak1e1(iv1)
      acd25(22)=abb25(5)
      acd25(23)=abb25(37)
      acd25(24)=abb25(35)
      acd25(25)=abb25(24)
      acd25(26)=spvae1k1(iv1)
      acd25(27)=abb25(20)
      acd25(28)=abb25(34)
      acd25(29)=abb25(30)
      acd25(30)=abb25(14)
      acd25(31)=spvak1e2(iv1)
      acd25(32)=abb25(40)
      acd25(33)=abb25(8)
      acd25(34)=abb25(32)
      acd25(35)=spvae2k1(iv1)
      acd25(36)=abb25(28)
      acd25(37)=abb25(19)
      acd25(38)=abb25(18)
      acd25(39)=spvak2e1(iv1)
      acd25(40)=abb25(13)
      acd25(41)=abb25(15)
      acd25(42)=spvae1k2(iv1)
      acd25(43)=abb25(23)
      acd25(44)=abb25(25)
      acd25(45)=spval4e1(iv1)
      acd25(46)=abb25(38)
      acd25(47)=abb25(27)
      acd25(48)=spvae1l4(iv1)
      acd25(49)=abb25(22)
      acd25(50)=spvae1e2(iv1)
      acd25(51)=dotproduct(qshift,spvae2e1)
      acd25(52)=abb25(16)
      acd25(53)=abb25(17)
      acd25(54)=spvae2e1(iv1)
      acd25(55)=dotproduct(qshift,spvae1e2)
      acd25(56)=abb25(12)
      acd25(57)=-acd25(14)*acd25(15)
      acd25(58)=-acd25(12)*acd25(13)
      acd25(59)=-acd25(10)*acd25(11)
      acd25(60)=-acd25(8)*acd25(9)
      acd25(61)=-acd25(6)*acd25(7)
      acd25(62)=-acd25(4)*acd25(5)
      acd25(63)=-acd25(18)*acd25(19)
      acd25(64)=-acd25(16)*acd25(17)
      acd25(65)=acd25(2)*acd25(3)
      acd25(57)=2.0_ki*acd25(65)+acd25(64)+acd25(63)+acd25(62)+acd25(61)+acd25(&
      &60)+acd25(59)+acd25(58)+acd25(20)+acd25(57)
      acd25(57)=acd25(1)*acd25(57)
      acd25(58)=-acd25(42)*acd25(15)
      acd25(59)=-acd25(39)*acd25(13)
      acd25(60)=-acd25(35)*acd25(11)
      acd25(61)=-acd25(31)*acd25(9)
      acd25(62)=-acd25(26)*acd25(7)
      acd25(63)=-acd25(21)*acd25(5)
      acd25(64)=-acd25(48)*acd25(19)
      acd25(65)=-acd25(45)*acd25(17)
      acd25(58)=acd25(65)+acd25(64)+acd25(63)+acd25(62)+acd25(61)+acd25(60)+acd&
      &25(58)+acd25(59)
      acd25(58)=acd25(2)*acd25(58)
      acd25(59)=acd25(12)*acd25(40)
      acd25(60)=acd25(8)*acd25(33)
      acd25(61)=acd25(4)*acd25(24)
      acd25(62)=acd25(16)*acd25(46)
      acd25(59)=acd25(62)+acd25(61)+acd25(60)-acd25(49)+acd25(59)
      acd25(59)=acd25(48)*acd25(59)
      acd25(60)=acd25(14)*acd25(43)
      acd25(61)=acd25(10)*acd25(37)
      acd25(62)=acd25(6)*acd25(29)
      acd25(63)=acd25(18)*acd25(46)
      acd25(60)=acd25(63)+acd25(62)+acd25(61)-acd25(47)+acd25(60)
      acd25(60)=acd25(45)*acd25(60)
      acd25(61)=acd25(39)*acd25(40)
      acd25(62)=acd25(31)*acd25(33)
      acd25(63)=acd25(21)*acd25(24)
      acd25(61)=acd25(63)+acd25(61)+acd25(62)
      acd25(61)=acd25(18)*acd25(61)
      acd25(62)=acd25(42)*acd25(43)
      acd25(63)=acd25(35)*acd25(37)
      acd25(64)=acd25(26)*acd25(29)
      acd25(62)=acd25(64)+acd25(62)+acd25(63)
      acd25(62)=acd25(16)*acd25(62)
      acd25(63)=acd25(8)*acd25(32)
      acd25(64)=acd25(4)*acd25(23)
      acd25(63)=acd25(64)-acd25(44)+acd25(63)
      acd25(63)=acd25(42)*acd25(63)
      acd25(64)=acd25(10)*acd25(36)
      acd25(65)=acd25(6)*acd25(28)
      acd25(64)=acd25(65)-acd25(41)+acd25(64)
      acd25(64)=acd25(39)*acd25(64)
      acd25(65)=acd25(12)*acd25(36)
      acd25(66)=acd25(4)*acd25(22)
      acd25(65)=acd25(66)-acd25(38)+acd25(65)
      acd25(65)=acd25(35)*acd25(65)
      acd25(66)=acd25(14)*acd25(32)
      acd25(67)=acd25(6)*acd25(27)
      acd25(66)=acd25(67)-acd25(34)+acd25(66)
      acd25(66)=acd25(31)*acd25(66)
      acd25(67)=acd25(12)*acd25(28)
      acd25(68)=acd25(8)*acd25(27)
      acd25(67)=acd25(68)-acd25(30)+acd25(67)
      acd25(67)=acd25(26)*acd25(67)
      acd25(68)=acd25(14)*acd25(23)
      acd25(69)=acd25(10)*acd25(22)
      acd25(68)=acd25(69)-acd25(25)+acd25(68)
      acd25(68)=acd25(21)*acd25(68)
      acd25(69)=acd25(52)*acd25(55)
      acd25(69)=-acd25(56)+acd25(69)
      acd25(69)=acd25(54)*acd25(69)
      acd25(70)=acd25(52)*acd25(51)
      acd25(70)=-acd25(53)+acd25(70)
      acd25(70)=acd25(50)*acd25(70)
      brack=2.0_ki*acd25(57)+acd25(58)+acd25(59)+acd25(60)+acd25(61)+acd25(62)+&
      &acd25(63)+acd25(64)+acd25(65)+acd25(66)+acd25(67)+acd25(68)+acd25(69)+ac&
      &d25(70)
   end function brack_2
!---#] function brack_2:
!---#[ function brack_3:
   function brack_3(Q, mu2) result(brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd25_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki), dimension(69) :: acd25
      complex(ki) :: brack
      acd25(1)=d(iv1,iv2)
      acd25(2)=dotproduct(qshift,qshift)
      acd25(3)=abb25(36)
      acd25(4)=dotproduct(qshift,spvak1e1)
      acd25(5)=abb25(31)
      acd25(6)=dotproduct(qshift,spvae1k1)
      acd25(7)=abb25(26)
      acd25(8)=dotproduct(qshift,spvak1e2)
      acd25(9)=abb25(21)
      acd25(10)=dotproduct(qshift,spvae2k1)
      acd25(11)=abb25(6)
      acd25(12)=dotproduct(qshift,spvak2e1)
      acd25(13)=abb25(44)
      acd25(14)=dotproduct(qshift,spvae1k2)
      acd25(15)=abb25(41)
      acd25(16)=dotproduct(qshift,spval4e1)
      acd25(17)=abb25(33)
      acd25(18)=dotproduct(qshift,spvae1l4)
      acd25(19)=abb25(29)
      acd25(20)=abb25(9)
      acd25(21)=qshift(iv1)
      acd25(22)=qshift(iv2)
      acd25(23)=spvak1e1(iv2)
      acd25(24)=spvae1k1(iv2)
      acd25(25)=spvak1e2(iv2)
      acd25(26)=spvae2k1(iv2)
      acd25(27)=spvak2e1(iv2)
      acd25(28)=spvae1k2(iv2)
      acd25(29)=spval4e1(iv2)
      acd25(30)=spvae1l4(iv2)
      acd25(31)=spvak1e1(iv1)
      acd25(32)=spvae1k1(iv1)
      acd25(33)=spvak1e2(iv1)
      acd25(34)=spvae2k1(iv1)
      acd25(35)=spvak2e1(iv1)
      acd25(36)=spvae1k2(iv1)
      acd25(37)=spval4e1(iv1)
      acd25(38)=spvae1l4(iv1)
      acd25(39)=abb25(5)
      acd25(40)=abb25(37)
      acd25(41)=abb25(35)
      acd25(42)=abb25(20)
      acd25(43)=abb25(34)
      acd25(44)=abb25(30)
      acd25(45)=abb25(40)
      acd25(46)=abb25(8)
      acd25(47)=abb25(28)
      acd25(48)=abb25(19)
      acd25(49)=abb25(13)
      acd25(50)=abb25(23)
      acd25(51)=abb25(38)
      acd25(52)=spvae1e2(iv1)
      acd25(53)=spvae2e1(iv2)
      acd25(54)=abb25(16)
      acd25(55)=spvae1e2(iv2)
      acd25(56)=spvae2e1(iv1)
      acd25(57)=-acd25(28)*acd25(15)
      acd25(58)=-acd25(27)*acd25(13)
      acd25(59)=-acd25(26)*acd25(11)
      acd25(60)=-acd25(25)*acd25(9)
      acd25(61)=-acd25(24)*acd25(7)
      acd25(62)=-acd25(23)*acd25(5)
      acd25(63)=-acd25(30)*acd25(19)
      acd25(64)=-acd25(29)*acd25(17)
      acd25(65)=acd25(22)*acd25(3)
      acd25(57)=4.0_ki*acd25(65)+acd25(64)+acd25(63)+acd25(62)+acd25(61)+acd25(&
      &60)+acd25(59)+acd25(57)+acd25(58)
      acd25(57)=acd25(21)*acd25(57)
      acd25(58)=acd25(3)*acd25(2)
      acd25(59)=-acd25(19)*acd25(18)
      acd25(60)=-acd25(17)*acd25(16)
      acd25(61)=-acd25(15)*acd25(14)
      acd25(62)=-acd25(13)*acd25(12)
      acd25(63)=-acd25(11)*acd25(10)
      acd25(64)=-acd25(9)*acd25(8)
      acd25(65)=-acd25(7)*acd25(6)
      acd25(66)=-acd25(5)*acd25(4)
      acd25(58)=acd25(66)+acd25(65)+acd25(64)+acd25(63)+acd25(62)+acd25(61)+acd&
      &25(60)+acd25(59)+acd25(20)+2.0_ki*acd25(58)
      acd25(58)=acd25(1)*acd25(58)
      acd25(59)=-acd25(36)*acd25(15)
      acd25(60)=-acd25(35)*acd25(13)
      acd25(61)=-acd25(34)*acd25(11)
      acd25(62)=-acd25(33)*acd25(9)
      acd25(63)=-acd25(32)*acd25(7)
      acd25(64)=-acd25(31)*acd25(5)
      acd25(65)=-acd25(38)*acd25(19)
      acd25(66)=-acd25(37)*acd25(17)
      acd25(59)=acd25(66)+acd25(65)+acd25(64)+acd25(63)+acd25(62)+acd25(61)+acd&
      &25(59)+acd25(60)
      acd25(59)=acd25(22)*acd25(59)
      acd25(57)=acd25(58)+acd25(59)+acd25(57)
      acd25(58)=acd25(35)*acd25(49)
      acd25(59)=acd25(33)*acd25(46)
      acd25(60)=acd25(31)*acd25(41)
      acd25(61)=acd25(37)*acd25(51)
      acd25(58)=acd25(61)+acd25(60)+acd25(58)+acd25(59)
      acd25(58)=acd25(30)*acd25(58)
      acd25(59)=acd25(36)*acd25(50)
      acd25(60)=acd25(34)*acd25(48)
      acd25(61)=acd25(32)*acd25(44)
      acd25(62)=acd25(38)*acd25(51)
      acd25(59)=acd25(62)+acd25(61)+acd25(59)+acd25(60)
      acd25(59)=acd25(29)*acd25(59)
      acd25(60)=acd25(27)*acd25(49)
      acd25(61)=acd25(25)*acd25(46)
      acd25(62)=acd25(23)*acd25(41)
      acd25(60)=acd25(62)+acd25(60)+acd25(61)
      acd25(60)=acd25(38)*acd25(60)
      acd25(61)=acd25(28)*acd25(50)
      acd25(62)=acd25(26)*acd25(48)
      acd25(63)=acd25(24)*acd25(44)
      acd25(61)=acd25(63)+acd25(61)+acd25(62)
      acd25(61)=acd25(37)*acd25(61)
      acd25(62)=acd25(55)*acd25(56)
      acd25(63)=acd25(52)*acd25(53)
      acd25(62)=acd25(62)+acd25(63)
      acd25(62)=acd25(54)*acd25(62)
      acd25(63)=acd25(33)*acd25(45)
      acd25(64)=acd25(31)*acd25(40)
      acd25(63)=acd25(63)+acd25(64)
      acd25(63)=acd25(28)*acd25(63)
      acd25(64)=acd25(34)*acd25(47)
      acd25(65)=acd25(32)*acd25(43)
      acd25(64)=acd25(64)+acd25(65)
      acd25(64)=acd25(27)*acd25(64)
      acd25(65)=acd25(35)*acd25(47)
      acd25(66)=acd25(31)*acd25(39)
      acd25(65)=acd25(65)+acd25(66)
      acd25(65)=acd25(26)*acd25(65)
      acd25(66)=acd25(36)*acd25(45)
      acd25(67)=acd25(32)*acd25(42)
      acd25(66)=acd25(66)+acd25(67)
      acd25(66)=acd25(25)*acd25(66)
      acd25(67)=acd25(35)*acd25(43)
      acd25(68)=acd25(33)*acd25(42)
      acd25(67)=acd25(67)+acd25(68)
      acd25(67)=acd25(24)*acd25(67)
      acd25(68)=acd25(36)*acd25(40)
      acd25(69)=acd25(34)*acd25(39)
      acd25(68)=acd25(68)+acd25(69)
      acd25(68)=acd25(23)*acd25(68)
      brack=2.0_ki*acd25(57)+acd25(58)+acd25(59)+acd25(60)+acd25(61)+acd25(62)+&
      &acd25(63)+acd25(64)+acd25(65)+acd25(66)+acd25(67)+acd25(68)
   end function brack_3
!---#] function brack_3:
!---#[ function brack_4:
   function brack_4(Q, mu2) result(brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd25_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki), dimension(50) :: acd25
      complex(ki) :: brack
      acd25(1)=d(iv1,iv2)
      acd25(2)=qshift(iv3)
      acd25(3)=abb25(36)
      acd25(4)=spvak1e1(iv3)
      acd25(5)=abb25(31)
      acd25(6)=spvae1k1(iv3)
      acd25(7)=abb25(26)
      acd25(8)=spvak1e2(iv3)
      acd25(9)=abb25(21)
      acd25(10)=spvae2k1(iv3)
      acd25(11)=abb25(6)
      acd25(12)=spvak2e1(iv3)
      acd25(13)=abb25(44)
      acd25(14)=spvae1k2(iv3)
      acd25(15)=abb25(41)
      acd25(16)=spval4e1(iv3)
      acd25(17)=abb25(33)
      acd25(18)=spvae1l4(iv3)
      acd25(19)=abb25(29)
      acd25(20)=d(iv1,iv3)
      acd25(21)=qshift(iv2)
      acd25(22)=spvak1e1(iv2)
      acd25(23)=spvae1k1(iv2)
      acd25(24)=spvak1e2(iv2)
      acd25(25)=spvae2k1(iv2)
      acd25(26)=spvak2e1(iv2)
      acd25(27)=spvae1k2(iv2)
      acd25(28)=spval4e1(iv2)
      acd25(29)=spvae1l4(iv2)
      acd25(30)=d(iv2,iv3)
      acd25(31)=qshift(iv1)
      acd25(32)=spvak1e1(iv1)
      acd25(33)=spvae1k1(iv1)
      acd25(34)=spvak1e2(iv1)
      acd25(35)=spvae2k1(iv1)
      acd25(36)=spvak2e1(iv1)
      acd25(37)=spvae1k2(iv1)
      acd25(38)=spval4e1(iv1)
      acd25(39)=spvae1l4(iv1)
      acd25(40)=4.0_ki*acd25(3)
      acd25(41)=acd25(2)*acd25(40)
      acd25(42)=-acd25(4)*acd25(5)
      acd25(43)=-acd25(6)*acd25(7)
      acd25(44)=-acd25(8)*acd25(9)
      acd25(45)=-acd25(10)*acd25(11)
      acd25(46)=-acd25(12)*acd25(13)
      acd25(47)=-acd25(14)*acd25(15)
      acd25(48)=-acd25(16)*acd25(17)
      acd25(49)=-acd25(18)*acd25(19)
      acd25(41)=acd25(49)+acd25(48)+acd25(47)+acd25(46)+acd25(45)+acd25(44)+acd&
      &25(43)+acd25(41)+acd25(42)
      acd25(41)=acd25(1)*acd25(41)
      acd25(42)=acd25(21)*acd25(40)
      acd25(43)=-acd25(22)*acd25(5)
      acd25(44)=-acd25(23)*acd25(7)
      acd25(45)=-acd25(24)*acd25(9)
      acd25(46)=-acd25(25)*acd25(11)
      acd25(47)=-acd25(26)*acd25(13)
      acd25(48)=-acd25(27)*acd25(15)
      acd25(49)=-acd25(28)*acd25(17)
      acd25(50)=-acd25(29)*acd25(19)
      acd25(42)=acd25(50)+acd25(49)+acd25(48)+acd25(47)+acd25(46)+acd25(45)+acd&
      &25(44)+acd25(43)+acd25(42)
      acd25(42)=acd25(20)*acd25(42)
      acd25(40)=acd25(31)*acd25(40)
      acd25(43)=-acd25(32)*acd25(5)
      acd25(44)=-acd25(33)*acd25(7)
      acd25(45)=-acd25(34)*acd25(9)
      acd25(46)=-acd25(35)*acd25(11)
      acd25(47)=-acd25(36)*acd25(13)
      acd25(48)=-acd25(37)*acd25(15)
      acd25(49)=-acd25(38)*acd25(17)
      acd25(50)=-acd25(39)*acd25(19)
      acd25(40)=acd25(50)+acd25(49)+acd25(48)+acd25(47)+acd25(46)+acd25(45)+acd&
      &25(44)+acd25(43)+acd25(40)
      acd25(40)=acd25(30)*acd25(40)
      acd25(40)=acd25(40)+acd25(42)+acd25(41)
      brack=2.0_ki*acd25(40)
   end function brack_4
!---#] function brack_4:
!---#[ function brack_5:
   function brack_5(Q, mu2) result(brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd25_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki), dimension(10) :: acd25
      complex(ki) :: brack
      acd25(1)=d(iv1,iv2)
      acd25(2)=d(iv3,iv4)
      acd25(3)=abb25(36)
      acd25(4)=d(iv1,iv3)
      acd25(5)=d(iv2,iv4)
      acd25(6)=d(iv1,iv4)
      acd25(7)=d(iv2,iv3)
      acd25(8)=acd25(2)*acd25(1)
      acd25(9)=acd25(5)*acd25(4)
      acd25(10)=acd25(7)*acd25(6)
      acd25(8)=acd25(10)+acd25(8)+acd25(9)
      brack=8.0_ki*acd25(8)*acd25(3)
   end function brack_5
!---#] function brack_5:
!---#[ function derivative:
   function derivative(mu2,i1,i2,i3,i4) result(numerator)
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd25_0h0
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
      qshift = -k2+k3+k5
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
end module     p0_gg_hhh_d25_0h0l1d
