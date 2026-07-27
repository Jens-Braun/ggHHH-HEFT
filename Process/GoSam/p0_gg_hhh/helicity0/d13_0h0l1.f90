module     p0_gg_hhh_d13_0h0l1
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d13_0h0l1 &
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
      use p0_gg_hhh_abbrevd13_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki) :: brack
      complex(ki) :: acc13(52)
      complex(ki) :: Qspvae2e1
      complex(ki) :: QspQ
      complex(ki) :: Qspvak1e1
      complex(ki) :: Qspval4e1
      complex(ki) :: Qspvak2e1
      complex(ki) :: Qspvae1e2
      complex(ki) :: Qspvae1l4
      complex(ki) :: Qspvae1k1
      complex(ki) :: Qspvae1k2
      complex(ki) :: Qspvae2l4
      complex(ki) :: Qspvae2k1
      complex(ki) :: Qspval4e2
      complex(ki) :: Qspvak1e2
      complex(ki) :: Qspvae2k2
      complex(ki) :: Qspvak2e2
      Qspvae2e1 = dotproduct(Q,spvae2e1)
      QspQ = dotproduct(Q,Q)
      Qspvak1e1 = dotproduct(Q,spvak1e1)
      Qspval4e1 = dotproduct(Q,spval4e1)
      Qspvak2e1 = dotproduct(Q,spvak2e1)
      Qspvae1e2 = dotproduct(Q,spvae1e2)
      Qspvae1l4 = dotproduct(Q,spvae1l4)
      Qspvae1k1 = dotproduct(Q,spvae1k1)
      Qspvae1k2 = dotproduct(Q,spvae1k2)
      Qspvae2l4 = dotproduct(Q,spvae2l4)
      Qspvae2k1 = dotproduct(Q,spvae2k1)
      Qspval4e2 = dotproduct(Q,spval4e2)
      Qspvak1e2 = dotproduct(Q,spvak1e2)
      Qspvae2k2 = dotproduct(Q,spvae2k2)
      Qspvak2e2 = dotproduct(Q,spvak2e2)
      acc13(1)=abb13(5)
      acc13(2)=abb13(6)
      acc13(3)=abb13(7)
      acc13(4)=abb13(9)
      acc13(5)=abb13(10)
      acc13(6)=abb13(11)
      acc13(7)=abb13(12)
      acc13(8)=abb13(13)
      acc13(9)=abb13(14)
      acc13(10)=abb13(15)
      acc13(11)=abb13(16)
      acc13(12)=abb13(17)
      acc13(13)=abb13(18)
      acc13(14)=abb13(20)
      acc13(15)=abb13(21)
      acc13(16)=abb13(22)
      acc13(17)=abb13(23)
      acc13(18)=abb13(25)
      acc13(19)=abb13(26)
      acc13(20)=abb13(27)
      acc13(21)=abb13(28)
      acc13(22)=abb13(29)
      acc13(23)=abb13(30)
      acc13(24)=abb13(31)
      acc13(25)=abb13(32)
      acc13(26)=abb13(33)
      acc13(27)=abb13(34)
      acc13(28)=abb13(35)
      acc13(29)=abb13(36)
      acc13(30)=abb13(37)
      acc13(31)=abb13(38)
      acc13(32)=abb13(39)
      acc13(33)=-acc13(21)*Qspvae2e1
      acc13(33)=acc13(33)+acc13(19)
      acc13(33)=acc13(33)*QspQ
      acc13(34)=acc13(13)*Qspvak1e1
      acc13(35)=acc13(20)*Qspvae2e1
      acc13(36)=acc13(27)*Qspval4e1
      acc13(37)=acc13(28)*Qspvak2e1
      acc13(33)=acc13(37)+acc13(36)+acc13(35)+acc13(34)+acc13(8)+acc13(33)
      acc13(33)=Qspvae1e2*acc13(33)
      acc13(34)=acc13(4)*Qspvae1l4
      acc13(35)=acc13(17)*Qspvae1k1
      acc13(36)=acc13(18)*QspQ
      acc13(37)=acc13(29)*Qspvae1k2
      acc13(34)=acc13(37)+acc13(36)+acc13(35)+acc13(6)+acc13(34)
      acc13(34)=Qspvae2e1*acc13(34)
      acc13(35)=Qspvae2l4*Qspval4e1
      acc13(36)=Qspvae2k1*Qspvak1e1
      acc13(35)=acc13(35)-acc13(36)
      acc13(36)=acc13(2)*Qspvae1e2
      acc13(36)=-acc13(10)+acc13(36)
      acc13(35)=acc13(35)*acc13(36)
      acc13(36)=Qspval4e2*Qspvae1l4
      acc13(37)=Qspvak1e2*Qspvae1k1
      acc13(36)=acc13(36)-acc13(37)
      acc13(37)=acc13(2)*Qspvae2e1
      acc13(37)=-acc13(15)+acc13(37)
      acc13(36)=acc13(36)*acc13(37)
      acc13(37)=Qspvae2k2*Qspvak2e1
      acc13(38)=Qspvae1e2*acc13(37)
      acc13(39)=Qspvak2e2*Qspvae1k2
      acc13(40)=Qspvae2e1*acc13(39)
      acc13(38)=acc13(38)+acc13(40)
      acc13(38)=acc13(7)*acc13(38)
      acc13(40)=acc13(1)*Qspvak2e1
      acc13(41)=acc13(5)*QspQ
      acc13(42)=acc13(9)*Qspvae1k2
      acc13(43)=acc13(11)*Qspvak2e2
      acc13(44)=acc13(12)*Qspvak1e1
      acc13(45)=acc13(14)*Qspvae2k2
      acc13(46)=acc13(16)*Qspvae1k1
      acc13(47)=acc13(22)*Qspvae2l4
      acc13(48)=acc13(23)*Qspval4e2
      acc13(49)=acc13(24)*Qspvae1l4
      acc13(37)=acc13(25)*acc13(37)
      acc13(50)=acc13(26)*Qspval4e1
      acc13(39)=acc13(30)*acc13(39)
      acc13(51)=acc13(31)*Qspvae2k1
      acc13(52)=acc13(32)*Qspvak1e2
      brack=acc13(3)+acc13(33)+acc13(34)+acc13(35)+acc13(36)+acc13(37)+acc13(38&
      &)+acc13(39)+acc13(40)+acc13(41)+acc13(42)+acc13(43)+acc13(44)+acc13(45)+&
      &acc13(46)+acc13(47)+acc13(48)+acc13(49)+acc13(50)+acc13(51)+acc13(52)
   end  function brack_1
!---#] function brack_1:
!---#[ numerator interfaces:
   !------#[ subroutine numerator_ninja:
   subroutine numerator_ninja(ncut, Q_ext, mu2_ext, numerator) &
   & bind(c, name="p0_gg_hhh_d13_0h0l1_ninja")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd13_0h0
      implicit none
      integer(c_int), intent(in) :: ncut
      complex(ki_nin), dimension(0:3), intent(in) :: Q_ext
      complex(ki_nin), intent(in) :: mu2_ext
      complex(ki_nin), intent(out) :: numerator
      complex(ki) :: d13
      ! The Q that goes into the diagram
      complex(ki), dimension(4) :: Q
      complex(ki) :: mu2
      real(ki), dimension(0:3) :: qshift
      qshift = k3+k4+k5
      Q(1:4)  =cmplx(real(+Q_ext(0:3)  -qshift(:),  ki_nin), aimag(+Q_ext(0:3))&
      &, ki)
      d13 = 0.0_ki
      d13 = (cond(epspow.eq.0,brack_1,Q,mu2))
      numerator = cmplx(real(d13, ki), aimag(d13), ki_nin)
   end subroutine numerator_ninja
   !------#] subroutine numerator_ninja:
!---#] numerator interfaces:
end module p0_gg_hhh_d13_0h0l1
