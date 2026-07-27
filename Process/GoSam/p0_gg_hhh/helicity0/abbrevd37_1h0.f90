module     p0_gg_hhh_abbrevd37_1h0
   use config, only: ki
   use p0_gg_hhh_kinematics, only: epstensor
   use p0_gg_hhh_globalsh0
   implicit none
   private
   complex(ki), dimension(0), public :: abb37
   complex(ki), public :: R2d37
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
      R2d37=0.0_ki
      rat2 = rat2 + R2d37
      if (debug_nlo_diagrams) then
          write (logfile,*) "<result name='r2' index='37' value='", &
          & R2d37, "'/>"
      end if
   end subroutine
end module p0_gg_hhh_abbrevd37_1h0
