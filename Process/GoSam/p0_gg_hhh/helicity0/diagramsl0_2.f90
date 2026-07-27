module     p0_gg_hhh_diagramsh0l0_2
   ! file: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/p0_gg_hhh/helicity0diagramsl &
   ! &0_2.f90
   ! generator: buildfortranborn_2.py
   use p0_gg_hhh_color, only: numcs
   use config, only: ki
   implicit none
   private :: bornamplitude
   complex(ki), parameter :: i_ = (0.0_ki, 1.0_ki)
   complex(ki), dimension(numcs), parameter :: zero_col = 0.0_ki
   public :: amplitude, amplitude_Dym
contains
!---#[ function amplitude:
   function amplitude()
      implicit none
      complex(ki), dimension(numcs) :: amplitude
      amplitude = bornamplitude(.false., -1.0_ki, 0)
   end function     amplitude
!---#] function amplitude:
!---#[ function amplitude_Dym:
   function amplitude_Dym(scale2, eps)
      implicit none
      complex(ki), dimension(numcs) :: amplitude_Dym
      real(ki) :: scale2
      integer :: eps
      amplitude_Dym = bornamplitude(.true., scale2, eps)
   end function     amplitude_Dym
!---#] function amplitude_Dym:
!---#[ function bornamplitude:
   function bornamplitude(renorm, scale2, eps) result(amplitude)
      use model
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_color
      use p0_gg_hhh_counterterms
      use config, only: renormalisation, renorm_logs, &
        & renorm_qmass, renorm_yukawa, renorm_gamma5
      use p0_gg_hhh_util, only: inspect_lo_diagram
      implicit none
      complex(ki), dimension(numcs) :: amplitude
      complex(ki), dimension(8) :: abb
      integer :: i, eps
      real(ki) :: CYUKAWA, CMASS, CFR5, XCT, scale2
      logical :: renorm
      amplitude(:) = 0.0_ki
      if (renorm) then
         XCT = 1.0_ki
         select case (renormalisation)
            case (0)
               ! No renormalistion. This case is only here for completeness and &
               ! & never actually used.
               return
            case (1)
               if (renorm_yukawa) then
                  CYUKAWA = 1.0_ki
               else
                  CYUKAWA = 0.0_ki
               end if
               if (renorm_qmass) then
                  CMASS = 1.0_ki
               else
                  CMASS = 0.0_ki
               end if
               if (renorm_gamma5) then
                  CFR5 = 1.0_ki
               else
                  CFR5 = 0.0_ki
               end if
            case (2)
               CYUKAWA = 0.0_ki
               CMASS = 0.0_ki
               CFR5 = 1.0_ki
            case (3)
               CYUKAWA = 0.0_ki
               CMASS = 1.0_ki
               CFR5 = 0.0_ki
            case (4)
               ! Quark mass renormalisation the old way. This case is only here &
               ! & for completeness and never actually used.
               return
            case default
               print *, "ERROR: In function bornamplitude: unkown case for reno&
               &rmalisation."
               stop
         end select
      else
         XCT = 0.0_ki
         CYUKAWA = 0.0_ki
         CMASS = 0.0_ki
         CFR5 = 0.0_ki
      end if
      abb(1)=1.0_ki/TR
      abb(2)=1.0_ki/(-mdlMH**2+es34+i_*mdlMH*mdlWH)
      abb(3)=1.0_ki/(-mdlMH**2+es45+i_*mdlMH*mdlWH)
      abb(4)=1.0_ki/(-mdlMH**2+es12+i_*mdlMH*mdlWH)
      abb(5)=1.0_ki/(2.0_ki*mdlMH**2-es34-es45+es12+i_*mdlMH*mdlWH)
      abb(6)=-i_*mdlGC26
      abb(7)=abb(4)*mdlGC30
      abb(8)=mdlGC29*abb(7)
      abb(6)=abb(6)+abb(8)
      abb(8)=abb(5)+abb(2)+abb(3)
      abb(6)=mdlGC29*abb(8)*abb(6)
      abb(7)=-i_*mdlGC25*abb(7)
      abb(6)=abb(6)-mdlGC22+abb(7)
      abb(6)=1.0_ki/4.0_ki*abb(1)*spbe2e1*spae1e2*es12*abb(6)
      amplitude=c1*abb(6)
   end function     bornamplitude
!---#] function bornamplitude:
end module p0_gg_hhh_diagramsh0l0_2
