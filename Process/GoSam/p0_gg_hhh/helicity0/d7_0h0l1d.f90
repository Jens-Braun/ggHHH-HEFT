module     p0_gg_hhh_d7_0h0l1d
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d7_0h0l1d &
   ! &.f90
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
      use p0_gg_hhh_abbrevd7_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki), dimension(54) :: acd7
      complex(ki) :: brack
      acd7(1)=dotproduct(qshift,qshift)
      acd7(2)=dotproduct(qshift,spvae1e2)
      acd7(3)=dotproduct(qshift,spvae2e1)
      acd7(4)=abb7(24)
      acd7(5)=abb7(22)
      acd7(6)=abb7(15)
      acd7(7)=abb7(12)
      acd7(8)=abb7(23)
      acd7(9)=dotproduct(qshift,spvak2e1)
      acd7(10)=dotproduct(qshift,spvae2k2)
      acd7(11)=abb7(19)
      acd7(12)=abb7(34)
      acd7(13)=dotproduct(qshift,spval4e1)
      acd7(14)=dotproduct(qshift,spvae2l4)
      acd7(15)=abb7(6)
      acd7(16)=abb7(9)
      acd7(17)=abb7(16)
      acd7(18)=dotproduct(qshift,spvae1k2)
      acd7(19)=dotproduct(qshift,spvak2e2)
      acd7(20)=abb7(28)
      acd7(21)=dotproduct(qshift,spvae1l4)
      acd7(22)=dotproduct(qshift,spval4e2)
      acd7(23)=abb7(25)
      acd7(24)=abb7(13)
      acd7(25)=dotproduct(qshift,spvak1e1)
      acd7(26)=abb7(18)
      acd7(27)=dotproduct(qshift,spvae1k1)
      acd7(28)=abb7(5)
      acd7(29)=abb7(17)
      acd7(30)=abb7(30)
      acd7(31)=abb7(20)
      acd7(32)=abb7(14)
      acd7(33)=abb7(31)
      acd7(34)=abb7(29)
      acd7(35)=abb7(33)
      acd7(36)=abb7(10)
      acd7(37)=abb7(11)
      acd7(38)=abb7(32)
      acd7(39)=abb7(26)
      acd7(40)=abb7(27)
      acd7(41)=abb7(7)
      acd7(42)=acd7(14)*acd7(15)
      acd7(42)=acd7(16)+acd7(42)
      acd7(42)=acd7(13)*acd7(42)
      acd7(43)=acd7(10)*acd7(11)
      acd7(43)=acd7(12)+acd7(43)
      acd7(43)=acd7(9)*acd7(43)
      acd7(44)=-acd7(1)*acd7(5)
      acd7(45)=acd7(1)*acd7(4)
      acd7(45)=acd7(8)+acd7(45)
      acd7(45)=acd7(3)*acd7(45)
      acd7(42)=acd7(45)+acd7(44)+acd7(43)-acd7(17)+acd7(42)
      acd7(42)=acd7(2)*acd7(42)
      acd7(43)=acd7(22)*acd7(15)
      acd7(43)=acd7(23)+acd7(43)
      acd7(43)=acd7(21)*acd7(43)
      acd7(44)=acd7(19)*acd7(11)
      acd7(44)=acd7(20)+acd7(44)
      acd7(44)=acd7(18)*acd7(44)
      acd7(45)=-acd7(1)*acd7(6)
      acd7(43)=acd7(45)+acd7(44)-acd7(24)+acd7(43)
      acd7(43)=acd7(3)*acd7(43)
      acd7(44)=-acd7(27)*acd7(28)
      acd7(45)=-acd7(25)*acd7(26)
      acd7(46)=-acd7(22)*acd7(40)
      acd7(47)=-acd7(19)*acd7(34)
      acd7(48)=-acd7(14)*acd7(37)
      acd7(49)=-acd7(10)*acd7(31)
      acd7(50)=acd7(22)*acd7(38)
      acd7(50)=-acd7(39)+acd7(50)
      acd7(50)=acd7(21)*acd7(50)
      acd7(51)=acd7(19)*acd7(32)
      acd7(51)=-acd7(33)+acd7(51)
      acd7(51)=acd7(18)*acd7(51)
      acd7(52)=acd7(14)*acd7(35)
      acd7(52)=-acd7(36)+acd7(52)
      acd7(52)=acd7(13)*acd7(52)
      acd7(53)=acd7(10)*acd7(29)
      acd7(53)=-acd7(30)+acd7(53)
      acd7(53)=acd7(9)*acd7(53)
      acd7(54)=acd7(1)*acd7(7)
      brack=acd7(41)+acd7(42)+acd7(43)+acd7(44)+acd7(45)+acd7(46)+acd7(47)+acd7&
      &(48)+acd7(49)+acd7(50)+acd7(51)+acd7(52)+acd7(53)+acd7(54)
   end function brack_1
!---#] function brack_1:
!---#[ function brack_2:
   function brack_2(Q, mu2) result(brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd7_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki), dimension(70) :: acd7
      complex(ki) :: brack
      acd7(1)=qshift(iv1)
      acd7(2)=dotproduct(qshift,spvae1e2)
      acd7(3)=dotproduct(qshift,spvae2e1)
      acd7(4)=abb7(24)
      acd7(5)=abb7(22)
      acd7(6)=abb7(15)
      acd7(7)=abb7(12)
      acd7(8)=spvae1e2(iv1)
      acd7(9)=dotproduct(qshift,qshift)
      acd7(10)=abb7(23)
      acd7(11)=dotproduct(qshift,spvak2e1)
      acd7(12)=dotproduct(qshift,spvae2k2)
      acd7(13)=abb7(19)
      acd7(14)=abb7(34)
      acd7(15)=dotproduct(qshift,spval4e1)
      acd7(16)=dotproduct(qshift,spvae2l4)
      acd7(17)=abb7(6)
      acd7(18)=abb7(9)
      acd7(19)=abb7(16)
      acd7(20)=spvae2e1(iv1)
      acd7(21)=dotproduct(qshift,spvae1k2)
      acd7(22)=dotproduct(qshift,spvak2e2)
      acd7(23)=abb7(28)
      acd7(24)=dotproduct(qshift,spvae1l4)
      acd7(25)=dotproduct(qshift,spval4e2)
      acd7(26)=abb7(25)
      acd7(27)=abb7(13)
      acd7(28)=spvak1e1(iv1)
      acd7(29)=abb7(18)
      acd7(30)=spvae1k1(iv1)
      acd7(31)=abb7(5)
      acd7(32)=spvak2e1(iv1)
      acd7(33)=abb7(17)
      acd7(34)=abb7(30)
      acd7(35)=spvae2k2(iv1)
      acd7(36)=abb7(20)
      acd7(37)=spvae1k2(iv1)
      acd7(38)=abb7(14)
      acd7(39)=abb7(31)
      acd7(40)=spvak2e2(iv1)
      acd7(41)=abb7(29)
      acd7(42)=spval4e1(iv1)
      acd7(43)=abb7(33)
      acd7(44)=abb7(10)
      acd7(45)=spvae2l4(iv1)
      acd7(46)=abb7(11)
      acd7(47)=spvae1l4(iv1)
      acd7(48)=abb7(32)
      acd7(49)=abb7(26)
      acd7(50)=spval4e2(iv1)
      acd7(51)=abb7(27)
      acd7(52)=acd7(24)*acd7(50)
      acd7(53)=-acd7(47)*acd7(25)
      acd7(53)=acd7(53)-acd7(52)
      acd7(53)=acd7(17)*acd7(53)
      acd7(54)=acd7(21)*acd7(40)
      acd7(55)=-acd7(37)*acd7(22)
      acd7(55)=acd7(55)-acd7(54)
      acd7(55)=acd7(13)*acd7(55)
      acd7(56)=-acd7(47)*acd7(26)
      acd7(57)=-acd7(37)*acd7(23)
      acd7(58)=2.0_ki*acd7(1)
      acd7(59)=acd7(6)*acd7(58)
      acd7(60)=acd7(9)*acd7(4)
      acd7(60)=acd7(60)+acd7(10)
      acd7(61)=-acd7(8)*acd7(60)
      acd7(53)=acd7(61)+acd7(55)+acd7(53)+acd7(59)+acd7(56)+acd7(57)
      acd7(53)=acd7(3)*acd7(53)
      acd7(55)=-acd7(3)*acd7(4)
      acd7(55)=acd7(55)+acd7(5)
      acd7(55)=acd7(58)*acd7(55)
      acd7(56)=acd7(15)*acd7(45)
      acd7(57)=-acd7(42)*acd7(16)
      acd7(57)=acd7(57)-acd7(56)
      acd7(57)=acd7(17)*acd7(57)
      acd7(59)=acd7(11)*acd7(35)
      acd7(61)=-acd7(32)*acd7(12)
      acd7(61)=acd7(61)-acd7(59)
      acd7(61)=acd7(13)*acd7(61)
      acd7(62)=-acd7(42)*acd7(18)
      acd7(63)=-acd7(32)*acd7(14)
      acd7(60)=-acd7(20)*acd7(60)
      acd7(55)=acd7(60)+acd7(61)+acd7(57)+acd7(62)+acd7(63)+acd7(55)
      acd7(55)=acd7(2)*acd7(55)
      acd7(57)=-acd7(17)*acd7(25)
      acd7(57)=acd7(57)-acd7(26)
      acd7(57)=acd7(24)*acd7(57)
      acd7(60)=-acd7(13)*acd7(22)
      acd7(60)=acd7(60)-acd7(23)
      acd7(60)=acd7(21)*acd7(60)
      acd7(61)=acd7(9)*acd7(6)
      acd7(57)=acd7(61)+acd7(27)+acd7(60)+acd7(57)
      acd7(57)=acd7(20)*acd7(57)
      acd7(60)=-acd7(17)*acd7(16)
      acd7(60)=acd7(60)-acd7(18)
      acd7(60)=acd7(15)*acd7(60)
      acd7(61)=-acd7(13)*acd7(12)
      acd7(61)=acd7(61)-acd7(14)
      acd7(61)=acd7(11)*acd7(61)
      acd7(62)=acd7(9)*acd7(5)
      acd7(60)=acd7(62)+acd7(19)+acd7(61)+acd7(60)
      acd7(60)=acd7(8)*acd7(60)
      acd7(61)=acd7(30)*acd7(31)
      acd7(62)=acd7(28)*acd7(29)
      acd7(63)=acd7(50)*acd7(51)
      acd7(64)=acd7(45)*acd7(46)
      acd7(65)=acd7(40)*acd7(41)
      acd7(66)=acd7(35)*acd7(36)
      acd7(67)=-acd7(25)*acd7(48)
      acd7(67)=acd7(49)+acd7(67)
      acd7(67)=acd7(47)*acd7(67)
      acd7(68)=-acd7(16)*acd7(43)
      acd7(68)=acd7(44)+acd7(68)
      acd7(68)=acd7(42)*acd7(68)
      acd7(69)=-acd7(22)*acd7(38)
      acd7(69)=acd7(39)+acd7(69)
      acd7(69)=acd7(37)*acd7(69)
      acd7(70)=-acd7(12)*acd7(33)
      acd7(70)=acd7(34)+acd7(70)
      acd7(70)=acd7(32)*acd7(70)
      acd7(52)=-acd7(48)*acd7(52)
      acd7(54)=-acd7(38)*acd7(54)
      acd7(56)=-acd7(43)*acd7(56)
      acd7(59)=-acd7(33)*acd7(59)
      acd7(58)=-acd7(7)*acd7(58)
      brack=acd7(52)+acd7(53)+acd7(54)+acd7(55)+acd7(56)+acd7(57)+acd7(58)+acd7&
      &(59)+acd7(60)+acd7(61)+acd7(62)+acd7(63)+acd7(64)+acd7(65)+acd7(66)+acd7&
      &(67)+acd7(68)+acd7(69)+acd7(70)
   end function brack_2
!---#] function brack_2:
!---#[ function brack_3:
   function brack_3(Q, mu2) result(brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd7_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki), dimension(64) :: acd7
      complex(ki) :: brack
      acd7(1)=d(iv1,iv2)
      acd7(2)=dotproduct(qshift,spvae1e2)
      acd7(3)=dotproduct(qshift,spvae2e1)
      acd7(4)=abb7(24)
      acd7(5)=abb7(22)
      acd7(6)=abb7(15)
      acd7(7)=abb7(12)
      acd7(8)=qshift(iv1)
      acd7(9)=spvae1e2(iv2)
      acd7(10)=spvae2e1(iv2)
      acd7(11)=qshift(iv2)
      acd7(12)=spvae1e2(iv1)
      acd7(13)=spvae2e1(iv1)
      acd7(14)=dotproduct(qshift,qshift)
      acd7(15)=abb7(23)
      acd7(16)=spvak2e1(iv2)
      acd7(17)=dotproduct(qshift,spvae2k2)
      acd7(18)=abb7(19)
      acd7(19)=abb7(34)
      acd7(20)=spvae2k2(iv2)
      acd7(21)=dotproduct(qshift,spvak2e1)
      acd7(22)=spval4e1(iv2)
      acd7(23)=dotproduct(qshift,spvae2l4)
      acd7(24)=abb7(6)
      acd7(25)=abb7(9)
      acd7(26)=spvae2l4(iv2)
      acd7(27)=dotproduct(qshift,spval4e1)
      acd7(28)=spvak2e1(iv1)
      acd7(29)=spvae2k2(iv1)
      acd7(30)=spval4e1(iv1)
      acd7(31)=spvae2l4(iv1)
      acd7(32)=spvae1k2(iv2)
      acd7(33)=dotproduct(qshift,spvak2e2)
      acd7(34)=abb7(28)
      acd7(35)=spvak2e2(iv2)
      acd7(36)=dotproduct(qshift,spvae1k2)
      acd7(37)=spvae1l4(iv2)
      acd7(38)=dotproduct(qshift,spval4e2)
      acd7(39)=abb7(25)
      acd7(40)=spval4e2(iv2)
      acd7(41)=dotproduct(qshift,spvae1l4)
      acd7(42)=spvae1k2(iv1)
      acd7(43)=spvak2e2(iv1)
      acd7(44)=spvae1l4(iv1)
      acd7(45)=spval4e2(iv1)
      acd7(46)=abb7(17)
      acd7(47)=abb7(14)
      acd7(48)=abb7(33)
      acd7(49)=abb7(32)
      acd7(50)=acd7(2)*acd7(10)
      acd7(51)=acd7(3)*acd7(9)
      acd7(50)=acd7(50)+acd7(51)
      acd7(50)=acd7(8)*acd7(50)
      acd7(51)=acd7(2)*acd7(13)
      acd7(52)=acd7(3)*acd7(12)
      acd7(51)=acd7(51)+acd7(52)
      acd7(51)=acd7(11)*acd7(51)
      acd7(52)=acd7(1)*acd7(3)
      acd7(53)=acd7(2)*acd7(52)
      acd7(50)=acd7(51)+acd7(53)+acd7(50)
      acd7(50)=acd7(4)*acd7(50)
      acd7(51)=acd7(1)*acd7(2)
      acd7(53)=-acd7(8)*acd7(9)
      acd7(54)=-acd7(11)*acd7(12)
      acd7(51)=acd7(54)-acd7(51)+acd7(53)
      acd7(51)=acd7(5)*acd7(51)
      acd7(53)=-acd7(8)*acd7(10)
      acd7(54)=-acd7(11)*acd7(13)
      acd7(52)=acd7(54)-acd7(52)+acd7(53)
      acd7(52)=acd7(6)*acd7(52)
      acd7(53)=acd7(7)*acd7(1)
      acd7(50)=acd7(53)+acd7(52)+acd7(51)+acd7(50)
      acd7(51)=acd7(16)*acd7(12)
      acd7(52)=acd7(28)*acd7(9)
      acd7(51)=acd7(51)+acd7(52)
      acd7(52)=acd7(17)*acd7(18)
      acd7(52)=acd7(19)+acd7(52)
      acd7(51)=acd7(51)*acd7(52)
      acd7(52)=acd7(22)*acd7(12)
      acd7(53)=acd7(30)*acd7(9)
      acd7(52)=acd7(52)+acd7(53)
      acd7(53)=acd7(23)*acd7(24)
      acd7(53)=acd7(25)+acd7(53)
      acd7(52)=acd7(52)*acd7(53)
      acd7(53)=acd7(32)*acd7(13)
      acd7(54)=acd7(42)*acd7(10)
      acd7(53)=acd7(53)+acd7(54)
      acd7(54)=acd7(33)*acd7(18)
      acd7(54)=acd7(34)+acd7(54)
      acd7(53)=acd7(53)*acd7(54)
      acd7(54)=acd7(37)*acd7(13)
      acd7(55)=acd7(44)*acd7(10)
      acd7(54)=acd7(54)+acd7(55)
      acd7(55)=acd7(38)*acd7(24)
      acd7(55)=acd7(39)+acd7(55)
      acd7(54)=acd7(54)*acd7(55)
      acd7(55)=acd7(12)*acd7(10)
      acd7(56)=acd7(13)*acd7(9)
      acd7(55)=acd7(55)+acd7(56)
      acd7(56)=acd7(14)*acd7(4)
      acd7(56)=acd7(15)+acd7(56)
      acd7(55)=acd7(55)*acd7(56)
      acd7(56)=acd7(20)*acd7(28)
      acd7(57)=acd7(29)*acd7(16)
      acd7(56)=acd7(56)+acd7(57)
      acd7(57)=acd7(2)*acd7(18)
      acd7(57)=acd7(46)+acd7(57)
      acd7(56)=acd7(56)*acd7(57)
      acd7(57)=acd7(26)*acd7(30)
      acd7(58)=acd7(31)*acd7(22)
      acd7(57)=acd7(57)+acd7(58)
      acd7(58)=acd7(2)*acd7(24)
      acd7(58)=acd7(48)+acd7(58)
      acd7(57)=acd7(57)*acd7(58)
      acd7(58)=acd7(35)*acd7(42)
      acd7(59)=acd7(43)*acd7(32)
      acd7(58)=acd7(58)+acd7(59)
      acd7(59)=acd7(3)*acd7(18)
      acd7(59)=acd7(47)+acd7(59)
      acd7(58)=acd7(58)*acd7(59)
      acd7(59)=acd7(40)*acd7(44)
      acd7(60)=acd7(45)*acd7(37)
      acd7(59)=acd7(59)+acd7(60)
      acd7(60)=acd7(3)*acd7(24)
      acd7(60)=acd7(49)+acd7(60)
      acd7(59)=acd7(59)*acd7(60)
      acd7(60)=acd7(12)*acd7(20)
      acd7(61)=acd7(9)*acd7(29)
      acd7(60)=acd7(60)+acd7(61)
      acd7(60)=acd7(21)*acd7(18)*acd7(60)
      acd7(61)=acd7(12)*acd7(26)
      acd7(62)=acd7(9)*acd7(31)
      acd7(61)=acd7(61)+acd7(62)
      acd7(61)=acd7(27)*acd7(24)*acd7(61)
      acd7(62)=acd7(13)*acd7(35)
      acd7(63)=acd7(10)*acd7(43)
      acd7(62)=acd7(62)+acd7(63)
      acd7(62)=acd7(36)*acd7(18)*acd7(62)
      acd7(63)=acd7(13)*acd7(40)
      acd7(64)=acd7(10)*acd7(45)
      acd7(63)=acd7(63)+acd7(64)
      acd7(63)=acd7(41)*acd7(24)*acd7(63)
      brack=2.0_ki*acd7(50)+acd7(51)+acd7(52)+acd7(53)+acd7(54)+acd7(55)+acd7(5&
      &6)+acd7(57)+acd7(58)+acd7(59)+acd7(60)+acd7(61)+acd7(62)+acd7(63)
   end function brack_3
!---#] function brack_3:
!---#[ function brack_4:
   function brack_4(Q, mu2) result(brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd7_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki), dimension(53) :: acd7
      complex(ki) :: brack
      acd7(1)=d(iv1,iv2)
      acd7(2)=spvae1e2(iv3)
      acd7(3)=dotproduct(qshift,spvae2e1)
      acd7(4)=abb7(24)
      acd7(5)=abb7(22)
      acd7(6)=spvae2e1(iv3)
      acd7(7)=dotproduct(qshift,spvae1e2)
      acd7(8)=abb7(15)
      acd7(9)=d(iv1,iv3)
      acd7(10)=spvae1e2(iv2)
      acd7(11)=spvae2e1(iv2)
      acd7(12)=d(iv2,iv3)
      acd7(13)=spvae1e2(iv1)
      acd7(14)=spvae2e1(iv1)
      acd7(15)=qshift(iv1)
      acd7(16)=qshift(iv2)
      acd7(17)=qshift(iv3)
      acd7(18)=spvak2e1(iv2)
      acd7(19)=spvae2k2(iv3)
      acd7(20)=abb7(19)
      acd7(21)=spvak2e1(iv3)
      acd7(22)=spvae2k2(iv2)
      acd7(23)=spval4e1(iv2)
      acd7(24)=spvae2l4(iv3)
      acd7(25)=abb7(6)
      acd7(26)=spval4e1(iv3)
      acd7(27)=spvae2l4(iv2)
      acd7(28)=spvak2e1(iv1)
      acd7(29)=spvae2k2(iv1)
      acd7(30)=spval4e1(iv1)
      acd7(31)=spvae2l4(iv1)
      acd7(32)=spvae1k2(iv2)
      acd7(33)=spvak2e2(iv3)
      acd7(34)=spvae1k2(iv3)
      acd7(35)=spvak2e2(iv2)
      acd7(36)=spvae1l4(iv2)
      acd7(37)=spval4e2(iv3)
      acd7(38)=spvae1l4(iv3)
      acd7(39)=spval4e2(iv2)
      acd7(40)=spvae1k2(iv1)
      acd7(41)=spvak2e2(iv1)
      acd7(42)=spvae1l4(iv1)
      acd7(43)=spval4e2(iv1)
      acd7(44)=-acd7(38)*acd7(39)
      acd7(45)=-acd7(36)*acd7(37)
      acd7(44)=acd7(44)+acd7(45)
      acd7(44)=acd7(14)*acd7(44)
      acd7(45)=-acd7(26)*acd7(27)
      acd7(46)=-acd7(23)*acd7(24)
      acd7(45)=acd7(45)+acd7(46)
      acd7(45)=acd7(13)*acd7(45)
      acd7(46)=-acd7(38)*acd7(43)
      acd7(47)=-acd7(37)*acd7(42)
      acd7(46)=acd7(46)+acd7(47)
      acd7(46)=acd7(11)*acd7(46)
      acd7(47)=-acd7(26)*acd7(31)
      acd7(48)=-acd7(24)*acd7(30)
      acd7(47)=acd7(47)+acd7(48)
      acd7(47)=acd7(10)*acd7(47)
      acd7(48)=-acd7(39)*acd7(42)
      acd7(49)=-acd7(36)*acd7(43)
      acd7(48)=acd7(48)+acd7(49)
      acd7(48)=acd7(6)*acd7(48)
      acd7(49)=-acd7(27)*acd7(30)
      acd7(50)=-acd7(23)*acd7(31)
      acd7(49)=acd7(49)+acd7(50)
      acd7(49)=acd7(2)*acd7(49)
      acd7(44)=acd7(49)+acd7(48)+acd7(47)+acd7(46)+acd7(44)+acd7(45)
      acd7(44)=acd7(25)*acd7(44)
      acd7(45)=-acd7(34)*acd7(35)
      acd7(46)=-acd7(32)*acd7(33)
      acd7(45)=acd7(45)+acd7(46)
      acd7(45)=acd7(14)*acd7(45)
      acd7(46)=-acd7(21)*acd7(22)
      acd7(47)=-acd7(18)*acd7(19)
      acd7(46)=acd7(46)+acd7(47)
      acd7(46)=acd7(13)*acd7(46)
      acd7(47)=-acd7(34)*acd7(41)
      acd7(48)=-acd7(33)*acd7(40)
      acd7(47)=acd7(47)+acd7(48)
      acd7(47)=acd7(11)*acd7(47)
      acd7(48)=-acd7(21)*acd7(29)
      acd7(49)=-acd7(19)*acd7(28)
      acd7(48)=acd7(48)+acd7(49)
      acd7(48)=acd7(10)*acd7(48)
      acd7(49)=-acd7(35)*acd7(40)
      acd7(50)=-acd7(32)*acd7(41)
      acd7(49)=acd7(49)+acd7(50)
      acd7(49)=acd7(6)*acd7(49)
      acd7(50)=-acd7(22)*acd7(28)
      acd7(51)=-acd7(18)*acd7(29)
      acd7(50)=acd7(50)+acd7(51)
      acd7(50)=acd7(2)*acd7(50)
      acd7(45)=acd7(50)+acd7(49)+acd7(48)+acd7(47)+acd7(45)+acd7(46)
      acd7(45)=acd7(20)*acd7(45)
      acd7(46)=-acd7(1)*acd7(7)
      acd7(47)=-acd7(13)*acd7(16)
      acd7(48)=-acd7(10)*acd7(15)
      acd7(46)=acd7(48)+acd7(46)+acd7(47)
      acd7(46)=acd7(6)*acd7(46)
      acd7(47)=-acd7(1)*acd7(3)
      acd7(48)=-acd7(14)*acd7(16)
      acd7(49)=-acd7(11)*acd7(15)
      acd7(47)=acd7(49)+acd7(47)+acd7(48)
      acd7(47)=acd7(2)*acd7(47)
      acd7(48)=-acd7(9)*acd7(7)
      acd7(49)=-acd7(13)*acd7(17)
      acd7(48)=acd7(48)+acd7(49)
      acd7(48)=acd7(11)*acd7(48)
      acd7(49)=-acd7(9)*acd7(3)
      acd7(50)=-acd7(14)*acd7(17)
      acd7(49)=acd7(49)+acd7(50)
      acd7(49)=acd7(10)*acd7(49)
      acd7(50)=acd7(14)*acd7(12)
      acd7(51)=-acd7(7)*acd7(50)
      acd7(52)=acd7(13)*acd7(12)
      acd7(53)=-acd7(3)*acd7(52)
      acd7(46)=acd7(47)+acd7(46)+acd7(49)+acd7(48)+acd7(51)+acd7(53)
      acd7(46)=acd7(4)*acd7(46)
      acd7(47)=acd7(11)*acd7(9)
      acd7(48)=acd7(6)*acd7(1)
      acd7(47)=acd7(48)+acd7(47)+acd7(50)
      acd7(47)=acd7(8)*acd7(47)
      acd7(48)=acd7(10)*acd7(9)
      acd7(49)=acd7(2)*acd7(1)
      acd7(48)=acd7(49)+acd7(48)+acd7(52)
      acd7(48)=acd7(5)*acd7(48)
      acd7(46)=acd7(46)+acd7(48)+acd7(47)
      brack=acd7(44)+acd7(45)+2.0_ki*acd7(46)
   end function brack_4
!---#] function brack_4:
!---#[ function brack_5:
   function brack_5(Q, mu2) result(brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd7_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki), dimension(21) :: acd7
      complex(ki) :: brack
      acd7(1)=d(iv1,iv2)
      acd7(2)=spvae1e2(iv3)
      acd7(3)=spvae2e1(iv4)
      acd7(4)=abb7(24)
      acd7(5)=spvae1e2(iv4)
      acd7(6)=spvae2e1(iv3)
      acd7(7)=d(iv1,iv3)
      acd7(8)=spvae1e2(iv2)
      acd7(9)=spvae2e1(iv2)
      acd7(10)=d(iv1,iv4)
      acd7(11)=d(iv2,iv3)
      acd7(12)=spvae1e2(iv1)
      acd7(13)=spvae2e1(iv1)
      acd7(14)=d(iv2,iv4)
      acd7(15)=d(iv3,iv4)
      acd7(16)=acd7(13)*acd7(11)
      acd7(17)=acd7(9)*acd7(7)
      acd7(18)=acd7(6)*acd7(1)
      acd7(16)=acd7(18)+acd7(16)+acd7(17)
      acd7(16)=acd7(5)*acd7(16)
      acd7(17)=acd7(13)*acd7(14)
      acd7(18)=acd7(9)*acd7(10)
      acd7(19)=acd7(3)*acd7(1)
      acd7(17)=acd7(19)+acd7(17)+acd7(18)
      acd7(17)=acd7(2)*acd7(17)
      acd7(18)=acd7(9)*acd7(12)
      acd7(19)=acd7(8)*acd7(13)
      acd7(18)=acd7(18)+acd7(19)
      acd7(18)=acd7(15)*acd7(18)
      acd7(19)=acd7(12)*acd7(14)
      acd7(20)=acd7(8)*acd7(10)
      acd7(19)=acd7(19)+acd7(20)
      acd7(19)=acd7(6)*acd7(19)
      acd7(20)=acd7(12)*acd7(11)
      acd7(21)=acd7(8)*acd7(7)
      acd7(20)=acd7(20)+acd7(21)
      acd7(20)=acd7(3)*acd7(20)
      acd7(16)=acd7(17)+acd7(20)+acd7(16)+acd7(19)+acd7(18)
      brack=2.0_ki*acd7(16)*acd7(4)
   end function brack_5
!---#] function brack_5:
!---#[ function derivative:
   function derivative(mu2,i1,i2,i3,i4) result(numerator)
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd7_0h0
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
      qshift = k3+k4+k5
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
end module     p0_gg_hhh_d7_0h0l1d
