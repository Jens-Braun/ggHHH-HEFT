module     p0_gg_hhh_d1_0h0l1d
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0d1_0h0l1d &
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
   real(ki), dimension(4), private :: qshift
   public :: derivative
contains
!---#[ function brack_1:
   function brack_1(Q, mu2) result(brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd1_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki), dimension(23) :: acd1
      complex(ki) :: brack
      acd1(1)=dotproduct(qshift,qshift)
      acd1(2)=abb1(12)
      acd1(3)=dotproduct(qshift,spvak1e1)
      acd1(4)=abb1(6)
      acd1(5)=dotproduct(qshift,spvae1k1)
      acd1(6)=abb1(14)
      acd1(7)=dotproduct(qshift,spvak2e1)
      acd1(8)=abb1(16)
      acd1(9)=dotproduct(qshift,spvae1k2)
      acd1(10)=abb1(15)
      acd1(11)=dotproduct(qshift,spvae1e2)
      acd1(12)=dotproduct(qshift,spvae2e1)
      acd1(13)=abb1(13)
      acd1(14)=abb1(11)
      acd1(15)=abb1(10)
      acd1(16)=abb1(7)
      acd1(17)=acd1(13)*acd1(11)
      acd1(17)=-acd1(15)+acd1(17)
      acd1(17)=acd1(12)*acd1(17)
      acd1(18)=acd1(2)*acd1(1)
      acd1(19)=-acd1(4)*acd1(3)
      acd1(20)=-acd1(6)*acd1(5)
      acd1(21)=-acd1(8)*acd1(7)
      acd1(22)=-acd1(10)*acd1(9)
      acd1(23)=-acd1(14)*acd1(11)
      brack=acd1(16)+acd1(17)+acd1(18)+acd1(19)+acd1(20)+acd1(21)+acd1(22)+acd1&
      &(23)
   end function brack_1
!---#] function brack_1:
!---#[ function brack_2:
   function brack_2(Q, mu2) result(brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd1_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki), dimension(24) :: acd1
      complex(ki) :: brack
      acd1(1)=qshift(iv1)
      acd1(2)=abb1(12)
      acd1(3)=spvak1e1(iv1)
      acd1(4)=abb1(6)
      acd1(5)=spvae1k1(iv1)
      acd1(6)=abb1(14)
      acd1(7)=spvak2e1(iv1)
      acd1(8)=abb1(16)
      acd1(9)=spvae1k2(iv1)
      acd1(10)=abb1(15)
      acd1(11)=spvae1e2(iv1)
      acd1(12)=dotproduct(qshift,spvae2e1)
      acd1(13)=abb1(13)
      acd1(14)=abb1(11)
      acd1(15)=spvae2e1(iv1)
      acd1(16)=dotproduct(qshift,spvae1e2)
      acd1(17)=abb1(10)
      acd1(18)=-acd1(12)*acd1(13)
      acd1(18)=acd1(14)+acd1(18)
      acd1(18)=acd1(11)*acd1(18)
      acd1(19)=-acd1(16)*acd1(13)
      acd1(19)=acd1(17)+acd1(19)
      acd1(19)=acd1(15)*acd1(19)
      acd1(20)=acd1(2)*acd1(1)
      acd1(21)=acd1(4)*acd1(3)
      acd1(22)=acd1(6)*acd1(5)
      acd1(23)=acd1(8)*acd1(7)
      acd1(24)=acd1(10)*acd1(9)
      brack=acd1(18)+acd1(19)-2.0_ki*acd1(20)+acd1(21)+acd1(22)+acd1(23)+acd1(2&
      &4)
   end function brack_2
!---#] function brack_2:
!---#[ function brack_3:
   function brack_3(Q, mu2) result(brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd1_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki), dimension(9) :: acd1
      complex(ki) :: brack
      acd1(1)=d(iv1,iv2)
      acd1(2)=abb1(12)
      acd1(3)=spvae1e2(iv1)
      acd1(4)=spvae2e1(iv2)
      acd1(5)=abb1(13)
      acd1(6)=spvae1e2(iv2)
      acd1(7)=spvae2e1(iv1)
      acd1(8)=acd1(4)*acd1(3)
      acd1(9)=acd1(7)*acd1(6)
      acd1(8)=acd1(9)+acd1(8)
      acd1(8)=acd1(5)*acd1(8)
      acd1(9)=acd1(2)*acd1(1)
      brack=acd1(8)+2.0_ki*acd1(9)
   end function brack_3
!---#] function brack_3:
!---#[ function brack_4:
   function brack_4(Q, mu2) result(brack)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_abbrevd1_0h0
      implicit none
      complex(ki), dimension(4), intent(in) :: Q
      complex(ki), intent(in) :: mu2
      complex(ki), dimension(1) :: acd1
      complex(ki) :: brack
      brack=0.0_ki
   end function brack_4
!---#] function brack_4:
!---#[ function derivative:
   function derivative(mu2,i1,i2,i3) result(numerator)
      use p0_gg_hhh_globalsl1, only: epspow
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_abbrevd1_0h0
      implicit none
      complex(ki), intent(in) :: mu2
      integer, intent(in), optional :: i1
      integer, intent(in), optional :: i2
      integer, intent(in), optional :: i3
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
   end function derivative
!---#] function derivative:
end module     p0_gg_hhh_d1_0h0l1d
