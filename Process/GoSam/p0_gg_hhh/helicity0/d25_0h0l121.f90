module     p0_gg_hhh_d25_0h0l121
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d25_0h0l1 &
   ! &21.f90
   ! generator: buildfortran_n3.py
   use config, only: ki
   use p0_gg_hhh_util, only: cond_t, d => metric_tensor
   implicit none
   private
   complex(ki), parameter :: i_ = (0.0_ki, 1.0_ki)
   integer, parameter :: ninjaidxt0 = 0
   public :: numerator_tmu
contains
!---#[ subroutine brack_0:
   subroutine brack_0(ninjaA0, brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd25_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: ninjaA0
      complex(ki), dimension(3) :: acd25
      complex(ki), dimension (0:*), intent(inout) :: brack
      acd25(1)=dotproduct(ninjaA0,ninjaA0)
      acd25(2)=abb25(36)
      acd25(3)=acd25(2)*acd25(1)**2
      brack(ninjaidxt0)=acd25(3)
   end subroutine brack_0
!---#] subroutine brack_0:
!---#[ subroutine numerator_tmu:
   subroutine numerator_tmu(ncut, a, coeffs) &
   & bind(c, name="p0_gg_hhh_d25_0h0_ninja_tmu")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki => ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd25_0h0
      implicit none
      integer(c_int), intent(in) :: ncut
      complex(ki), dimension(0:3,0:*), intent(in) :: a
      complex(ki), dimension(0:*), intent(out) :: coeffs
      integer :: t1
      complex(ki), dimension(4) :: qshift
      complex(ki), dimension(4) :: vecA0
      qshift = -k2+k3+k5
      vecA0(1:4) = - a(0:3,0)
      t1 = 0
      call cond_t(epspow.eq.t1,brack_0,vecA0, coeffs)
   end subroutine numerator_tmu
!---#] subroutine numerator_tmu:
end module     p0_gg_hhh_d25_0h0l121
