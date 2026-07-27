module     p0_gg_hhh_d7_0h0l1
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d7_0h0l1. &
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
      use p0_gg_hhh_abbrevd7_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki) :: brack
      complex(ki) :: acc7(41)
      complex(ki) :: QspQ
      complex(ki) :: Qspvak2e2
      complex(ki) :: Qspvae1k2
      complex(ki) :: Qspval4e2
      complex(ki) :: Qspvae1l4
      complex(ki) :: Qspvae1e2
      complex(ki) :: Qspvae2e1
      complex(ki) :: Qspvae2k2
      complex(ki) :: Qspvak2e1
      complex(ki) :: Qspvae2l4
      complex(ki) :: Qspval4e1
      complex(ki) :: Qspvak1e1
      complex(ki) :: Qspvae1k1
      QspQ = dotproduct(Q,Q)
      Qspvak2e2 = dotproduct(Q,spvak2e2)
      Qspvae1k2 = dotproduct(Q,spvae1k2)
      Qspval4e2 = dotproduct(Q,spval4e2)
      Qspvae1l4 = dotproduct(Q,spvae1l4)
      Qspvae1e2 = dotproduct(Q,spvae1e2)
      Qspvae2e1 = dotproduct(Q,spvae2e1)
      Qspvae2k2 = dotproduct(Q,spvae2k2)
      Qspvak2e1 = dotproduct(Q,spvak2e1)
      Qspvae2l4 = dotproduct(Q,spvae2l4)
      Qspval4e1 = dotproduct(Q,spval4e1)
      Qspvak1e1 = dotproduct(Q,spvak1e1)
      Qspvae1k1 = dotproduct(Q,spvae1k1)
      acc7(1)=abb7(5)
      acc7(2)=abb7(6)
      acc7(3)=abb7(7)
      acc7(4)=abb7(9)
      acc7(5)=abb7(10)
      acc7(6)=abb7(11)
      acc7(7)=abb7(12)
      acc7(8)=abb7(13)
      acc7(9)=abb7(14)
      acc7(10)=abb7(15)
      acc7(11)=abb7(16)
      acc7(12)=abb7(17)
      acc7(13)=abb7(18)
      acc7(14)=abb7(19)
      acc7(15)=abb7(20)
      acc7(16)=abb7(22)
      acc7(17)=abb7(23)
      acc7(18)=abb7(24)
      acc7(19)=abb7(25)
      acc7(20)=abb7(26)
      acc7(21)=abb7(27)
      acc7(22)=abb7(28)
      acc7(23)=abb7(29)
      acc7(24)=abb7(30)
      acc7(25)=abb7(31)
      acc7(26)=abb7(32)
      acc7(27)=abb7(33)
      acc7(28)=abb7(34)
      acc7(29)=QspQ*acc7(10)
      acc7(30)=-Qspvak2e2*acc7(14)
      acc7(30)=acc7(22)+acc7(30)
      acc7(30)=Qspvae1k2*acc7(30)
      acc7(31)=-Qspval4e2*acc7(2)
      acc7(31)=acc7(19)+acc7(31)
      acc7(31)=Qspvae1l4*acc7(31)
      acc7(32)=QspQ*acc7(18)
      acc7(32)=acc7(17)+acc7(32)
      acc7(32)=Qspvae1e2*acc7(32)
      acc7(29)=acc7(32)+acc7(31)+acc7(30)+acc7(8)+acc7(29)
      acc7(29)=Qspvae2e1*acc7(29)
      acc7(30)=QspQ*acc7(16)
      acc7(31)=-Qspvae2k2*acc7(14)
      acc7(31)=acc7(28)+acc7(31)
      acc7(31)=Qspvak2e1*acc7(31)
      acc7(32)=-Qspvae2l4*acc7(2)
      acc7(32)=acc7(4)+acc7(32)
      acc7(32)=Qspval4e1*acc7(32)
      acc7(30)=acc7(32)+acc7(31)+acc7(11)+acc7(30)
      acc7(30)=Qspvae1e2*acc7(30)
      acc7(31)=acc7(13)*Qspvak1e1
      acc7(32)=acc7(1)*Qspvae1k1
      acc7(33)=Qspvak2e2*acc7(23)
      acc7(34)=Qspvae2k2*acc7(15)
      acc7(35)=Qspval4e2*acc7(21)
      acc7(36)=Qspvae2l4*acc7(6)
      acc7(37)=QspQ*acc7(7)
      acc7(38)=Qspvae2k2*acc7(12)
      acc7(38)=acc7(24)+acc7(38)
      acc7(38)=Qspvak2e1*acc7(38)
      acc7(39)=Qspvak2e2*acc7(9)
      acc7(39)=acc7(25)+acc7(39)
      acc7(39)=Qspvae1k2*acc7(39)
      acc7(40)=Qspvae2l4*acc7(27)
      acc7(40)=acc7(5)+acc7(40)
      acc7(40)=Qspval4e1*acc7(40)
      acc7(41)=Qspval4e2*acc7(26)
      acc7(41)=acc7(20)+acc7(41)
      acc7(41)=Qspvae1l4*acc7(41)
      brack=acc7(3)+acc7(29)+acc7(30)+acc7(31)+acc7(32)+acc7(33)+acc7(34)+acc7(&
      &35)+acc7(36)+acc7(37)+acc7(38)+acc7(39)+acc7(40)+acc7(41)
   end  function brack_1
!---#] function brack_1:
!---#[ numerator interfaces:
   !------#[ subroutine numerator_ninja:
   subroutine numerator_ninja(ncut, Q_ext, mu2_ext, numerator) &
   & bind(c, name="p0_gg_hhh_d7_0h0l1_ninja")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd7_0h0
      implicit none
      integer(c_int), intent(in) :: ncut
      complex(ki_nin), dimension(0:3), intent(in) :: Q_ext
      complex(ki_nin), intent(in) :: mu2_ext
      complex(ki_nin), intent(out) :: numerator
      complex(ki) :: d7
      ! The Q that goes into the diagram
      complex(ki), dimension(4) :: Q
      complex(ki) :: mu2
      real(ki), dimension(0:3) :: qshift
      qshift = k3+k4+k5
      Q(1:4)  =cmplx(real(+Q_ext(0:3)  -qshift(:),  ki_nin), aimag(+Q_ext(0:3))&
      &, ki)
      d7 = 0.0_ki
      d7 = (cond(epspow.eq.0,brack_1,Q,mu2))
      numerator = cmplx(real(d7, ki), aimag(d7), ki_nin)
   end subroutine numerator_ninja
   !------#] subroutine numerator_ninja:
!---#] numerator interfaces:
end module p0_gg_hhh_d7_0h0l1
