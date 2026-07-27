module     p0_gg_hhh_abbrevd1_0h0
   use config, only: ki
   use p0_gg_hhh_kinematics, only: epstensor
   use p0_gg_hhh_globalsh0
   implicit none
   private
   complex(ki), dimension(16), public :: abb1
   complex(ki), public :: R2d1
   public :: init_abbrev
   complex(ki), parameter :: i_ = (0.0_ki, 1.0_ki)
contains
   subroutine     init_abbrev()
      use config, only: deltaOS, &
     &    logfile, debug_nlo_diagrams
      use p0_gg_hhh_kinematics
      use model
      use p0_gg_hhh_color, only: TR
      use p0_gg_hhh_globalsl1, only: epspow
      implicit none
      abb1(1)=sqrt(mdlMT**2-i_*mdlMT*mdlWT)
      abb1(2)=1.0_ki/(-mdlMH**2+es34+i_*mdlMH*mdlWH)
      abb1(3)=1.0_ki/(-mdlMH**2+es45+i_*mdlMH*mdlWH)
      abb1(4)=1.0_ki/(-mdlMH**2+es12+i_*mdlMH*mdlWH)
      abb1(5)=1.0_ki/(2.0_ki*mdlMH**2-es34-es45+es12+i_*mdlMH*mdlWH)
      abb1(6)=i_*mdlGC45
      abb1(7)=abb1(4)*mdlGC43
      abb1(8)=abb1(7)*mdlGC29
      abb1(6)=abb1(6)-abb1(8)
      abb1(8)=abb1(5)+abb1(2)+abb1(3)
      abb1(6)=mdlGC29*abb1(6)*abb1(8)
      abb1(7)=mdlGC25*abb1(7)*i_
      abb1(6)=abb1(6)+abb1(7)+mdlGC44
      abb1(7)=-abb1(6)*spbe2e1*spae1e2
      abb1(8)=abb1(1)*c1*mdlGC7**2
      abb1(9)=abb1(7)*abb1(8)
      abb1(10)=spbe2k1*spae1k1
      abb1(11)=spae2k2*spbk2e1
      abb1(12)=abb1(10)*abb1(11)
      abb1(13)=spak1e2*spbk1e1
      abb1(14)=spbk2e2*spae1k2
      abb1(15)=abb1(13)*abb1(14)
      abb1(12)=abb1(12)+abb1(15)
      abb1(12)=abb1(12)*abb1(6)
      abb1(7)=2.0_ki*abb1(7)
      abb1(7)=abb1(1)**2*abb1(7)
      abb1(7)=abb1(7)+abb1(12)
      abb1(7)=abb1(7)*abb1(8)
      abb1(12)=2.0_ki*abb1(9)
      abb1(10)=-abb1(14)+3.0_ki*abb1(10)
      abb1(10)=abb1(8)*abb1(10)*abb1(6)
      abb1(11)=-abb1(11)+3.0_ki*abb1(13)
      abb1(11)=abb1(8)*abb1(11)*abb1(6)
      abb1(13)=-4.0_ki*abb1(6)*abb1(8)
      abb1(14)=spbe2e1*abb1(6)
      abb1(15)=abb1(8)*spae2k2*abb1(14)
      abb1(6)=spae1e2*abb1(6)
      abb1(16)=abb1(8)*spbk2e2*abb1(6)
      abb1(14)=-abb1(8)*spak1e2*abb1(14)
      abb1(6)=-abb1(8)*spbe2k1*abb1(6)
      R2d1=abb1(9)
      rat2 = rat2 + R2d1
      if (debug_nlo_diagrams) then
          write (logfile,*) "<result name='r2' index='1' value='", &
          & R2d1, "'/>"
      end if
   end subroutine
end module p0_gg_hhh_abbrevd1_0h0
