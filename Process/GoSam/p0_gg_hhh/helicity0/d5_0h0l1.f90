module     p0_gg_hhh_d5_0h0l1
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d5_0h0l1. &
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
      use p0_gg_hhh_abbrevd5_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki) :: brack
      complex(ki) :: acc5(41)
      complex(ki) :: QspQ
      complex(ki) :: Qspvak2e2
      complex(ki) :: Qspvae1k2
      complex(ki) :: Qspval3e2
      complex(ki) :: Qspvae1l3
      complex(ki) :: Qspvae1e2
      complex(ki) :: Qspvae2e1
      complex(ki) :: Qspvae2k2
      complex(ki) :: Qspvak2e1
      complex(ki) :: Qspvae2l3
      complex(ki) :: Qspval3e1
      complex(ki) :: Qspvak1e1
      complex(ki) :: Qspvae1k1
      QspQ = dotproduct(Q,Q)
      Qspvak2e2 = dotproduct(Q,spvak2e2)
      Qspvae1k2 = dotproduct(Q,spvae1k2)
      Qspval3e2 = dotproduct(Q,spval3e2)
      Qspvae1l3 = dotproduct(Q,spvae1l3)
      Qspvae1e2 = dotproduct(Q,spvae1e2)
      Qspvae2e1 = dotproduct(Q,spvae2e1)
      Qspvae2k2 = dotproduct(Q,spvae2k2)
      Qspvak2e1 = dotproduct(Q,spvak2e1)
      Qspvae2l3 = dotproduct(Q,spvae2l3)
      Qspval3e1 = dotproduct(Q,spval3e1)
      Qspvak1e1 = dotproduct(Q,spvak1e1)
      Qspvae1k1 = dotproduct(Q,spvae1k1)
      acc5(1)=abb5(5)
      acc5(2)=abb5(6)
      acc5(3)=abb5(7)
      acc5(4)=abb5(9)
      acc5(5)=abb5(10)
      acc5(6)=abb5(11)
      acc5(7)=abb5(12)
      acc5(8)=abb5(13)
      acc5(9)=abb5(14)
      acc5(10)=abb5(15)
      acc5(11)=abb5(16)
      acc5(12)=abb5(17)
      acc5(13)=abb5(18)
      acc5(14)=abb5(19)
      acc5(15)=abb5(20)
      acc5(16)=abb5(22)
      acc5(17)=abb5(23)
      acc5(18)=abb5(24)
      acc5(19)=abb5(25)
      acc5(20)=abb5(26)
      acc5(21)=abb5(27)
      acc5(22)=abb5(28)
      acc5(23)=abb5(29)
      acc5(24)=abb5(30)
      acc5(25)=abb5(31)
      acc5(26)=abb5(32)
      acc5(27)=abb5(33)
      acc5(28)=abb5(34)
      acc5(29)=QspQ*acc5(10)
      acc5(30)=-Qspvak2e2*acc5(14)
      acc5(30)=acc5(22)+acc5(30)
      acc5(30)=Qspvae1k2*acc5(30)
      acc5(31)=-Qspval3e2*acc5(2)
      acc5(31)=acc5(19)+acc5(31)
      acc5(31)=Qspvae1l3*acc5(31)
      acc5(32)=QspQ*acc5(18)
      acc5(32)=acc5(17)+acc5(32)
      acc5(32)=Qspvae1e2*acc5(32)
      acc5(29)=acc5(32)+acc5(31)+acc5(30)+acc5(8)+acc5(29)
      acc5(29)=Qspvae2e1*acc5(29)
      acc5(30)=QspQ*acc5(16)
      acc5(31)=-Qspvae2k2*acc5(14)
      acc5(31)=acc5(28)+acc5(31)
      acc5(31)=Qspvak2e1*acc5(31)
      acc5(32)=-Qspvae2l3*acc5(2)
      acc5(32)=acc5(4)+acc5(32)
      acc5(32)=Qspval3e1*acc5(32)
      acc5(30)=acc5(32)+acc5(31)+acc5(11)+acc5(30)
      acc5(30)=Qspvae1e2*acc5(30)
      acc5(31)=acc5(13)*Qspvak1e1
      acc5(32)=acc5(1)*Qspvae1k1
      acc5(33)=Qspvak2e2*acc5(23)
      acc5(34)=Qspvae2k2*acc5(15)
      acc5(35)=Qspval3e2*acc5(21)
      acc5(36)=Qspvae2l3*acc5(6)
      acc5(37)=QspQ*acc5(7)
      acc5(38)=Qspvae2k2*acc5(12)
      acc5(38)=acc5(24)+acc5(38)
      acc5(38)=Qspvak2e1*acc5(38)
      acc5(39)=Qspvak2e2*acc5(9)
      acc5(39)=acc5(25)+acc5(39)
      acc5(39)=Qspvae1k2*acc5(39)
      acc5(40)=Qspvae2l3*acc5(27)
      acc5(40)=acc5(5)+acc5(40)
      acc5(40)=Qspval3e1*acc5(40)
      acc5(41)=Qspval3e2*acc5(26)
      acc5(41)=acc5(20)+acc5(41)
      acc5(41)=Qspvae1l3*acc5(41)
      brack=acc5(3)+acc5(29)+acc5(30)+acc5(31)+acc5(32)+acc5(33)+acc5(34)+acc5(&
      &35)+acc5(36)+acc5(37)+acc5(38)+acc5(39)+acc5(40)+acc5(41)
   end  function brack_1
!---#] function brack_1:
!---#[ numerator interfaces:
   !------#[ subroutine numerator_ninja:
   subroutine numerator_ninja(ncut, Q_ext, mu2_ext, numerator) &
   & bind(c, name="p0_gg_hhh_d5_0h0l1_ninja")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd5_0h0
      implicit none
      integer(c_int), intent(in) :: ncut
      complex(ki_nin), dimension(0:3), intent(in) :: Q_ext
      complex(ki_nin), intent(in) :: mu2_ext
      complex(ki_nin), intent(out) :: numerator
      complex(ki) :: d5
      ! The Q that goes into the diagram
      complex(ki), dimension(4) :: Q
      complex(ki) :: mu2
      real(ki), dimension(0:3) :: qshift
      qshift = k3+k4+k5
      Q(1:4)  =cmplx(real(+Q_ext(0:3)  -qshift(:),  ki_nin), aimag(+Q_ext(0:3))&
      &, ki)
      d5 = 0.0_ki
      d5 = (cond(epspow.eq.0,brack_1,Q,mu2))
      numerator = cmplx(real(d5, ki), aimag(d5), ki_nin)
   end subroutine numerator_ninja
   !------#] subroutine numerator_ninja:
!---#] numerator interfaces:
end module p0_gg_hhh_d5_0h0l1
