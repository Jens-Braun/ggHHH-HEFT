module     p0_gg_hhh_d25_0h0l1
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d25_0h0l1 &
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
      use p0_gg_hhh_abbrevd25_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki) :: brack
      complex(ki) :: acc25(46)
      complex(ki) :: Qspvak1e1
      complex(ki) :: Qspvae1k1
      complex(ki) :: Qspvak1e2
      complex(ki) :: Qspvae2k1
      complex(ki) :: Qspvak2e1
      complex(ki) :: Qspvae1k2
      complex(ki) :: Qspval4e1
      complex(ki) :: Qspvae1l4
      complex(ki) :: QspQ
      complex(ki) :: Qspvae1e2
      complex(ki) :: Qspvae2e1
      Qspvak1e1 = dotproduct(Q,spvak1e1)
      Qspvae1k1 = dotproduct(Q,spvae1k1)
      Qspvak1e2 = dotproduct(Q,spvak1e2)
      Qspvae2k1 = dotproduct(Q,spvae2k1)
      Qspvak2e1 = dotproduct(Q,spvak2e1)
      Qspvae1k2 = dotproduct(Q,spvae1k2)
      Qspval4e1 = dotproduct(Q,spval4e1)
      Qspvae1l4 = dotproduct(Q,spvae1l4)
      QspQ = dotproduct(Q,Q)
      Qspvae1e2 = dotproduct(Q,spvae1e2)
      Qspvae2e1 = dotproduct(Q,spvae2e1)
      acc25(1)=abb25(5)
      acc25(2)=abb25(6)
      acc25(3)=abb25(8)
      acc25(4)=abb25(9)
      acc25(5)=abb25(10)
      acc25(6)=abb25(12)
      acc25(7)=abb25(13)
      acc25(8)=abb25(14)
      acc25(9)=abb25(15)
      acc25(10)=abb25(16)
      acc25(11)=abb25(17)
      acc25(12)=abb25(18)
      acc25(13)=abb25(19)
      acc25(14)=abb25(20)
      acc25(15)=abb25(21)
      acc25(16)=abb25(22)
      acc25(17)=abb25(23)
      acc25(18)=abb25(24)
      acc25(19)=abb25(25)
      acc25(20)=abb25(26)
      acc25(21)=abb25(27)
      acc25(22)=abb25(28)
      acc25(23)=abb25(29)
      acc25(24)=abb25(30)
      acc25(25)=abb25(31)
      acc25(26)=abb25(32)
      acc25(27)=abb25(33)
      acc25(28)=abb25(34)
      acc25(29)=abb25(35)
      acc25(30)=abb25(36)
      acc25(31)=abb25(37)
      acc25(32)=abb25(38)
      acc25(33)=abb25(40)
      acc25(34)=abb25(41)
      acc25(35)=abb25(44)
      acc25(36)=Qspvak1e1*acc25(25)
      acc25(37)=Qspvae1k1*acc25(20)
      acc25(38)=Qspvak1e2*acc25(15)
      acc25(39)=Qspvae2k1*acc25(2)
      acc25(40)=Qspvak2e1*acc25(35)
      acc25(41)=Qspvae1k2*acc25(34)
      acc25(42)=Qspval4e1*acc25(27)
      acc25(43)=Qspvae1l4*acc25(23)
      acc25(44)=QspQ*acc25(30)
      acc25(36)=acc25(44)+acc25(43)+acc25(42)+acc25(41)+acc25(40)+acc25(39)+acc&
      &25(38)+acc25(37)+acc25(4)+acc25(36)
      acc25(36)=QspQ*acc25(36)
      acc25(37)=Qspvak1e1*acc25(29)
      acc25(38)=Qspvak1e2*acc25(3)
      acc25(39)=Qspvak2e1*acc25(7)
      acc25(40)=Qspval4e1*acc25(32)
      acc25(37)=acc25(40)+acc25(39)+acc25(38)+acc25(16)+acc25(37)
      acc25(37)=Qspvae1l4*acc25(37)
      acc25(38)=Qspvae1k1*acc25(24)
      acc25(39)=Qspvae2k1*acc25(13)
      acc25(40)=Qspvae1k2*acc25(17)
      acc25(38)=acc25(40)+acc25(39)+acc25(21)+acc25(38)
      acc25(38)=Qspval4e1*acc25(38)
      acc25(39)=Qspvae1k1*acc25(28)
      acc25(40)=Qspvae2k1*acc25(22)
      acc25(39)=acc25(40)+acc25(9)+acc25(39)
      acc25(39)=Qspvak2e1*acc25(39)
      acc25(40)=Qspvak1e1*acc25(31)
      acc25(41)=Qspvak1e2*acc25(33)
      acc25(40)=acc25(41)+acc25(19)+acc25(40)
      acc25(40)=Qspvae1k2*acc25(40)
      acc25(41)=Qspvae1e2*acc25(11)
      acc25(42)=Qspvae1e2*acc25(10)
      acc25(42)=acc25(6)+acc25(42)
      acc25(42)=Qspvae2e1*acc25(42)
      acc25(43)=Qspvak1e1*acc25(18)
      acc25(44)=Qspvae1k1*acc25(8)
      acc25(45)=Qspvae1k1*acc25(14)
      acc25(45)=acc25(26)+acc25(45)
      acc25(45)=Qspvak1e2*acc25(45)
      acc25(46)=Qspvak1e1*acc25(1)
      acc25(46)=acc25(12)+acc25(46)
      acc25(46)=Qspvae2k1*acc25(46)
      brack=acc25(5)+acc25(36)+acc25(37)+acc25(38)+acc25(39)+acc25(40)+acc25(41&
      &)+acc25(42)+acc25(43)+acc25(44)+acc25(45)+acc25(46)
   end  function brack_1
!---#] function brack_1:
!---#[ numerator interfaces:
   !------#[ subroutine numerator_ninja:
   subroutine numerator_ninja(ncut, Q_ext, mu2_ext, numerator) &
   & bind(c, name="p0_gg_hhh_d25_0h0l1_ninja")
      use iso_c_binding, only: c_int
      use ninjago_module, only: ki_nin
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd25_0h0
      implicit none
      integer(c_int), intent(in) :: ncut
      complex(ki_nin), dimension(0:3), intent(in) :: Q_ext
      complex(ki_nin), intent(in) :: mu2_ext
      complex(ki_nin), intent(out) :: numerator
      complex(ki) :: d25
      ! The Q that goes into the diagram
      complex(ki), dimension(4) :: Q
      complex(ki) :: mu2
      real(ki), dimension(0:3) :: qshift
      qshift = -k2+k3+k5
      Q(1:4)  =cmplx(real(-Q_ext(0:3)  -qshift(:),  ki_nin), aimag(-Q_ext(0:3))&
      &, ki)
      d25 = 0.0_ki
      d25 = (cond(epspow.eq.0,brack_1,Q,mu2))
      numerator = cmplx(real(d25, ki), aimag(d25), ki_nin)
   end subroutine numerator_ninja
   !------#] subroutine numerator_ninja:
!---#] numerator interfaces:
end module p0_gg_hhh_d25_0h0l1
