module     p0_gg_hhh_d5_0h0l1d
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d5_0h0l1d &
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
      use p0_gg_hhh_abbrevd5_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki), dimension(54) :: acd5
      complex(ki) :: brack
      acd5(1)=dotproduct(qshift,qshift)
      acd5(2)=dotproduct(qshift,spvae1e2)
      acd5(3)=dotproduct(qshift,spvae2e1)
      acd5(4)=abb5(24)
      acd5(5)=abb5(22)
      acd5(6)=abb5(15)
      acd5(7)=abb5(12)
      acd5(8)=abb5(23)
      acd5(9)=dotproduct(qshift,spvak2e1)
      acd5(10)=dotproduct(qshift,spvae2k2)
      acd5(11)=abb5(19)
      acd5(12)=abb5(34)
      acd5(13)=dotproduct(qshift,spval3e1)
      acd5(14)=dotproduct(qshift,spvae2l3)
      acd5(15)=abb5(6)
      acd5(16)=abb5(9)
      acd5(17)=abb5(16)
      acd5(18)=dotproduct(qshift,spvae1k2)
      acd5(19)=dotproduct(qshift,spvak2e2)
      acd5(20)=abb5(28)
      acd5(21)=dotproduct(qshift,spvae1l3)
      acd5(22)=dotproduct(qshift,spval3e2)
      acd5(23)=abb5(25)
      acd5(24)=abb5(13)
      acd5(25)=dotproduct(qshift,spvak1e1)
      acd5(26)=abb5(18)
      acd5(27)=dotproduct(qshift,spvae1k1)
      acd5(28)=abb5(5)
      acd5(29)=abb5(17)
      acd5(30)=abb5(30)
      acd5(31)=abb5(20)
      acd5(32)=abb5(14)
      acd5(33)=abb5(31)
      acd5(34)=abb5(29)
      acd5(35)=abb5(33)
      acd5(36)=abb5(10)
      acd5(37)=abb5(11)
      acd5(38)=abb5(32)
      acd5(39)=abb5(26)
      acd5(40)=abb5(27)
      acd5(41)=abb5(7)
      acd5(42)=acd5(14)*acd5(15)
      acd5(42)=acd5(16)+acd5(42)
      acd5(42)=acd5(13)*acd5(42)
      acd5(43)=acd5(10)*acd5(11)
      acd5(43)=acd5(12)+acd5(43)
      acd5(43)=acd5(9)*acd5(43)
      acd5(44)=-acd5(1)*acd5(5)
      acd5(45)=acd5(1)*acd5(4)
      acd5(45)=acd5(8)+acd5(45)
      acd5(45)=acd5(3)*acd5(45)
      acd5(42)=acd5(45)+acd5(44)+acd5(43)-acd5(17)+acd5(42)
      acd5(42)=acd5(2)*acd5(42)
      acd5(43)=acd5(22)*acd5(15)
      acd5(43)=acd5(23)+acd5(43)
      acd5(43)=acd5(21)*acd5(43)
      acd5(44)=acd5(19)*acd5(11)
      acd5(44)=acd5(20)+acd5(44)
      acd5(44)=acd5(18)*acd5(44)
      acd5(45)=-acd5(1)*acd5(6)
      acd5(43)=acd5(45)+acd5(44)-acd5(24)+acd5(43)
      acd5(43)=acd5(3)*acd5(43)
      acd5(44)=-acd5(27)*acd5(28)
      acd5(45)=-acd5(25)*acd5(26)
      acd5(46)=-acd5(22)*acd5(40)
      acd5(47)=-acd5(19)*acd5(34)
      acd5(48)=-acd5(14)*acd5(37)
      acd5(49)=-acd5(10)*acd5(31)
      acd5(50)=acd5(22)*acd5(38)
      acd5(50)=-acd5(39)+acd5(50)
      acd5(50)=acd5(21)*acd5(50)
      acd5(51)=acd5(19)*acd5(32)
      acd5(51)=-acd5(33)+acd5(51)
      acd5(51)=acd5(18)*acd5(51)
      acd5(52)=acd5(14)*acd5(35)
      acd5(52)=-acd5(36)+acd5(52)
      acd5(52)=acd5(13)*acd5(52)
      acd5(53)=acd5(10)*acd5(29)
      acd5(53)=-acd5(30)+acd5(53)
      acd5(53)=acd5(9)*acd5(53)
      acd5(54)=acd5(1)*acd5(7)
      brack=acd5(41)+acd5(42)+acd5(43)+acd5(44)+acd5(45)+acd5(46)+acd5(47)+acd5&
      &(48)+acd5(49)+acd5(50)+acd5(51)+acd5(52)+acd5(53)+acd5(54)
   end function brack_1
!---#] function brack_1:
!---#[ function brack_2:
   function brack_2(Q, mu2) result(brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd5_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki), dimension(70) :: acd5
      complex(ki) :: brack
      acd5(1)=qshift(iv1)
      acd5(2)=dotproduct(qshift,spvae1e2)
      acd5(3)=dotproduct(qshift,spvae2e1)
      acd5(4)=abb5(24)
      acd5(5)=abb5(22)
      acd5(6)=abb5(15)
      acd5(7)=abb5(12)
      acd5(8)=spvae1e2(iv1)
      acd5(9)=dotproduct(qshift,qshift)
      acd5(10)=abb5(23)
      acd5(11)=dotproduct(qshift,spvak2e1)
      acd5(12)=dotproduct(qshift,spvae2k2)
      acd5(13)=abb5(19)
      acd5(14)=abb5(34)
      acd5(15)=dotproduct(qshift,spval3e1)
      acd5(16)=dotproduct(qshift,spvae2l3)
      acd5(17)=abb5(6)
      acd5(18)=abb5(9)
      acd5(19)=abb5(16)
      acd5(20)=spvae2e1(iv1)
      acd5(21)=dotproduct(qshift,spvae1k2)
      acd5(22)=dotproduct(qshift,spvak2e2)
      acd5(23)=abb5(28)
      acd5(24)=dotproduct(qshift,spvae1l3)
      acd5(25)=dotproduct(qshift,spval3e2)
      acd5(26)=abb5(25)
      acd5(27)=abb5(13)
      acd5(28)=spvak1e1(iv1)
      acd5(29)=abb5(18)
      acd5(30)=spvae1k1(iv1)
      acd5(31)=abb5(5)
      acd5(32)=spvak2e1(iv1)
      acd5(33)=abb5(17)
      acd5(34)=abb5(30)
      acd5(35)=spvae2k2(iv1)
      acd5(36)=abb5(20)
      acd5(37)=spvae1k2(iv1)
      acd5(38)=abb5(14)
      acd5(39)=abb5(31)
      acd5(40)=spvak2e2(iv1)
      acd5(41)=abb5(29)
      acd5(42)=spval3e1(iv1)
      acd5(43)=abb5(33)
      acd5(44)=abb5(10)
      acd5(45)=spvae2l3(iv1)
      acd5(46)=abb5(11)
      acd5(47)=spvae1l3(iv1)
      acd5(48)=abb5(32)
      acd5(49)=abb5(26)
      acd5(50)=spval3e2(iv1)
      acd5(51)=abb5(27)
      acd5(52)=acd5(24)*acd5(50)
      acd5(53)=-acd5(47)*acd5(25)
      acd5(53)=acd5(53)-acd5(52)
      acd5(53)=acd5(17)*acd5(53)
      acd5(54)=acd5(21)*acd5(40)
      acd5(55)=-acd5(37)*acd5(22)
      acd5(55)=acd5(55)-acd5(54)
      acd5(55)=acd5(13)*acd5(55)
      acd5(56)=-acd5(47)*acd5(26)
      acd5(57)=-acd5(37)*acd5(23)
      acd5(58)=2.0_ki*acd5(1)
      acd5(59)=acd5(6)*acd5(58)
      acd5(60)=acd5(9)*acd5(4)
      acd5(60)=acd5(60)+acd5(10)
      acd5(61)=-acd5(8)*acd5(60)
      acd5(53)=acd5(61)+acd5(55)+acd5(53)+acd5(59)+acd5(56)+acd5(57)
      acd5(53)=acd5(3)*acd5(53)
      acd5(55)=-acd5(3)*acd5(4)
      acd5(55)=acd5(55)+acd5(5)
      acd5(55)=acd5(58)*acd5(55)
      acd5(56)=acd5(15)*acd5(45)
      acd5(57)=-acd5(42)*acd5(16)
      acd5(57)=acd5(57)-acd5(56)
      acd5(57)=acd5(17)*acd5(57)
      acd5(59)=acd5(11)*acd5(35)
      acd5(61)=-acd5(32)*acd5(12)
      acd5(61)=acd5(61)-acd5(59)
      acd5(61)=acd5(13)*acd5(61)
      acd5(62)=-acd5(42)*acd5(18)
      acd5(63)=-acd5(32)*acd5(14)
      acd5(60)=-acd5(20)*acd5(60)
      acd5(55)=acd5(60)+acd5(61)+acd5(57)+acd5(62)+acd5(63)+acd5(55)
      acd5(55)=acd5(2)*acd5(55)
      acd5(57)=-acd5(17)*acd5(25)
      acd5(57)=acd5(57)-acd5(26)
      acd5(57)=acd5(24)*acd5(57)
      acd5(60)=-acd5(13)*acd5(22)
      acd5(60)=acd5(60)-acd5(23)
      acd5(60)=acd5(21)*acd5(60)
      acd5(61)=acd5(9)*acd5(6)
      acd5(57)=acd5(61)+acd5(27)+acd5(60)+acd5(57)
      acd5(57)=acd5(20)*acd5(57)
      acd5(60)=-acd5(17)*acd5(16)
      acd5(60)=acd5(60)-acd5(18)
      acd5(60)=acd5(15)*acd5(60)
      acd5(61)=-acd5(13)*acd5(12)
      acd5(61)=acd5(61)-acd5(14)
      acd5(61)=acd5(11)*acd5(61)
      acd5(62)=acd5(9)*acd5(5)
      acd5(60)=acd5(62)+acd5(19)+acd5(61)+acd5(60)
      acd5(60)=acd5(8)*acd5(60)
      acd5(61)=acd5(30)*acd5(31)
      acd5(62)=acd5(28)*acd5(29)
      acd5(63)=acd5(50)*acd5(51)
      acd5(64)=acd5(45)*acd5(46)
      acd5(65)=acd5(40)*acd5(41)
      acd5(66)=acd5(35)*acd5(36)
      acd5(67)=-acd5(25)*acd5(48)
      acd5(67)=acd5(49)+acd5(67)
      acd5(67)=acd5(47)*acd5(67)
      acd5(68)=-acd5(16)*acd5(43)
      acd5(68)=acd5(44)+acd5(68)
      acd5(68)=acd5(42)*acd5(68)
      acd5(69)=-acd5(22)*acd5(38)
      acd5(69)=acd5(39)+acd5(69)
      acd5(69)=acd5(37)*acd5(69)
      acd5(70)=-acd5(12)*acd5(33)
      acd5(70)=acd5(34)+acd5(70)
      acd5(70)=acd5(32)*acd5(70)
      acd5(52)=-acd5(48)*acd5(52)
      acd5(54)=-acd5(38)*acd5(54)
      acd5(56)=-acd5(43)*acd5(56)
      acd5(59)=-acd5(33)*acd5(59)
      acd5(58)=-acd5(7)*acd5(58)
      brack=acd5(52)+acd5(53)+acd5(54)+acd5(55)+acd5(56)+acd5(57)+acd5(58)+acd5&
      &(59)+acd5(60)+acd5(61)+acd5(62)+acd5(63)+acd5(64)+acd5(65)+acd5(66)+acd5&
      &(67)+acd5(68)+acd5(69)+acd5(70)
   end function brack_2
!---#] function brack_2:
!---#[ function brack_3:
   function brack_3(Q, mu2) result(brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd5_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki), dimension(64) :: acd5
      complex(ki) :: brack
      acd5(1)=d(iv1,iv2)
      acd5(2)=dotproduct(qshift,spvae1e2)
      acd5(3)=dotproduct(qshift,spvae2e1)
      acd5(4)=abb5(24)
      acd5(5)=abb5(22)
      acd5(6)=abb5(15)
      acd5(7)=abb5(12)
      acd5(8)=qshift(iv1)
      acd5(9)=spvae1e2(iv2)
      acd5(10)=spvae2e1(iv2)
      acd5(11)=qshift(iv2)
      acd5(12)=spvae1e2(iv1)
      acd5(13)=spvae2e1(iv1)
      acd5(14)=dotproduct(qshift,qshift)
      acd5(15)=abb5(23)
      acd5(16)=spvak2e1(iv2)
      acd5(17)=dotproduct(qshift,spvae2k2)
      acd5(18)=abb5(19)
      acd5(19)=abb5(34)
      acd5(20)=spvae2k2(iv2)
      acd5(21)=dotproduct(qshift,spvak2e1)
      acd5(22)=spval3e1(iv2)
      acd5(23)=dotproduct(qshift,spvae2l3)
      acd5(24)=abb5(6)
      acd5(25)=abb5(9)
      acd5(26)=spvae2l3(iv2)
      acd5(27)=dotproduct(qshift,spval3e1)
      acd5(28)=spvak2e1(iv1)
      acd5(29)=spvae2k2(iv1)
      acd5(30)=spval3e1(iv1)
      acd5(31)=spvae2l3(iv1)
      acd5(32)=spvae1k2(iv2)
      acd5(33)=dotproduct(qshift,spvak2e2)
      acd5(34)=abb5(28)
      acd5(35)=spvak2e2(iv2)
      acd5(36)=dotproduct(qshift,spvae1k2)
      acd5(37)=spvae1l3(iv2)
      acd5(38)=dotproduct(qshift,spval3e2)
      acd5(39)=abb5(25)
      acd5(40)=spval3e2(iv2)
      acd5(41)=dotproduct(qshift,spvae1l3)
      acd5(42)=spvae1k2(iv1)
      acd5(43)=spvak2e2(iv1)
      acd5(44)=spvae1l3(iv1)
      acd5(45)=spval3e2(iv1)
      acd5(46)=abb5(17)
      acd5(47)=abb5(14)
      acd5(48)=abb5(33)
      acd5(49)=abb5(32)
      acd5(50)=acd5(2)*acd5(10)
      acd5(51)=acd5(3)*acd5(9)
      acd5(50)=acd5(50)+acd5(51)
      acd5(50)=acd5(8)*acd5(50)
      acd5(51)=acd5(2)*acd5(13)
      acd5(52)=acd5(3)*acd5(12)
      acd5(51)=acd5(51)+acd5(52)
      acd5(51)=acd5(11)*acd5(51)
      acd5(52)=acd5(1)*acd5(3)
      acd5(53)=acd5(2)*acd5(52)
      acd5(50)=acd5(51)+acd5(53)+acd5(50)
      acd5(50)=acd5(4)*acd5(50)
      acd5(51)=acd5(1)*acd5(2)
      acd5(53)=-acd5(8)*acd5(9)
      acd5(54)=-acd5(11)*acd5(12)
      acd5(51)=acd5(54)-acd5(51)+acd5(53)
      acd5(51)=acd5(5)*acd5(51)
      acd5(53)=-acd5(8)*acd5(10)
      acd5(54)=-acd5(11)*acd5(13)
      acd5(52)=acd5(54)-acd5(52)+acd5(53)
      acd5(52)=acd5(6)*acd5(52)
      acd5(53)=acd5(7)*acd5(1)
      acd5(50)=acd5(53)+acd5(52)+acd5(51)+acd5(50)
      acd5(51)=acd5(16)*acd5(12)
      acd5(52)=acd5(28)*acd5(9)
      acd5(51)=acd5(51)+acd5(52)
      acd5(52)=acd5(17)*acd5(18)
      acd5(52)=acd5(19)+acd5(52)
      acd5(51)=acd5(51)*acd5(52)
      acd5(52)=acd5(22)*acd5(12)
      acd5(53)=acd5(30)*acd5(9)
      acd5(52)=acd5(52)+acd5(53)
      acd5(53)=acd5(23)*acd5(24)
      acd5(53)=acd5(25)+acd5(53)
      acd5(52)=acd5(52)*acd5(53)
      acd5(53)=acd5(32)*acd5(13)
      acd5(54)=acd5(42)*acd5(10)
      acd5(53)=acd5(53)+acd5(54)
      acd5(54)=acd5(33)*acd5(18)
      acd5(54)=acd5(34)+acd5(54)
      acd5(53)=acd5(53)*acd5(54)
      acd5(54)=acd5(37)*acd5(13)
      acd5(55)=acd5(44)*acd5(10)
      acd5(54)=acd5(54)+acd5(55)
      acd5(55)=acd5(38)*acd5(24)
      acd5(55)=acd5(39)+acd5(55)
      acd5(54)=acd5(54)*acd5(55)
      acd5(55)=acd5(12)*acd5(10)
      acd5(56)=acd5(13)*acd5(9)
      acd5(55)=acd5(55)+acd5(56)
      acd5(56)=acd5(14)*acd5(4)
      acd5(56)=acd5(15)+acd5(56)
      acd5(55)=acd5(55)*acd5(56)
      acd5(56)=acd5(20)*acd5(28)
      acd5(57)=acd5(29)*acd5(16)
      acd5(56)=acd5(56)+acd5(57)
      acd5(57)=acd5(2)*acd5(18)
      acd5(57)=acd5(46)+acd5(57)
      acd5(56)=acd5(56)*acd5(57)
      acd5(57)=acd5(26)*acd5(30)
      acd5(58)=acd5(31)*acd5(22)
      acd5(57)=acd5(57)+acd5(58)
      acd5(58)=acd5(2)*acd5(24)
      acd5(58)=acd5(48)+acd5(58)
      acd5(57)=acd5(57)*acd5(58)
      acd5(58)=acd5(35)*acd5(42)
      acd5(59)=acd5(43)*acd5(32)
      acd5(58)=acd5(58)+acd5(59)
      acd5(59)=acd5(3)*acd5(18)
      acd5(59)=acd5(47)+acd5(59)
      acd5(58)=acd5(58)*acd5(59)
      acd5(59)=acd5(40)*acd5(44)
      acd5(60)=acd5(45)*acd5(37)
      acd5(59)=acd5(59)+acd5(60)
      acd5(60)=acd5(3)*acd5(24)
      acd5(60)=acd5(49)+acd5(60)
      acd5(59)=acd5(59)*acd5(60)
      acd5(60)=acd5(12)*acd5(20)
      acd5(61)=acd5(9)*acd5(29)
      acd5(60)=acd5(60)+acd5(61)
      acd5(60)=acd5(21)*acd5(18)*acd5(60)
      acd5(61)=acd5(12)*acd5(26)
      acd5(62)=acd5(9)*acd5(31)
      acd5(61)=acd5(61)+acd5(62)
      acd5(61)=acd5(27)*acd5(24)*acd5(61)
      acd5(62)=acd5(13)*acd5(35)
      acd5(63)=acd5(10)*acd5(43)
      acd5(62)=acd5(62)+acd5(63)
      acd5(62)=acd5(36)*acd5(18)*acd5(62)
      acd5(63)=acd5(13)*acd5(40)
      acd5(64)=acd5(10)*acd5(45)
      acd5(63)=acd5(63)+acd5(64)
      acd5(63)=acd5(41)*acd5(24)*acd5(63)
      brack=2.0_ki*acd5(50)+acd5(51)+acd5(52)+acd5(53)+acd5(54)+acd5(55)+acd5(5&
      &6)+acd5(57)+acd5(58)+acd5(59)+acd5(60)+acd5(61)+acd5(62)+acd5(63)
   end function brack_3
!---#] function brack_3:
!---#[ function brack_4:
   function brack_4(Q, mu2) result(brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd5_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki), dimension(53) :: acd5
      complex(ki) :: brack
      acd5(1)=d(iv1,iv2)
      acd5(2)=spvae1e2(iv3)
      acd5(3)=dotproduct(qshift,spvae2e1)
      acd5(4)=abb5(24)
      acd5(5)=abb5(22)
      acd5(6)=spvae2e1(iv3)
      acd5(7)=dotproduct(qshift,spvae1e2)
      acd5(8)=abb5(15)
      acd5(9)=d(iv1,iv3)
      acd5(10)=spvae1e2(iv2)
      acd5(11)=spvae2e1(iv2)
      acd5(12)=d(iv2,iv3)
      acd5(13)=spvae1e2(iv1)
      acd5(14)=spvae2e1(iv1)
      acd5(15)=qshift(iv1)
      acd5(16)=qshift(iv2)
      acd5(17)=qshift(iv3)
      acd5(18)=spvak2e1(iv2)
      acd5(19)=spvae2k2(iv3)
      acd5(20)=abb5(19)
      acd5(21)=spvak2e1(iv3)
      acd5(22)=spvae2k2(iv2)
      acd5(23)=spval3e1(iv2)
      acd5(24)=spvae2l3(iv3)
      acd5(25)=abb5(6)
      acd5(26)=spval3e1(iv3)
      acd5(27)=spvae2l3(iv2)
      acd5(28)=spvak2e1(iv1)
      acd5(29)=spvae2k2(iv1)
      acd5(30)=spval3e1(iv1)
      acd5(31)=spvae2l3(iv1)
      acd5(32)=spvae1k2(iv2)
      acd5(33)=spvak2e2(iv3)
      acd5(34)=spvae1k2(iv3)
      acd5(35)=spvak2e2(iv2)
      acd5(36)=spvae1l3(iv2)
      acd5(37)=spval3e2(iv3)
      acd5(38)=spvae1l3(iv3)
      acd5(39)=spval3e2(iv2)
      acd5(40)=spvae1k2(iv1)
      acd5(41)=spvak2e2(iv1)
      acd5(42)=spvae1l3(iv1)
      acd5(43)=spval3e2(iv1)
      acd5(44)=-acd5(38)*acd5(39)
      acd5(45)=-acd5(36)*acd5(37)
      acd5(44)=acd5(44)+acd5(45)
      acd5(44)=acd5(14)*acd5(44)
      acd5(45)=-acd5(26)*acd5(27)
      acd5(46)=-acd5(23)*acd5(24)
      acd5(45)=acd5(45)+acd5(46)
      acd5(45)=acd5(13)*acd5(45)
      acd5(46)=-acd5(38)*acd5(43)
      acd5(47)=-acd5(37)*acd5(42)
      acd5(46)=acd5(46)+acd5(47)
      acd5(46)=acd5(11)*acd5(46)
      acd5(47)=-acd5(26)*acd5(31)
      acd5(48)=-acd5(24)*acd5(30)
      acd5(47)=acd5(47)+acd5(48)
      acd5(47)=acd5(10)*acd5(47)
      acd5(48)=-acd5(39)*acd5(42)
      acd5(49)=-acd5(36)*acd5(43)
      acd5(48)=acd5(48)+acd5(49)
      acd5(48)=acd5(6)*acd5(48)
      acd5(49)=-acd5(27)*acd5(30)
      acd5(50)=-acd5(23)*acd5(31)
      acd5(49)=acd5(49)+acd5(50)
      acd5(49)=acd5(2)*acd5(49)
      acd5(44)=acd5(49)+acd5(48)+acd5(47)+acd5(46)+acd5(44)+acd5(45)
      acd5(44)=acd5(25)*acd5(44)
      acd5(45)=-acd5(34)*acd5(35)
      acd5(46)=-acd5(32)*acd5(33)
      acd5(45)=acd5(45)+acd5(46)
      acd5(45)=acd5(14)*acd5(45)
      acd5(46)=-acd5(21)*acd5(22)
      acd5(47)=-acd5(18)*acd5(19)
      acd5(46)=acd5(46)+acd5(47)
      acd5(46)=acd5(13)*acd5(46)
      acd5(47)=-acd5(34)*acd5(41)
      acd5(48)=-acd5(33)*acd5(40)
      acd5(47)=acd5(47)+acd5(48)
      acd5(47)=acd5(11)*acd5(47)
      acd5(48)=-acd5(21)*acd5(29)
      acd5(49)=-acd5(19)*acd5(28)
      acd5(48)=acd5(48)+acd5(49)
      acd5(48)=acd5(10)*acd5(48)
      acd5(49)=-acd5(35)*acd5(40)
      acd5(50)=-acd5(32)*acd5(41)
      acd5(49)=acd5(49)+acd5(50)
      acd5(49)=acd5(6)*acd5(49)
      acd5(50)=-acd5(22)*acd5(28)
      acd5(51)=-acd5(18)*acd5(29)
      acd5(50)=acd5(50)+acd5(51)
      acd5(50)=acd5(2)*acd5(50)
      acd5(45)=acd5(50)+acd5(49)+acd5(48)+acd5(47)+acd5(45)+acd5(46)
      acd5(45)=acd5(20)*acd5(45)
      acd5(46)=-acd5(1)*acd5(7)
      acd5(47)=-acd5(13)*acd5(16)
      acd5(48)=-acd5(10)*acd5(15)
      acd5(46)=acd5(48)+acd5(46)+acd5(47)
      acd5(46)=acd5(6)*acd5(46)
      acd5(47)=-acd5(1)*acd5(3)
      acd5(48)=-acd5(14)*acd5(16)
      acd5(49)=-acd5(11)*acd5(15)
      acd5(47)=acd5(49)+acd5(47)+acd5(48)
      acd5(47)=acd5(2)*acd5(47)
      acd5(48)=-acd5(9)*acd5(7)
      acd5(49)=-acd5(13)*acd5(17)
      acd5(48)=acd5(48)+acd5(49)
      acd5(48)=acd5(11)*acd5(48)
      acd5(49)=-acd5(9)*acd5(3)
      acd5(50)=-acd5(14)*acd5(17)
      acd5(49)=acd5(49)+acd5(50)
      acd5(49)=acd5(10)*acd5(49)
      acd5(50)=acd5(14)*acd5(12)
      acd5(51)=-acd5(7)*acd5(50)
      acd5(52)=acd5(13)*acd5(12)
      acd5(53)=-acd5(3)*acd5(52)
      acd5(46)=acd5(47)+acd5(46)+acd5(49)+acd5(48)+acd5(51)+acd5(53)
      acd5(46)=acd5(4)*acd5(46)
      acd5(47)=acd5(11)*acd5(9)
      acd5(48)=acd5(6)*acd5(1)
      acd5(47)=acd5(48)+acd5(47)+acd5(50)
      acd5(47)=acd5(8)*acd5(47)
      acd5(48)=acd5(10)*acd5(9)
      acd5(49)=acd5(2)*acd5(1)
      acd5(48)=acd5(49)+acd5(48)+acd5(52)
      acd5(48)=acd5(5)*acd5(48)
      acd5(46)=acd5(46)+acd5(48)+acd5(47)
      brack=acd5(44)+acd5(45)+2.0_ki*acd5(46)
   end function brack_4
!---#] function brack_4:
!---#[ function brack_5:
   function brack_5(Q, mu2) result(brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd5_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki), dimension(21) :: acd5
      complex(ki) :: brack
      acd5(1)=d(iv1,iv2)
      acd5(2)=spvae1e2(iv3)
      acd5(3)=spvae2e1(iv4)
      acd5(4)=abb5(24)
      acd5(5)=spvae1e2(iv4)
      acd5(6)=spvae2e1(iv3)
      acd5(7)=d(iv1,iv3)
      acd5(8)=spvae1e2(iv2)
      acd5(9)=spvae2e1(iv2)
      acd5(10)=d(iv1,iv4)
      acd5(11)=d(iv2,iv3)
      acd5(12)=spvae1e2(iv1)
      acd5(13)=spvae2e1(iv1)
      acd5(14)=d(iv2,iv4)
      acd5(15)=d(iv3,iv4)
      acd5(16)=acd5(13)*acd5(11)
      acd5(17)=acd5(9)*acd5(7)
      acd5(18)=acd5(6)*acd5(1)
      acd5(16)=acd5(18)+acd5(16)+acd5(17)
      acd5(16)=acd5(5)*acd5(16)
      acd5(17)=acd5(13)*acd5(14)
      acd5(18)=acd5(9)*acd5(10)
      acd5(19)=acd5(3)*acd5(1)
      acd5(17)=acd5(19)+acd5(17)+acd5(18)
      acd5(17)=acd5(2)*acd5(17)
      acd5(18)=acd5(9)*acd5(12)
      acd5(19)=acd5(8)*acd5(13)
      acd5(18)=acd5(18)+acd5(19)
      acd5(18)=acd5(15)*acd5(18)
      acd5(19)=acd5(12)*acd5(14)
      acd5(20)=acd5(8)*acd5(10)
      acd5(19)=acd5(19)+acd5(20)
      acd5(19)=acd5(6)*acd5(19)
      acd5(20)=acd5(12)*acd5(11)
      acd5(21)=acd5(8)*acd5(7)
      acd5(20)=acd5(20)+acd5(21)
      acd5(20)=acd5(3)*acd5(20)
      acd5(16)=acd5(17)+acd5(20)+acd5(16)+acd5(19)+acd5(18)
      brack=2.0_ki*acd5(16)*acd5(4)
   end function brack_5
!---#] function brack_5:
!---#[ function derivative:
   function derivative(mu2,i1,i2,i3,i4) result(numerator)
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd5_0h0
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
end module     p0_gg_hhh_d5_0h0l1d
