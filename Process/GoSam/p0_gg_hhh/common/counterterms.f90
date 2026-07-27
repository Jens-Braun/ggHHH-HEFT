module     p0_gg_hhh_counterterms
   use config, only: ki
   implicit none
   save

   private

public :: counterterm_alphas, counterterm_gluonwf, counterterm_mqwf, &
   & counterterm_yukawa_OS, counterterm_yukawa_MSbar, counterterm_mass_OS,&
   & counterterm_fr5

contains

!---#[ function counterterm_alphas:
   function counterterm_alphas(scale2) result(ct)
      use model
      use p0_gg_hhh_kinematics, only: lo_qcd_couplings
      use p0_gg_hhh_color, only: TR, CA
      use config, only: renorm_logs
      implicit none
      complex(ki), parameter :: i_ = (0.0_ki, 1.0_ki)
      real(ki), dimension(-1:0) :: ct
      real(ki) :: scale2

      ! Number of heavy quark flavours in loops.
      real(ki), parameter :: NFh = 0.0_ki

      ct = 0.0_ki

      ct(-1) = - lo_qcd_couplings * (11.0_ki * CA - 4.0_ki * TR * (NF + NFh)) / 6.0_ki
      ct(0) = ct(0) + lo_qcd_couplings * (CA / 6.0_ki)

   end function counterterm_alphas
!---#] function counterterm_alphas:
!---#[ function counterterm_gluonwf:
   function counterterm_gluonwf(scale2) result(ct)
      use model
      use p0_gg_hhh_kinematics, only: num_gluons
      use p0_gg_hhh_color, only: TR
      use config, only: renorm_logs
      implicit none
      complex(ki), parameter :: i_ = (0.0_ki, 1.0_ki)
      real(ki), dimension(-1:0) :: ct
      real(ki) :: scale2

      ! Number of heavy quark flavours in loops.
      real(ki), parameter :: NFh = 0.0_ki

      ct = 0.0_ki

      ct(-1) = - num_gluons * 2.0_ki * TR / 3.0_ki * NFh

   end function counterterm_gluonwf
!---#] function counterterm_gluonwf:
!---#[ function counterterm_mqwf:
   function counterterm_mqwf(scale2) result(ct)
      use model
      use p0_gg_hhh_color, only: CF
      use config, only: renorm_logs
      implicit none
      real(ki), dimension(-1:0) :: ct
      real(ki) :: scale2

      ct = 0.0_ki


   end function counterterm_mqwf
!---#] function counterterm_mqwf:
!---#[ function counterterm_yukawa_OS:
   function counterterm_yukawa_OS(renorm,eps,scale2,m) result(ct)
      use p0_gg_hhh_color, only: CF
      use config, only: &
         & renorm_logs, renorm_yukawa
      implicit none
      real(ki) :: ct, scale2, m
      integer :: eps
      logical :: renorm

      ct = 0.0_ki

      if (.not.(renorm.and.renorm_yukawa)) then
         return
      end if

      select case (eps)
         case(-1)
            ct = -1.5_ki*CF
         case(0)
            ct = -2.5_ki*CF
            if (renorm_logs) then
               ct = ct - 1.5_ki*CF*reglog(scale2/m/m)
            end if
         case default
            print *, "ERROR: In function counterterm_yukawa_OS: unkown epsilon power."
            stop
      end select

   end function counterterm_yukawa_OS
!---#] function counterterm_yukawa_OS:
!---#[ function counterterm_yukawa_MSbar:
   function counterterm_yukawa_MSbar(renorm,eps) result(ct)
      use p0_gg_hhh_color, only: CF
      use config, only: &
         & renorm_logs, renorm_yukawa
      implicit none
      real(ki) :: ct
      integer :: eps
      logical :: renorm

      ct = 0.0_ki

      if (.not.(renorm.and.renorm_yukawa)) then
         return
      end if

      select case (eps)
         case(-1)
            ct = -1.5_ki*CF
         case(0)
            ct = -0.5_ki*CF
         case default
            print *, "ERROR: In function counterterm_yukawa_MSbar: unkown epsilon power."
            stop
      end select

   end function counterterm_yukawa_MSbar
!---#] function counterterm_yukawa_MSbar:
!---#[ function counterterm_mass_OS:
   function counterterm_mass_OS(renorm,eps,scale2,m) result(ct)
      use p0_gg_hhh_color, only: CF
      use config, only: &
         & renorm_logs, renorm_qmass
      implicit none
      real(ki) :: ct, scale2, m
      integer :: eps
      logical :: renorm

      ct = 0.0_ki

      if (.not.(renorm.and.renorm_qmass)) then
         return
      end if

      select case (eps)
         case(-1)
            ct = -1.5_ki*CF
         case(0)
            ct = -2.5_ki*CF
            if (renorm_logs) then
               ct = ct - 1.5_ki*CF*reglog(scale2/m/m)
            end if
         case default
            print *, "ERROR: In function counterterm_mass_OS: unkown epsilon power."
            stop
      end select

      ct = m*ct

   end function counterterm_mass_OS
!---#] function counterterm_mass_OS:
!---#[ function counterterm_fr5:
   function counterterm_fr5(renorm,eps) result(ct)
      use p0_gg_hhh_color, only: CF
      use config, only: &
         & renorm_gamma5
      implicit none
      real(ki) :: ct
      integer :: eps
      logical :: renorm

      ct = 0.0_ki

      if (.not.(renorm.and.renorm_gamma5)) then
         return
      end if

      select case (eps)
      case(-1)
         ct = 0.0_ki
      case(0)
         ct = 0.0_ki*CF
      case default
         print *, "ERROR: In function counterterm_fr5: unkown epsilon power."
         stop
   end select

   end function counterterm_fr5
!---#] function counterterm_fr5:
!---#[ function reglog:
   function reglog(r)
      implicit none
      real(ki) :: reglog, r

      if (r.le.0.0_ki) then
         reglog = 0.0_ki
      else
         reglog = log(r)
      end if

   end function reglog
!---#] function reglog:

end module p0_gg_hhh_counterterms
