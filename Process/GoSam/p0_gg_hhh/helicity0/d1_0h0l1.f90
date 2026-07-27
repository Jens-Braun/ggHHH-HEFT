module     p0_gg_hhh_d1_0h0l1
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d1_0h0l1. &
   ! &f90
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
      use p0_gg_hhh_abbrevd1_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki) :: brack
      complex(ki) :: acc1(16)
      complex(ki) :: Qspvae2e1
      complex(ki) :: Qspvae1e2
      complex(ki) :: Qspvae1k2
      complex(ki) :: Qspvak2e1
      complex(ki) :: Qspvae1k1
      complex(ki) :: Qspvak1e1
      complex(ki) :: QspQ
      Qspvae2e1 = dotproduct(Q,spvae2e1)
      Qspvae1e2 = dotproduct(Q,spvae1e2)
      Qspvae1k2 = dotproduct(Q,spvae1k2)
      Qspvak2e1 = dotproduct(Q,spvak2e1)
      Qspvae1k1 = dotproduct(Q,spvae1k1)
      Qspvak1e1 = dotproduct(Q,spvak1e1)
      QspQ = dotproduct(Q,Q)
      acc1(1)=abb1(6)
      acc1(2)=abb1(7)
      acc1(3)=abb1(10)
      acc1(4)=abb1(11)
      acc1(5)=abb1(12)
      acc1(6)=abb1(13)
      acc1(7)=abb1(14)
      acc1(8)=abb1(15)
      acc1(9)=abb1(16)
      acc1(10)=acc1(6)*Qspvae2e1
      acc1(10)=acc1(10)+acc1(4)
      acc1(10)=Qspvae1e2*acc1(10)
      acc1(11)=acc1(3)*Qspvae2e1
      acc1(12)=Qspvae1k2*acc1(8)
      acc1(13)=Qspvak2e1*acc1(9)
      acc1(14)=Qspvae1k1*acc1(7)
      acc1(15)=Qspvak1e1*acc1(1)
      acc1(16)=QspQ*acc1(5)
      brack=acc1(2)+acc1(10)+acc1(11)+acc1(12)+acc1(13)+acc1(14)+acc1(15)+acc1(&
      &16)
   end  function brack_1
!---#] function brack_1:
!---#[ numerator interfaces:
   !------#[ subroutine numerator_ninja:
   subroutine numerator_ninja(ncut, Q_ext, mu2_ext, numerator) &
   & bind(c, name="p0_gg_hhh_d1_0h0l1_ninja")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd1_0h0
      implicit none
      integer(c_int), intent(in) :: ncut
      complex(ki_nin), dimension(0:3), intent(in) :: Q_ext
      complex(ki_nin), intent(in) :: mu2_ext
      complex(ki_nin), intent(out) :: numerator
      complex(ki) :: d1
      ! The Q that goes into the diagram
      complex(ki), dimension(4) :: Q
      complex(ki) :: mu2
      real(ki), dimension(0:3) :: qshift
      qshift = k3+k4+k5
      Q(1:4)  =cmplx(real(+Q_ext(0:3)  -qshift(:),  ki_nin), aimag(+Q_ext(0:3))&
      &, ki)
      d1 = 0.0_ki
      d1 = (cond(epspow.eq.0,brack_1,Q,mu2))
      numerator = cmplx(real(d1, ki), aimag(d1), ki_nin)
   end subroutine numerator_ninja
   !------#] subroutine numerator_ninja:
!---#] numerator interfaces:
end module p0_gg_hhh_d1_0h0l1
