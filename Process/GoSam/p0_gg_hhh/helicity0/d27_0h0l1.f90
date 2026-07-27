module     p0_gg_hhh_d27_0h0l1
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d27_0h0l1 &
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
      use p0_gg_hhh_abbrevd27_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki) :: brack
      complex(ki) :: acc27(47)
      complex(ki) :: Qspvak1e2
      complex(ki) :: Qspvae2k1
      complex(ki) :: Qspvak2e1
      complex(ki) :: Qspvae1k2
      complex(ki) :: Qspval3e1
      complex(ki) :: Qspvae1l3
      complex(ki) :: Qspval4e1
      complex(ki) :: Qspvae1l4
      complex(ki) :: QspQ
      complex(ki) :: Qspvae1e2
      complex(ki) :: Qspvae2e1
      Qspvak1e2 = dotproduct(Q,spvak1e2)
      Qspvae2k1 = dotproduct(Q,spvae2k1)
      Qspvak2e1 = dotproduct(Q,spvak2e1)
      Qspvae1k2 = dotproduct(Q,spvae1k2)
      Qspval3e1 = dotproduct(Q,spval3e1)
      Qspvae1l3 = dotproduct(Q,spvae1l3)
      Qspval4e1 = dotproduct(Q,spval4e1)
      Qspvae1l4 = dotproduct(Q,spvae1l4)
      QspQ = dotproduct(Q,Q)
      Qspvae1e2 = dotproduct(Q,spvae1e2)
      Qspvae2e1 = dotproduct(Q,spvae2e1)
      acc27(1)=abb27(7)
      acc27(2)=abb27(9)
      acc27(3)=abb27(10)
      acc27(4)=abb27(11)
      acc27(5)=abb27(12)
      acc27(6)=abb27(13)
      acc27(7)=abb27(14)
      acc27(8)=abb27(15)
      acc27(9)=abb27(16)
      acc27(10)=abb27(17)
      acc27(11)=abb27(18)
      acc27(12)=abb27(19)
      acc27(13)=abb27(20)
      acc27(14)=abb27(21)
      acc27(15)=abb27(22)
      acc27(16)=abb27(23)
      acc27(17)=abb27(24)
      acc27(18)=abb27(25)
      acc27(19)=abb27(26)
      acc27(20)=abb27(27)
      acc27(21)=abb27(28)
      acc27(22)=abb27(29)
      acc27(23)=abb27(30)
      acc27(24)=abb27(31)
      acc27(25)=abb27(32)
      acc27(26)=abb27(33)
      acc27(27)=abb27(34)
      acc27(28)=abb27(35)
      acc27(29)=abb27(36)
      acc27(30)=abb27(37)
      acc27(31)=abb27(38)
      acc27(32)=abb27(39)
      acc27(33)=abb27(40)
      acc27(34)=abb27(41)
      acc27(35)=abb27(42)
      acc27(36)=abb27(43)
      acc27(37)=Qspvak1e2*acc27(15)
      acc27(38)=Qspvae2k1*acc27(24)
      acc27(39)=Qspvak2e1*acc27(21)
      acc27(40)=Qspvae1k2*acc27(31)
      acc27(41)=Qspval3e1*acc27(12)
      acc27(42)=Qspvae1l3*acc27(25)
      acc27(43)=Qspval4e1*acc27(29)
      acc27(44)=Qspvae1l4*acc27(27)
      acc27(45)=QspQ*acc27(19)
      acc27(37)=acc27(45)+acc27(44)+acc27(43)+acc27(42)+acc27(41)+acc27(40)+acc&
      &27(39)+acc27(38)+acc27(4)+acc27(37)
      acc27(37)=QspQ*acc27(37)
      acc27(38)=Qspvak1e2*acc27(36)
      acc27(39)=Qspvak2e1*acc27(28)
      acc27(40)=Qspval3e1*acc27(30)
      acc27(41)=Qspval4e1*acc27(32)
      acc27(38)=acc27(41)+acc27(40)+acc27(39)+acc27(18)+acc27(38)
      acc27(38)=Qspvae1l4*acc27(38)
      acc27(39)=Qspvak1e2*acc27(17)
      acc27(40)=Qspvak2e1*acc27(7)
      acc27(41)=Qspval3e1*acc27(11)
      acc27(39)=acc27(41)+acc27(40)+acc27(14)+acc27(39)
      acc27(39)=Qspvae1l3*acc27(39)
      acc27(40)=Qspvae2k1*acc27(35)
      acc27(41)=Qspvae1k2*acc27(34)
      acc27(42)=Qspvae1l3*acc27(33)
      acc27(40)=acc27(42)+acc27(41)+acc27(26)+acc27(40)
      acc27(40)=Qspval4e1*acc27(40)
      acc27(41)=Qspvae2k1*acc27(3)
      acc27(42)=Qspvae1k2*acc27(22)
      acc27(41)=acc27(42)+acc27(13)+acc27(41)
      acc27(41)=Qspval3e1*acc27(41)
      acc27(42)=Qspvae1e2*acc27(9)
      acc27(43)=Qspvae1e2*acc27(1)
      acc27(43)=acc27(16)+acc27(43)
      acc27(43)=Qspvae2e1*acc27(43)
      acc27(44)=Qspvak1e2*acc27(23)
      acc27(45)=Qspvae2k1*acc27(5)
      acc27(46)=-Qspvae2k1*acc27(8)
      acc27(46)=acc27(2)+acc27(46)
      acc27(46)=Qspvak2e1*acc27(46)
      acc27(47)=-Qspvak1e2*acc27(20)
      acc27(47)=acc27(10)+acc27(47)
      acc27(47)=Qspvae1k2*acc27(47)
      brack=acc27(6)+acc27(37)+acc27(38)+acc27(39)+acc27(40)+acc27(41)+acc27(42&
      &)+acc27(43)+acc27(44)+acc27(45)+acc27(46)+acc27(47)
   end  function brack_1
!---#] function brack_1:
!---#[ numerator interfaces:
   !------#[ subroutine numerator_ninja:
   subroutine numerator_ninja(ncut, Q_ext, mu2_ext, numerator) &
   & bind(c, name="p0_gg_hhh_d27_0h0l1_ninja")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd27_0h0
      implicit none
      integer(c_int), intent(in) :: ncut
      complex(ki_nin), dimension(0:3), intent(in) :: Q_ext
      complex(ki_nin), intent(in) :: mu2_ext
      complex(ki_nin), intent(out) :: numerator
      complex(ki) :: d27
      ! The Q that goes into the diagram
      complex(ki), dimension(4) :: Q
      complex(ki) :: mu2
      real(ki), dimension(0:3) :: qshift
      qshift = k3+k4
      Q(1:4)  =cmplx(real(+Q_ext(0:3)  -qshift(:),  ki_nin), aimag(+Q_ext(0:3))&
      &, ki)
      d27 = 0.0_ki
      d27 = (cond(epspow.eq.0,brack_1,Q,mu2))
      numerator = cmplx(real(d27, ki), aimag(d27), ki_nin)
   end subroutine numerator_ninja
   !------#] subroutine numerator_ninja:
!---#] numerator interfaces:
end module p0_gg_hhh_d27_0h0l1
