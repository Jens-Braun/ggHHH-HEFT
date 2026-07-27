module     p0_gg_hhh_d15_0h0l1
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d15_0h0l1 &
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
      use p0_gg_hhh_abbrevd15_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki) :: brack
      complex(ki) :: acc15(56)
      complex(ki) :: Qspvae2e1
      complex(ki) :: QspQ
      complex(ki) :: Qspvak2e1
      complex(ki) :: Qspval3e1
      complex(ki) :: Qspval4e1
      complex(ki) :: Qspvae1e2
      complex(ki) :: Qspvae1l3
      complex(ki) :: Qspvae1l4
      complex(ki) :: Qspvae1k2
      complex(ki) :: Qspvae2l4
      complex(ki) :: Qspvae2l3
      complex(ki) :: Qspval4e2
      complex(ki) :: Qspval3e2
      complex(ki) :: Qspvae2k2
      complex(ki) :: Qspvak2e2
      complex(ki) :: Qspvae1k1
      complex(ki) :: Qspvak1e1
      Qspvae2e1 = dotproduct(Q,spvae2e1)
      QspQ = dotproduct(Q,Q)
      Qspvak2e1 = dotproduct(Q,spvak2e1)
      Qspval3e1 = dotproduct(Q,spval3e1)
      Qspval4e1 = dotproduct(Q,spval4e1)
      Qspvae1e2 = dotproduct(Q,spvae1e2)
      Qspvae1l3 = dotproduct(Q,spvae1l3)
      Qspvae1l4 = dotproduct(Q,spvae1l4)
      Qspvae1k2 = dotproduct(Q,spvae1k2)
      Qspvae2l4 = dotproduct(Q,spvae2l4)
      Qspvae2l3 = dotproduct(Q,spvae2l3)
      Qspval4e2 = dotproduct(Q,spval4e2)
      Qspval3e2 = dotproduct(Q,spval3e2)
      Qspvae2k2 = dotproduct(Q,spvae2k2)
      Qspvak2e2 = dotproduct(Q,spvak2e2)
      Qspvae1k1 = dotproduct(Q,spvae1k1)
      Qspvak1e1 = dotproduct(Q,spvak1e1)
      acc15(1)=abb15(7)
      acc15(2)=abb15(8)
      acc15(3)=abb15(9)
      acc15(4)=abb15(11)
      acc15(5)=abb15(12)
      acc15(6)=abb15(13)
      acc15(7)=abb15(14)
      acc15(8)=abb15(16)
      acc15(9)=abb15(17)
      acc15(10)=abb15(18)
      acc15(11)=abb15(19)
      acc15(12)=abb15(20)
      acc15(13)=abb15(21)
      acc15(14)=abb15(22)
      acc15(15)=abb15(23)
      acc15(16)=abb15(24)
      acc15(17)=abb15(25)
      acc15(18)=abb15(26)
      acc15(19)=abb15(27)
      acc15(20)=abb15(28)
      acc15(21)=abb15(29)
      acc15(22)=abb15(30)
      acc15(23)=abb15(31)
      acc15(24)=abb15(32)
      acc15(25)=abb15(33)
      acc15(26)=abb15(34)
      acc15(27)=abb15(35)
      acc15(28)=abb15(36)
      acc15(29)=abb15(37)
      acc15(30)=abb15(38)
      acc15(31)=abb15(39)
      acc15(32)=abb15(40)
      acc15(33)=abb15(41)
      acc15(34)=abb15(43)
      acc15(35)=acc15(22)*Qspvae2e1
      acc15(35)=acc15(35)+acc15(20)
      acc15(35)=acc15(35)*QspQ
      acc15(36)=acc15(10)*Qspvak2e1
      acc15(37)=acc15(13)*Qspval3e1
      acc15(38)=acc15(21)*Qspvae2e1
      acc15(39)=acc15(30)*Qspval4e1
      acc15(35)=acc15(39)+acc15(38)+acc15(37)+acc15(36)+acc15(7)+acc15(35)
      acc15(35)=Qspvae1e2*acc15(35)
      acc15(36)=acc15(12)*Qspvae1l3
      acc15(37)=acc15(17)*QspQ
      acc15(38)=acc15(27)*Qspvae1l4
      acc15(39)=acc15(31)*Qspvae1k2
      acc15(36)=acc15(39)+acc15(38)+acc15(37)+acc15(36)+acc15(4)
      acc15(36)=Qspvae2e1*acc15(36)
      acc15(37)=Qspvae2l4*Qspval4e1
      acc15(38)=Qspvae2l3*Qspval3e1
      acc15(37)=acc15(37)+acc15(38)
      acc15(38)=acc15(2)*Qspvae1e2
      acc15(38)=acc15(15)-acc15(38)
      acc15(37)=acc15(37)*acc15(38)
      acc15(38)=Qspval4e2*Qspvae1l4
      acc15(39)=Qspval3e2*Qspvae1l3
      acc15(38)=acc15(38)+acc15(39)
      acc15(39)=acc15(2)*Qspvae2e1
      acc15(39)=acc15(18)-acc15(39)
      acc15(38)=acc15(38)*acc15(39)
      acc15(39)=Qspvae2k2*Qspvak2e1
      acc15(40)=-Qspvae1e2*acc15(39)
      acc15(41)=Qspvak2e2*Qspvae1k2
      acc15(42)=-Qspvae2e1*acc15(41)
      acc15(40)=acc15(40)+acc15(42)
      acc15(40)=acc15(8)*acc15(40)
      acc15(42)=acc15(5)*Qspval3e1
      acc15(43)=acc15(6)*Qspvak2e1
      acc15(44)=acc15(9)*Qspvae1k2
      acc15(45)=acc15(14)*QspQ
      acc15(46)=acc15(16)*Qspvae2k2
      acc15(47)=acc15(19)*Qspvae1l3
      acc15(48)=acc15(23)*Qspvak2e2
      acc15(49)=acc15(24)*Qspvae2l4
      acc15(50)=acc15(25)*Qspval4e2
      acc15(51)=acc15(26)*Qspvae1l4
      acc15(39)=acc15(28)*acc15(39)
      acc15(52)=acc15(29)*Qspval4e1
      acc15(53)=acc15(32)*Qspvae2l3
      acc15(54)=acc15(33)*Qspval3e2
      acc15(41)=acc15(34)*acc15(41)
      acc15(55)=Qspvae1k1*acc15(11)
      acc15(56)=Qspvak1e1*acc15(1)
      brack=acc15(3)+acc15(35)+acc15(36)+acc15(37)+acc15(38)+acc15(39)+acc15(40&
      &)+acc15(41)+acc15(42)+acc15(43)+acc15(44)+acc15(45)+acc15(46)+acc15(47)+&
      &acc15(48)+acc15(49)+acc15(50)+acc15(51)+acc15(52)+acc15(53)+acc15(54)+ac&
      &c15(55)+acc15(56)
   end  function brack_1
!---#] function brack_1:
!---#[ numerator interfaces:
   !------#[ subroutine numerator_ninja:
   subroutine numerator_ninja(ncut, Q_ext, mu2_ext, numerator) &
   & bind(c, name="p0_gg_hhh_d15_0h0l1_ninja")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd15_0h0
      implicit none
      integer(c_int), intent(in) :: ncut
      complex(ki_nin), dimension(0:3), intent(in) :: Q_ext
      complex(ki_nin), intent(in) :: mu2_ext
      complex(ki_nin), intent(out) :: numerator
      complex(ki) :: d15
      ! The Q that goes into the diagram
      complex(ki), dimension(4) :: Q
      complex(ki) :: mu2
      real(ki), dimension(0:3) :: qshift
      qshift = k3+k4+k5
      Q(1:4)  =cmplx(real(+Q_ext(0:3)  -qshift(:),  ki_nin), aimag(+Q_ext(0:3))&
      &, ki)
      d15 = 0.0_ki
      d15 = (cond(epspow.eq.0,brack_1,Q,mu2))
      numerator = cmplx(real(d15, ki), aimag(d15), ki_nin)
   end subroutine numerator_ninja
   !------#] subroutine numerator_ninja:
!---#] numerator interfaces:
end module p0_gg_hhh_d15_0h0l1
