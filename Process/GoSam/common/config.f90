module     config
   implicit none

   integer, parameter :: dbl = kind(1.0d0)
   ! QUADRUPLE PRECISION (ki=16):
   ! integer, parameter :: ki = selected_real_kind(33, 4931)
   ! INTERMEDIATE PRECISION (ki=10):
   ! integer, parameter :: ki = selected_real_kind(18, 4931)
   ! DOUBLE PRECISION (ki=8):
   integer, parameter :: ki = kind(1.0d0)

   ! Options to control the interoperation between different
   ! Reduction libraries:
   integer, parameter :: GOLEM95   = 1
   integer, parameter :: NINJA     = 2
   integer, parameter :: QUADNINJA = 4
   ! Reduction methods
   integer :: reduction_interoperation = NINJA
   ! Rescue reduction method. The rescue system is disabled
   ! if it is equal to reduction_interoperation
   integer :: reduction_interoperation_rescue = NINJA

   ! Debugging settings
   logical :: debug_lo_diagrams  = .false.
   logical :: debug_nlo_diagrams = .false.
   logical :: debug_numpolvec    = .false.

   ! If true, the calculation includes terms proportional to eps^2
   ! multiplying double poles.
   ! These terms are supposed to cancel in QCD.
   logical :: include_eps2_terms = .false.

   ! If true, the calculation includes terms proportional to eps
   ! multiplying double and single poles.
   ! These terms are necessary in 't Hooft-Veltman scheme
   logical :: include_eps_terms = .false.

   logical :: include_color_avg_factor = .True.
   logical :: include_helicity_avg_factor = .True.
   logical :: include_symmetry_factor = .True.

   
   integer :: ninja_test = 0
   integer :: ninja_istop = 0

   ! Flag to decide if results should be converted to tHV
   ! if they are not already in that scheme
   logical :: convert_to_thv = .true.

   integer :: logfile = 19

   ! Parameter determining the SMEFT counting
   integer :: EFTcount = 0

   !---#[ Renormalisation:
   ! Parameter to switch UV-Counterterms on or off
   integer :: renormalisation = 1

   ! if renormalisation.eq.1, include alpha_s renormalisation:
   logical :: renorm_alphas = .true.
   ! if renormalisation.eq.1, include massive quark wave function renorm.:
   logical :: renorm_mqwf = .true.
   ! include massive quark contribution for wave function renormalisation
   ! of the gluon
   logical :: renorm_gluonwf = .true.

   ! include mass counter terms for internal quark lines
   logical :: renorm_qmass = .true.

   ! include finite terms proportional to logs
   logical :: renorm_logs = .true.

   ! include finite renormalisation of gamma_5
   logical :: renorm_gamma5 = .true.

   ! include renormalization of yukawa couplings
   logical :: renorm_yukawa = .true.

   ! if renormalisation.eq.1, include renormalisation of EFT Wilson coefficients (only works with special UFO models):
   logical :: renorm_eftwilson = .false.

   ! if renormalisation.eq.1 and heavy-top limit, include finite Higgs-gluon-vertex renormalisation:
             logical :: renorm_ehc = .false.

   ! Switch mass counter terms for massive quarks on or off (old way, only left for debugging)
   ! deltaOS = 1.0_ki --> on
   ! deltaOS = 0.0_ki --> off
   ! Do not modify directly, use renormalisation=0,1,2,3,4 instead.
   real(ki) :: deltaOS = 1.0_ki
   !---#] Renormalisation:

   ! This generated code provides the derivatives of the numerator.
   ! Therefore we have the choice between using Golem95's tens_rec
   ! modules for determining the tensor coefficients from N(q) and
   ! using the derivatives to directly accessing the terms of the
   ! Taylor series.
   !
   ! This option affects the calculation only if reduction_interoperation
   ! is chosen such that the tensorial reconstruction method is used.
   logical :: tens_rec_by_derivatives = .true.

   ! Determines the way GoSam treats the overall factor of alpha_(s)/2/pi
   ! in the result of an NLO amplitude.
   !
   ! 0: A factor of alpha_(s)/2/pi is not included in the NLO result
   ! 1: A factor of 1/8/pi^2 is not included in the NLO result
   ! 2: The NLO includes all prefactors
   !
   ! For loop-induced processes:
   ! 0: A factor of (alpha_(s)/2/pi)**2 is not included in the virtual result
   ! 1: A factor of (1/8/pi^2)**2 is not included in the virtual result
   ! 2: The result includes all prefactors (= (alpha_(s)/2/pi)**2)
   !
   ! Note, however, that the factor of 1/Gamma(1-eps) is not included
   ! in any of the cases.
   integer :: nlo_prefactors = 2

   ! Determines the maximum allowed difference among the abs of the
   ! single pole evaluations obtained with the amplitude vs the one
   ! obtained through the IR subroutine relative to the leading order.
   ! Alternatively, the rescue system can be modified to compute all
   ! phase space points twice to asses their stability.

   logical :: PSP_check = .true.
   logical :: PSP_verbosity = .false.
   logical :: PSP_rescue = .false.

   ! Number of good digits in virtual amplitude:
   ! not used (tree-level not available):
   integer :: PSP_chk_th1 = 8 ! pole-check (th1 < r => accept)
   integer :: PSP_chk_th2 = 3 ! pole-check (th2 < r < th1 => rotation, r < th2 => rescue)
   integer :: PSP_chk_th3 = 5 ! double/double rotation (th3 < r => accept, r < th3 => rescue)
   integer :: PSP_chk_th4 = 10 ! double/quad rotation (th4 < r => accept, r < th4 => discard)
   integer :: PSP_chk_th5 = 7 ! quad/quad_rot rotation (th5 < r => accept, r < th5 => discard)
   real(ki) :: PSP_chk_kfactor = 1000.0_ki
   real(ki) :: PSP_chk_rotdiff = 1000000.0_ki
   
   ! used instead:
   integer :: PSP_chk_li1 = 8 ! pole-check (li1 < r => accept)
   integer :: PSP_chk_li2 = 3 ! pole-check (li2 < r < li1 => rotation, r < li2 => rescue)
   integer :: PSP_chk_li3 = 5 ! double/double rotation (li3 < r => accept, r < li3 => rescue)
   integer :: PSP_chk_li4 = 10 ! double/quad rotation (li4 < r => accept, r < li4 => discard)
   integer :: PSP_chk_li5 = 7 ! quad/quad_rot rotation (li5 < r => accept, r < li5 => discard)
   real(ki) :: PSP_chk_kfactor_li = 1000000.0_ki
   real(ki) :: PSP_chk_rotdiff_li = 1000000.0_ki

end module config

