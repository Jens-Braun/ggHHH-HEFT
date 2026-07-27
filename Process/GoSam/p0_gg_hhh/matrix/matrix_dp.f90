module     p0_gg_hhh_matrix_dp
   use p0_gg_hhh_util, only: square
   use config, only: ki, &
     & include_helicity_avg_factor, include_color_avg_factor, &
     & debug_lo_diagrams, debug_nlo_diagrams, &
     & include_symmetry_factor, &
     & convert_to_thv, &
     & EFTcount
   use p0_gg_hhh_kinematics, only: &
       in_helicities, symmetry_factor, num_legs, &
       corrections_are_qcd, num_light_quarks, num_gluons
   use model, only: sqrt2
   use p0_gg_hhh_color, only: CA, CF, numcs, incolors
   use p0_gg_hhh_diagramsh0l0_2, only: amplitude0l0_2 => amplitude
   use p0_gg_hhh_amplitudeh0_0, only: samplitudeh0l1_0 => samplitude
   use p0_gg_hhh_amplitudeh0_1, only: samplitudeh0l1_1 => samplitude
   use p0_gg_hhh_amplitudeh0_2, only: samplitudeh0l1_2 => samplitude
   use p0_gg_hhh_dipoles, only: insertion_operator, insertion_operator_qed

   implicit none
   save

   private

   public :: samplitudel01
   public :: samplitudel0, samplitudel0_h
   public :: samplitudel1, samplitudel1_h
   public :: ir_subtraction, ir_subtraction_h
   public :: color_correlated_lo2, OLP_color_correlated
   public :: spin_correlated_lo2, spin_correlated_lo2_whizard, OLP_spin_correlated_lo2




contains

   !---#[ subroutine samplitudel01 :
   subroutine samplitudel01(vecs, scale2, amp, rat2, ok, h)
      use config, only: &
         & debug_lo_diagrams, debug_nlo_diagrams, logfile, deltaOS, &
         & renormalisation, renorm_logs, renorm_qmass, nlo_prefactors
      use p0_gg_hhh_kinematics, only: &
         & inspect_kinematics, init_event
      use model
      use p0_gg_hhh_dipoles, only: pi
      implicit none
      real(ki), dimension(5, 4), intent(in) :: vecs
      real(ki), intent(in) :: scale2
      real(ki), dimension(4), intent(out) :: amp
      real(ki), intent(out) :: rat2
      logical, intent(out), optional :: ok
      integer, intent(in), optional :: h
      real(ki) :: nlo_coupling
      logical :: my_ok

      if(corrections_are_qcd) then
         nlo_coupling = mdlG*mdlG
      else
         nlo_coupling = mdlee*mdlee
      end if

      if(debug_lo_diagrams .or. debug_nlo_diagrams) then
         call init_event(vecs)
         write(logfile,'(A7)') "<event>"
         call inspect_kinematics(logfile)
      end if


      amp(1)   = 0.0_ki

      if (present(h)) then
         amp((/4,3,2/)) = samplitudel1_h(vecs, scale2, my_ok, rat2, h)/nlo_coupling/nlo_coupling
      else
         amp((/4,3,2/)) = samplitudel1(vecs, scale2, my_ok, rat2)/nlo_coupling/nlo_coupling
      end if
      if (convert_to_thv) then
         ! Scheme conversion for infrared structure
         ! Reference:
         ! S. Catani, M. H. Seymour, Z. Trocsanyi,
         ! ``Regularisation scheme independence and unitarity
         !   in QCD cross-sections,''
         ! Phys.Rev. D 55 (1997) 6819
         ! arXiv:hep-ph/9610553
         amp(2) = amp(2) - amp(1) * (&
           &          num_light_quarks * 0.5_ki * CF &
           &        + num_gluons * 1.0_ki/6.0_ki * CA)
      end if

      if (present(ok)) ok = my_ok

      if(debug_lo_diagrams .or. debug_nlo_diagrams) then
         write(logfile,'(A25,E24.16,A3)') &
            & "<result kind='lo' value='", amp(1), "'/>"
         write(logfile,'(A33,E24.16,A3)') &
            & "<result kind='nlo-finite' value='", amp(2), "'/>"
         write(logfile,'(A33,E24.16,A3)') &
            & "<result kind='nlo-single' value='", amp(3), "'/>"
         write(logfile,'(A33,E24.16,A3)') &
            & "<result kind='nlo-double' value='", amp(4), "'/>"
         if(my_ok) then
            write(logfile,'(A30)') "<flag name='ok' status='yes'/>"
         else
            write(logfile,'(A29)') "<flag name='ok' status='no'/>"
         end if
         write(logfile,'(A8)') "</event>"
      end if
      select case(nlo_prefactors)
      case(0)
         ! The result is already in its desired form
      case(1)
         ! loop-induced
         amp(2:4) = amp(2:4) * nlo_coupling * nlo_coupling
      case(2)
         ! loop-induced
         amp(2:4) = amp(2:4) * (nlo_coupling / 8.0_ki / pi / pi)**2
      end select
   end subroutine samplitudel01
   !---#] subroutine samplitudel01 :

   
   !---#[ function samplitudel0 :
   function     samplitudel0(vecs) result(amp)
      use config, only: logfile
      use p0_gg_hhh_kinematics, only: init_event
      implicit none
      real(ki), dimension(5, 4), intent(in) :: vecs
      real(ki) :: amp, heli_amp
      complex(ki), dimension(numcs) :: color_vector_0, color_vector_1, color_vector_2
      real(ki), dimension(5, 4) :: pvecs

      amp = 0.0_ki
   end function samplitudel0
   !---#] function samplitudel0 :
   
   !---#[ function samplitudel0_h :
   function     samplitudel0_h(vecs, h) result(amp)
      use config, only: logfile
      use p0_gg_hhh_kinematics, only: init_event
      implicit none
      real(ki), dimension(5, 4), intent(in) :: vecs
      integer, optional, intent(in) :: h
      real(ki) :: amp, heli_amp
      complex(ki), dimension(numcs) :: color_vector_0, color_vector_1, color_vector_2
      real(ki), dimension(5, 4) :: pvecs

      amp = 0.0_ki
   end function samplitudel0_h
   !---#] function samplitudel0_h :
   

   

   
   !---#[ function samplitudel1 :
   function     samplitudel1(vecs,scale2,ok,rat2) result(amp)
      use config, only: &
         & debug_nlo_diagrams, logfile, renorm_gamma5
      use p0_gg_hhh_kinematics, only: init_event
      use p0_gg_hhh_dipoles, only: pi
      implicit none
      real(ki), dimension(5, 4), intent(in) :: vecs
      logical, intent(out) :: ok
      real(ki), intent(in) :: scale2
      real(ki), intent(out) :: rat2
      real(ki), dimension(5, 4) :: pvecs
      real(ki), dimension(-2:0) :: amp, heli_amp
      complex(ki), dimension(numcs) :: amp0_2
      complex(ki), dimension(numcs,-2:0) :: colorvec_0, colorvec_1, colorvec_2
      integer :: c
      logical :: my_ok
      real(ki) :: rational2

      amp(:) = 0.0_ki
      rat2 = 0.0_ki
      ok = .true.
         !---#[ reinitialize kinematics:
         pvecs(1,:) = vecs(1,:)
         pvecs(2,:) = vecs(2,:)
         pvecs(3,:) = vecs(3,:)
         pvecs(4,:) = vecs(4,:)
         pvecs(5,:) = vecs(5,:)
         call init_event(pvecs, -1, -1)
         !---#] reinitialize kinematics:
         if(debug_nlo_diagrams) then
            write(logfile,*) "<helicity index='0'>"
         end if
         select case (EFTcount)
         case(0)
            ! sigma(SM X SM)
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1), colorvec_0(:, 0))
            heli_amp(-2) = square(colorvec_0(:,-2), colorvec_0(:, 0)) + square(colorvec_0(:, -1))
         case(1,2,3,4)
            ! Truncation options without loop-counting => cannot be defined unambiguously for loop-induced processes
            write(unit=*,fmt="(A74)") "EFTcount options 1, 2, 3 and 4 are not defined for loop-induced processes."
            write(unit=*,fmt="(A10,1x,I1,A44)") "You picked", EFTcount, ". Please choose 0, 11, 12, 13 or 14 instead."
            stop
         case(11)
            ! sigma(SM X SM) + sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0)) + square(colorvec_0(:, 0), colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1), colorvec_0(:, 0) + colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-1))
            heli_amp(-2) = square(colorvec_0(:,-2), colorvec_0(:, 0) + colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-2)) &
            &            + square(colorvec_0(:, -1)) + square(colorvec_0(:, -1), colorvec_1(:, -1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_0(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_0(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_0(:,-2),amp0_2)
         case(12)
            ! sigma(SM + dim6 X SM + dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0) + colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1) + colorvec_1(:,-1), &
            &                     colorvec_0(:, 0) + colorvec_1(:, 0))
            heli_amp(-2) = square(colorvec_0(:,-2) + colorvec_1(:,-2), &
            &                     colorvec_0(:, 0) + colorvec_1(:, 0)) &
            &            + square(colorvec_0(:,-1) + colorvec_1(:,-1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_0(:, 0),amp0_2) + square(colorvec_1(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_0(:,-1),amp0_2) + square(colorvec_1(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_0(:,-2),amp0_2) + square(colorvec_1(:,-2),amp0_2)
            heli_amp( 0) = heli_amp( 0) + square(amp0_2)
         case(13)
            ! sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0), colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1), colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-1))
            heli_amp(-2) = square(colorvec_0(:,-2), colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-2)) &
            &            + square(colorvec_0(:,-1), colorvec_1(:,-1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_0(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_0(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_0(:,-2),amp0_2)
         case(14)
            ! sigma(dim6 X dim6) with loopcounting
            do c=1,numcs
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_1(:,-1), &
            &                     colorvec_1(:, 0))
            heli_amp(-2) = square(colorvec_1(:,-2), &
            &                     colorvec_1(:, 0)) &
            &            + square(colorvec_1(:,-1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_1(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_1(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_1(:,-2),amp0_2)
            heli_amp( 0) = heli_amp( 0) + square(amp0_2)
         end select
      ok = ok .and. my_ok
      amp = amp + heli_amp
      rat2 = rat2 + rational2
      if(debug_nlo_diagrams) then
         write(logfile,'(A33,E24.16,A3)') &
             & "<result kind='nlo-finite' value='", heli_amp(0), "'/>"
         write(logfile,'(A33,E24.16,A3)') &
             & "<result kind='nlo-single' value='", heli_amp(-1), "'/>"
         write(logfile,'(A33,E24.16,A3)') &
             & "<result kind='nlo-double' value='", heli_amp(-2), "'/>"
         if(my_ok) then
            write(logfile,'(A30)') "<flag name='ok' status='yes'/>"
         else
            write(logfile,'(A29)') "<flag name='ok' status='no'/>"
         end if
         write(logfile,*) "</helicity>"
      end if
         !---#[ reinitialize kinematics:
         pvecs(1,:) = vecs(1,:)
         pvecs(2,:) = vecs(2,:)
         pvecs(3,:) = vecs(4,:)
         pvecs(4,:) = vecs(5,:)
         pvecs(5,:) = vecs(3,:)
         call init_event(pvecs, +1, -1)
         !---#] reinitialize kinematics:
         if(debug_nlo_diagrams) then
            write(logfile,*) "<helicity index='1'>"
         end if
         select case (EFTcount)
         case(0)
            ! sigma(SM X SM)
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1), colorvec_0(:, 0))
            heli_amp(-2) = square(colorvec_0(:,-2), colorvec_0(:, 0)) + square(colorvec_0(:, -1))
         case(1,2,3,4)
            ! Truncation options without loop-counting => cannot be defined unambiguously for loop-induced processes
            write(unit=*,fmt="(A74)") "EFTcount options 1, 2, 3 and 4 are not defined for loop-induced processes."
            write(unit=*,fmt="(A10,1x,I1,A44)") "You picked", EFTcount, ". Please choose 0, 11, 12, 13 or 14 instead."
            stop
         case(11)
            ! sigma(SM X SM) + sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0)) + square(colorvec_0(:, 0), colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1), colorvec_0(:, 0) + colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-1))
            heli_amp(-2) = square(colorvec_0(:,-2), colorvec_0(:, 0) + colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-2)) &
            &            + square(colorvec_0(:, -1)) + square(colorvec_0(:, -1), colorvec_1(:, -1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_0(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_0(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_0(:,-2),amp0_2)
         case(12)
            ! sigma(SM + dim6 X SM + dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0) + colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1) + colorvec_1(:,-1), &
            &                     colorvec_0(:, 0) + colorvec_1(:, 0))
            heli_amp(-2) = square(colorvec_0(:,-2) + colorvec_1(:,-2), &
            &                     colorvec_0(:, 0) + colorvec_1(:, 0)) &
            &            + square(colorvec_0(:,-1) + colorvec_1(:,-1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_0(:, 0),amp0_2) + square(colorvec_1(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_0(:,-1),amp0_2) + square(colorvec_1(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_0(:,-2),amp0_2) + square(colorvec_1(:,-2),amp0_2)
            heli_amp( 0) = heli_amp( 0) + square(amp0_2)
         case(13)
            ! sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0), colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1), colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-1))
            heli_amp(-2) = square(colorvec_0(:,-2), colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-2)) &
            &            + square(colorvec_0(:,-1), colorvec_1(:,-1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_0(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_0(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_0(:,-2),amp0_2)
         case(14)
            ! sigma(dim6 X dim6) with loopcounting
            do c=1,numcs
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_1(:,-1), &
            &                     colorvec_1(:, 0))
            heli_amp(-2) = square(colorvec_1(:,-2), &
            &                     colorvec_1(:, 0)) &
            &            + square(colorvec_1(:,-1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_1(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_1(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_1(:,-2),amp0_2)
            heli_amp( 0) = heli_amp( 0) + square(amp0_2)
         end select
      ok = ok .and. my_ok
      amp = amp + heli_amp
      rat2 = rat2 + rational2
      if(debug_nlo_diagrams) then
         write(logfile,'(A33,E24.16,A3)') &
             & "<result kind='nlo-finite' value='", heli_amp(0), "'/>"
         write(logfile,'(A33,E24.16,A3)') &
             & "<result kind='nlo-single' value='", heli_amp(-1), "'/>"
         write(logfile,'(A33,E24.16,A3)') &
             & "<result kind='nlo-double' value='", heli_amp(-2), "'/>"
         if(my_ok) then
            write(logfile,'(A30)') "<flag name='ok' status='yes'/>"
         else
            write(logfile,'(A29)') "<flag name='ok' status='no'/>"
         end if
         write(logfile,*) "</helicity>"
      end if
         !---#[ reinitialize kinematics:
         pvecs(1,:) = vecs(1,:)
         pvecs(2,:) = vecs(2,:)
         pvecs(3,:) = vecs(4,:)
         pvecs(4,:) = vecs(5,:)
         pvecs(5,:) = vecs(3,:)
         call init_event(pvecs, -1, +1)
         !---#] reinitialize kinematics:
         if(debug_nlo_diagrams) then
            write(logfile,*) "<helicity index='2'>"
         end if
         select case (EFTcount)
         case(0)
            ! sigma(SM X SM)
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1), colorvec_0(:, 0))
            heli_amp(-2) = square(colorvec_0(:,-2), colorvec_0(:, 0)) + square(colorvec_0(:, -1))
         case(1,2,3,4)
            ! Truncation options without loop-counting => cannot be defined unambiguously for loop-induced processes
            write(unit=*,fmt="(A74)") "EFTcount options 1, 2, 3 and 4 are not defined for loop-induced processes."
            write(unit=*,fmt="(A10,1x,I1,A44)") "You picked", EFTcount, ". Please choose 0, 11, 12, 13 or 14 instead."
            stop
         case(11)
            ! sigma(SM X SM) + sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0)) + square(colorvec_0(:, 0), colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1), colorvec_0(:, 0) + colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-1))
            heli_amp(-2) = square(colorvec_0(:,-2), colorvec_0(:, 0) + colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-2)) &
            &            + square(colorvec_0(:, -1)) + square(colorvec_0(:, -1), colorvec_1(:, -1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_0(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_0(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_0(:,-2),amp0_2)
         case(12)
            ! sigma(SM + dim6 X SM + dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0) + colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1) + colorvec_1(:,-1), &
            &                     colorvec_0(:, 0) + colorvec_1(:, 0))
            heli_amp(-2) = square(colorvec_0(:,-2) + colorvec_1(:,-2), &
            &                     colorvec_0(:, 0) + colorvec_1(:, 0)) &
            &            + square(colorvec_0(:,-1) + colorvec_1(:,-1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_0(:, 0),amp0_2) + square(colorvec_1(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_0(:,-1),amp0_2) + square(colorvec_1(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_0(:,-2),amp0_2) + square(colorvec_1(:,-2),amp0_2)
            heli_amp( 0) = heli_amp( 0) + square(amp0_2)
         case(13)
            ! sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0), colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1), colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-1))
            heli_amp(-2) = square(colorvec_0(:,-2), colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-2)) &
            &            + square(colorvec_0(:,-1), colorvec_1(:,-1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_0(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_0(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_0(:,-2),amp0_2)
         case(14)
            ! sigma(dim6 X dim6) with loopcounting
            do c=1,numcs
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_1(:,-1), &
            &                     colorvec_1(:, 0))
            heli_amp(-2) = square(colorvec_1(:,-2), &
            &                     colorvec_1(:, 0)) &
            &            + square(colorvec_1(:,-1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_1(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_1(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_1(:,-2),amp0_2)
            heli_amp( 0) = heli_amp( 0) + square(amp0_2)
         end select
      ok = ok .and. my_ok
      amp = amp + heli_amp
      rat2 = rat2 + rational2
      if(debug_nlo_diagrams) then
         write(logfile,'(A33,E24.16,A3)') &
             & "<result kind='nlo-finite' value='", heli_amp(0), "'/>"
         write(logfile,'(A33,E24.16,A3)') &
             & "<result kind='nlo-single' value='", heli_amp(-1), "'/>"
         write(logfile,'(A33,E24.16,A3)') &
             & "<result kind='nlo-double' value='", heli_amp(-2), "'/>"
         if(my_ok) then
            write(logfile,'(A30)') "<flag name='ok' status='yes'/>"
         else
            write(logfile,'(A29)') "<flag name='ok' status='no'/>"
         end if
         write(logfile,*) "</helicity>"
      end if
         !---#[ reinitialize kinematics:
         pvecs(1,:) = vecs(1,:)
         pvecs(2,:) = vecs(2,:)
         pvecs(3,:) = vecs(4,:)
         pvecs(4,:) = vecs(5,:)
         pvecs(5,:) = vecs(3,:)
         call init_event(pvecs, +1, +1)
         !---#] reinitialize kinematics:
         if(debug_nlo_diagrams) then
            write(logfile,*) "<helicity index='3'>"
         end if
         select case (EFTcount)
         case(0)
            ! sigma(SM X SM)
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1), colorvec_0(:, 0))
            heli_amp(-2) = square(colorvec_0(:,-2), colorvec_0(:, 0)) + square(colorvec_0(:, -1))
         case(1,2,3,4)
            ! Truncation options without loop-counting => cannot be defined unambiguously for loop-induced processes
            write(unit=*,fmt="(A74)") "EFTcount options 1, 2, 3 and 4 are not defined for loop-induced processes."
            write(unit=*,fmt="(A10,1x,I1,A44)") "You picked", EFTcount, ". Please choose 0, 11, 12, 13 or 14 instead."
            stop
         case(11)
            ! sigma(SM X SM) + sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0)) + square(colorvec_0(:, 0), colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1), colorvec_0(:, 0) + colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-1))
            heli_amp(-2) = square(colorvec_0(:,-2), colorvec_0(:, 0) + colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-2)) &
            &            + square(colorvec_0(:, -1)) + square(colorvec_0(:, -1), colorvec_1(:, -1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_0(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_0(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_0(:,-2),amp0_2)
         case(12)
            ! sigma(SM + dim6 X SM + dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0) + colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1) + colorvec_1(:,-1), &
            &                     colorvec_0(:, 0) + colorvec_1(:, 0))
            heli_amp(-2) = square(colorvec_0(:,-2) + colorvec_1(:,-2), &
            &                     colorvec_0(:, 0) + colorvec_1(:, 0)) &
            &            + square(colorvec_0(:,-1) + colorvec_1(:,-1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_0(:, 0),amp0_2) + square(colorvec_1(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_0(:,-1),amp0_2) + square(colorvec_1(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_0(:,-2),amp0_2) + square(colorvec_1(:,-2),amp0_2)
            heli_amp( 0) = heli_amp( 0) + square(amp0_2)
         case(13)
            ! sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0), colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1), colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-1))
            heli_amp(-2) = square(colorvec_0(:,-2), colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-2)) &
            &            + square(colorvec_0(:,-1), colorvec_1(:,-1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_0(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_0(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_0(:,-2),amp0_2)
         case(14)
            ! sigma(dim6 X dim6) with loopcounting
            do c=1,numcs
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_1(:,-1), &
            &                     colorvec_1(:, 0))
            heli_amp(-2) = square(colorvec_1(:,-2), &
            &                     colorvec_1(:, 0)) &
            &            + square(colorvec_1(:,-1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_1(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_1(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_1(:,-2),amp0_2)
            heli_amp( 0) = heli_amp( 0) + square(amp0_2)
         end select
      ok = ok .and. my_ok
      amp = amp + heli_amp
      rat2 = rat2 + rational2
      if(debug_nlo_diagrams) then
         write(logfile,'(A33,E24.16,A3)') &
             & "<result kind='nlo-finite' value='", heli_amp(0), "'/>"
         write(logfile,'(A33,E24.16,A3)') &
             & "<result kind='nlo-single' value='", heli_amp(-1), "'/>"
         write(logfile,'(A33,E24.16,A3)') &
             & "<result kind='nlo-double' value='", heli_amp(-2), "'/>"
         if(my_ok) then
            write(logfile,'(A30)') "<flag name='ok' status='yes'/>"
         else
            write(logfile,'(A29)') "<flag name='ok' status='no'/>"
         end if
         write(logfile,*) "</helicity>"
      end if
      if (include_helicity_avg_factor) then
         amp = amp / real(in_helicities, ki)
      end if
      if (include_color_avg_factor) then
         amp = amp / incolors
      end if
      if (include_symmetry_factor) then
         amp = amp / real(symmetry_factor, ki)
      end if
   end function samplitudel1
   !---#] function samplitudel1 :

   !---#[ function samplitudel1_h :
   function     samplitudel1_h(vecs,scale2,ok,rat2,h) result(amp)
      use config, only: &
         & debug_nlo_diagrams, logfile, renorm_gamma5
      use p0_gg_hhh_kinematics, only: init_event
      use p0_gg_hhh_dipoles, only: pi
      implicit none
      real(ki), dimension(5, 4), intent(in) :: vecs
      logical, intent(out) :: ok
      real(ki), intent(in) :: scale2
      real(ki), intent(out) :: rat2
      integer, optional, intent(in) :: h
      real(ki), dimension(5, 4) :: pvecs
      real(ki), dimension(-2:0) :: amp, heli_amp
      complex(ki), dimension(numcs) :: amp0_2
      complex(ki), dimension(numcs,-2:0) :: colorvec_0, colorvec_1, colorvec_2
      integer :: c
      logical :: my_ok
      real(ki) :: rational2

      amp(:) = 0.0_ki
      rat2 = 0.0_ki
      ok = .true.
      select case (h)
      case (0)
         if(debug_nlo_diagrams) then
            write(logfile,*) "<helicity index='0'>"
         end if
         !---#[ reinitialize kinematics:
         pvecs(1,:) = vecs(1,:)
         pvecs(2,:) = vecs(2,:)
         pvecs(3,:) = vecs(3,:)
         pvecs(4,:) = vecs(4,:)
         pvecs(5,:) = vecs(5,:)
         call init_event(pvecs, -1, -1)
         !---#] reinitialize kinematics:
         select case (EFTcount)
         case(0)
            ! sigma(SM X SM)
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1), colorvec_0(:, 0))
            heli_amp(-2) = square(colorvec_0(:,-2), colorvec_0(:, 0)) + square(colorvec_0(:, -1))
         case(1,2,3,4)
            ! Truncation options without loop-counting => cannot be defined unambiguously for loop-induced processes
            write(unit=*,fmt="(A74)") "EFTcount options 1, 2, 3 and 4 are not defined for loop-induced processes."
            write(unit=*,fmt="(A10,1x,I1,A44)") "You picked", EFTcount, ". Please choose 0, 11, 12, 13 or 14 instead."
            stop
         case(11)
            ! sigma(SM X SM) + sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0)) + square(colorvec_0(:, 0), colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1), colorvec_0(:, 0) + colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-1))
            heli_amp(-2) = square(colorvec_0(:,-2), colorvec_0(:, 0) + colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-2)) &
            &            + square(colorvec_0(:, -1)) + square(colorvec_0(:, -1), colorvec_1(:, -1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_0(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_0(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_0(:,-2),amp0_2)
         case(12)
            ! sigma(SM + dim6 X SM + dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0) + colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1) + colorvec_1(:,-1), &
            &                     colorvec_0(:, 0) + colorvec_1(:, 0))
            heli_amp(-2) = square(colorvec_0(:,-2) + colorvec_1(:,-2), &
            &                     colorvec_0(:, 0) + colorvec_1(:, 0)) &
            &            + square(colorvec_0(:,-1) + colorvec_1(:,-1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_0(:, 0),amp0_2) + square(colorvec_1(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_0(:,-1),amp0_2) + square(colorvec_1(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_0(:,-2),amp0_2) + square(colorvec_1(:,-2),amp0_2)
            heli_amp( 0) = heli_amp( 0) + square(amp0_2)
         case(13)
            ! sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0), colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1), colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-1))
            heli_amp(-2) = square(colorvec_0(:,-2), colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-2)) &
            &            + square(colorvec_0(:,-1), colorvec_1(:,-1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_0(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_0(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_0(:,-2),amp0_2)
         case(14)
            ! sigma(dim6 X dim6) with loopcounting
            do c=1,numcs
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_1(:,-1), &
            &                     colorvec_1(:, 0))
            heli_amp(-2) = square(colorvec_1(:,-2), &
            &                     colorvec_1(:, 0)) &
            &            + square(colorvec_1(:,-1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_1(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_1(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_1(:,-2),amp0_2)
            heli_amp( 0) = heli_amp( 0) + square(amp0_2)
         end select
      ok = ok .and. my_ok
      amp = amp + heli_amp
      rat2 = rat2 + rational2
      if(debug_nlo_diagrams) then
         write(logfile,'(A33,E24.16,A3)') &
             & "<result kind='nlo-finite' value='", heli_amp(0), "'/>"
         write(logfile,'(A33,E24.16,A3)') &
             & "<result kind='nlo-single' value='", heli_amp(-1), "'/>"
         write(logfile,'(A33,E24.16,A3)') &
             & "<result kind='nlo-double' value='", heli_amp(-2), "'/>"
         if(my_ok) then
            write(logfile,'(A30)') "<flag name='ok' status='yes'/>"
         else
            write(logfile,'(A29)') "<flag name='ok' status='no'/>"
         end if
         write(logfile,*) "</helicity>"
      end if
      case (1)
         if(debug_nlo_diagrams) then
            write(logfile,*) "<helicity index='1'>"
         end if
         !---#[ reinitialize kinematics:
         pvecs(1,:) = vecs(1,:)
         pvecs(2,:) = vecs(2,:)
         pvecs(3,:) = vecs(4,:)
         pvecs(4,:) = vecs(5,:)
         pvecs(5,:) = vecs(3,:)
         call init_event(pvecs, +1, -1)
         !---#] reinitialize kinematics:
         select case (EFTcount)
         case(0)
            ! sigma(SM X SM)
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1), colorvec_0(:, 0))
            heli_amp(-2) = square(colorvec_0(:,-2), colorvec_0(:, 0)) + square(colorvec_0(:, -1))
         case(1,2,3,4)
            ! Truncation options without loop-counting => cannot be defined unambiguously for loop-induced processes
            write(unit=*,fmt="(A74)") "EFTcount options 1, 2, 3 and 4 are not defined for loop-induced processes."
            write(unit=*,fmt="(A10,1x,I1,A44)") "You picked", EFTcount, ". Please choose 0, 11, 12, 13 or 14 instead."
            stop
         case(11)
            ! sigma(SM X SM) + sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0)) + square(colorvec_0(:, 0), colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1), colorvec_0(:, 0) + colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-1))
            heli_amp(-2) = square(colorvec_0(:,-2), colorvec_0(:, 0) + colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-2)) &
            &            + square(colorvec_0(:, -1)) + square(colorvec_0(:, -1), colorvec_1(:, -1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_0(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_0(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_0(:,-2),amp0_2)
         case(12)
            ! sigma(SM + dim6 X SM + dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0) + colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1) + colorvec_1(:,-1), &
            &                     colorvec_0(:, 0) + colorvec_1(:, 0))
            heli_amp(-2) = square(colorvec_0(:,-2) + colorvec_1(:,-2), &
            &                     colorvec_0(:, 0) + colorvec_1(:, 0)) &
            &            + square(colorvec_0(:,-1) + colorvec_1(:,-1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_0(:, 0),amp0_2) + square(colorvec_1(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_0(:,-1),amp0_2) + square(colorvec_1(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_0(:,-2),amp0_2) + square(colorvec_1(:,-2),amp0_2)
            heli_amp( 0) = heli_amp( 0) + square(amp0_2)
         case(13)
            ! sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0), colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1), colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-1))
            heli_amp(-2) = square(colorvec_0(:,-2), colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-2)) &
            &            + square(colorvec_0(:,-1), colorvec_1(:,-1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_0(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_0(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_0(:,-2),amp0_2)
         case(14)
            ! sigma(dim6 X dim6) with loopcounting
            do c=1,numcs
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_1(:,-1), &
            &                     colorvec_1(:, 0))
            heli_amp(-2) = square(colorvec_1(:,-2), &
            &                     colorvec_1(:, 0)) &
            &            + square(colorvec_1(:,-1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_1(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_1(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_1(:,-2),amp0_2)
            heli_amp( 0) = heli_amp( 0) + square(amp0_2)
         end select
      ok = ok .and. my_ok
      amp = amp + heli_amp
      rat2 = rat2 + rational2
      if(debug_nlo_diagrams) then
         write(logfile,'(A33,E24.16,A3)') &
             & "<result kind='nlo-finite' value='", heli_amp(0), "'/>"
         write(logfile,'(A33,E24.16,A3)') &
             & "<result kind='nlo-single' value='", heli_amp(-1), "'/>"
         write(logfile,'(A33,E24.16,A3)') &
             & "<result kind='nlo-double' value='", heli_amp(-2), "'/>"
         if(my_ok) then
            write(logfile,'(A30)') "<flag name='ok' status='yes'/>"
         else
            write(logfile,'(A29)') "<flag name='ok' status='no'/>"
         end if
         write(logfile,*) "</helicity>"
      end if
      case (2)
         if(debug_nlo_diagrams) then
            write(logfile,*) "<helicity index='2'>"
         end if
         !---#[ reinitialize kinematics:
         pvecs(1,:) = vecs(1,:)
         pvecs(2,:) = vecs(2,:)
         pvecs(3,:) = vecs(4,:)
         pvecs(4,:) = vecs(5,:)
         pvecs(5,:) = vecs(3,:)
         call init_event(pvecs, -1, +1)
         !---#] reinitialize kinematics:
         select case (EFTcount)
         case(0)
            ! sigma(SM X SM)
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1), colorvec_0(:, 0))
            heli_amp(-2) = square(colorvec_0(:,-2), colorvec_0(:, 0)) + square(colorvec_0(:, -1))
         case(1,2,3,4)
            ! Truncation options without loop-counting => cannot be defined unambiguously for loop-induced processes
            write(unit=*,fmt="(A74)") "EFTcount options 1, 2, 3 and 4 are not defined for loop-induced processes."
            write(unit=*,fmt="(A10,1x,I1,A44)") "You picked", EFTcount, ". Please choose 0, 11, 12, 13 or 14 instead."
            stop
         case(11)
            ! sigma(SM X SM) + sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0)) + square(colorvec_0(:, 0), colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1), colorvec_0(:, 0) + colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-1))
            heli_amp(-2) = square(colorvec_0(:,-2), colorvec_0(:, 0) + colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-2)) &
            &            + square(colorvec_0(:, -1)) + square(colorvec_0(:, -1), colorvec_1(:, -1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_0(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_0(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_0(:,-2),amp0_2)
         case(12)
            ! sigma(SM + dim6 X SM + dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0) + colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1) + colorvec_1(:,-1), &
            &                     colorvec_0(:, 0) + colorvec_1(:, 0))
            heli_amp(-2) = square(colorvec_0(:,-2) + colorvec_1(:,-2), &
            &                     colorvec_0(:, 0) + colorvec_1(:, 0)) &
            &            + square(colorvec_0(:,-1) + colorvec_1(:,-1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_0(:, 0),amp0_2) + square(colorvec_1(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_0(:,-1),amp0_2) + square(colorvec_1(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_0(:,-2),amp0_2) + square(colorvec_1(:,-2),amp0_2)
            heli_amp( 0) = heli_amp( 0) + square(amp0_2)
         case(13)
            ! sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0), colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1), colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-1))
            heli_amp(-2) = square(colorvec_0(:,-2), colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-2)) &
            &            + square(colorvec_0(:,-1), colorvec_1(:,-1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_0(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_0(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_0(:,-2),amp0_2)
         case(14)
            ! sigma(dim6 X dim6) with loopcounting
            do c=1,numcs
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_1(:,-1), &
            &                     colorvec_1(:, 0))
            heli_amp(-2) = square(colorvec_1(:,-2), &
            &                     colorvec_1(:, 0)) &
            &            + square(colorvec_1(:,-1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_1(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_1(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_1(:,-2),amp0_2)
            heli_amp( 0) = heli_amp( 0) + square(amp0_2)
         end select
      ok = ok .and. my_ok
      amp = amp + heli_amp
      rat2 = rat2 + rational2
      if(debug_nlo_diagrams) then
         write(logfile,'(A33,E24.16,A3)') &
             & "<result kind='nlo-finite' value='", heli_amp(0), "'/>"
         write(logfile,'(A33,E24.16,A3)') &
             & "<result kind='nlo-single' value='", heli_amp(-1), "'/>"
         write(logfile,'(A33,E24.16,A3)') &
             & "<result kind='nlo-double' value='", heli_amp(-2), "'/>"
         if(my_ok) then
            write(logfile,'(A30)') "<flag name='ok' status='yes'/>"
         else
            write(logfile,'(A29)') "<flag name='ok' status='no'/>"
         end if
         write(logfile,*) "</helicity>"
      end if
      case (3)
         if(debug_nlo_diagrams) then
            write(logfile,*) "<helicity index='3'>"
         end if
         !---#[ reinitialize kinematics:
         pvecs(1,:) = vecs(1,:)
         pvecs(2,:) = vecs(2,:)
         pvecs(3,:) = vecs(4,:)
         pvecs(4,:) = vecs(5,:)
         pvecs(5,:) = vecs(3,:)
         call init_event(pvecs, +1, +1)
         !---#] reinitialize kinematics:
         select case (EFTcount)
         case(0)
            ! sigma(SM X SM)
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1), colorvec_0(:, 0))
            heli_amp(-2) = square(colorvec_0(:,-2), colorvec_0(:, 0)) + square(colorvec_0(:, -1))
         case(1,2,3,4)
            ! Truncation options without loop-counting => cannot be defined unambiguously for loop-induced processes
            write(unit=*,fmt="(A74)") "EFTcount options 1, 2, 3 and 4 are not defined for loop-induced processes."
            write(unit=*,fmt="(A10,1x,I1,A44)") "You picked", EFTcount, ". Please choose 0, 11, 12, 13 or 14 instead."
            stop
         case(11)
            ! sigma(SM X SM) + sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0)) + square(colorvec_0(:, 0), colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1), colorvec_0(:, 0) + colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-1))
            heli_amp(-2) = square(colorvec_0(:,-2), colorvec_0(:, 0) + colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-2)) &
            &            + square(colorvec_0(:, -1)) + square(colorvec_0(:, -1), colorvec_1(:, -1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_0(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_0(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_0(:,-2),amp0_2)
         case(12)
            ! sigma(SM + dim6 X SM + dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0) + colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1) + colorvec_1(:,-1), &
            &                     colorvec_0(:, 0) + colorvec_1(:, 0))
            heli_amp(-2) = square(colorvec_0(:,-2) + colorvec_1(:,-2), &
            &                     colorvec_0(:, 0) + colorvec_1(:, 0)) &
            &            + square(colorvec_0(:,-1) + colorvec_1(:,-1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_0(:, 0),amp0_2) + square(colorvec_1(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_0(:,-1),amp0_2) + square(colorvec_1(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_0(:,-2),amp0_2) + square(colorvec_1(:,-2),amp0_2)
            heli_amp( 0) = heli_amp( 0) + square(amp0_2)
         case(13)
            ! sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_0(:, 0), colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_0(:,-1), colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-1))
            heli_amp(-2) = square(colorvec_0(:,-2), colorvec_1(:, 0)) &
            &            + square(colorvec_0(:, 0), colorvec_1(:,-2)) &
            &            + square(colorvec_0(:,-1), colorvec_1(:,-1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_0(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_0(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_0(:,-2),amp0_2)
         case(14)
            ! sigma(dim6 X dim6) with loopcounting
            do c=1,numcs
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            heli_amp( 0) = square(colorvec_1(:, 0))
            heli_amp(-1) = square(colorvec_1(:,-1), &
            &                     colorvec_1(:, 0))
            heli_amp(-2) = square(colorvec_1(:,-2), &
            &                     colorvec_1(:, 0)) &
            &            + square(colorvec_1(:,-1))
            ! contributions of tree diagrams with loop-order vertex
            amp0_2 = amplitude0l0_2()*8._ki*pi*pi
            heli_amp( 0) = heli_amp( 0) + square(colorvec_1(:, 0),amp0_2)
            heli_amp(-1) = heli_amp(-1) + square(colorvec_1(:,-1),amp0_2)
            heli_amp(-2) = heli_amp(-2) + square(colorvec_1(:,-2),amp0_2)
            heli_amp( 0) = heli_amp( 0) + square(amp0_2)
         end select
      ok = ok .and. my_ok
      amp = amp + heli_amp
      rat2 = rat2 + rational2
      if(debug_nlo_diagrams) then
         write(logfile,'(A33,E24.16,A3)') &
             & "<result kind='nlo-finite' value='", heli_amp(0), "'/>"
         write(logfile,'(A33,E24.16,A3)') &
             & "<result kind='nlo-single' value='", heli_amp(-1), "'/>"
         write(logfile,'(A33,E24.16,A3)') &
             & "<result kind='nlo-double' value='", heli_amp(-2), "'/>"
         if(my_ok) then
            write(logfile,'(A30)') "<flag name='ok' status='yes'/>"
         else
            write(logfile,'(A29)') "<flag name='ok' status='no'/>"
         end if
         write(logfile,*) "</helicity>"
      end if
   end select
      if (include_helicity_avg_factor) then
         amp = amp / real(in_helicities, ki)
      end if
      if (include_color_avg_factor) then
         amp = amp / incolors
      end if
      if (include_symmetry_factor) then
         amp = amp / real(symmetry_factor, ki)
      end if
   end function samplitudel1_h
   !---#] function samplitudel1_h :



   !---#[ subroutine ir_subtraction :
   subroutine     ir_subtraction(vecs,scale2,amp,h)
      use config, only: &
         & nlo_prefactors
      use p0_gg_hhh_dipoles, only: pi
      use p0_gg_hhh_kinematics, only: &
         & init_event, corrections_are_qcd
      use model
      implicit none
      real(ki), dimension(5, 4), intent(in) :: vecs
      real(ki), intent(in) :: scale2
      integer, optional, intent(in) :: h
      real(ki), dimension(2), intent(out) :: amp
      real(ki), dimension(2) :: heli_amp
      real(ki), dimension(5, 4) :: pvecs
      complex(ki), dimension(numcs,numcs,2) :: oper
      complex(ki), dimension(numcs) :: color_vectorl0_0, color_vectorl0_1, color_vectorl0_2
      complex(ki), dimension(numcs) :: pcolor_0, pcolor_1, pcolor_2
      real(ki) :: nlo_coupling

      
      if (present(h)) then
         call ir_subtraction_h(vecs, scale2, amp, h)
         return
      end if
      
      if(corrections_are_qcd) then
         nlo_coupling = mdlG*mdlG
      else
         nlo_coupling = mdlee*mdlee
      end if

      if (corrections_are_qcd) then
        oper = insertion_operator(real(scale2,ki), vecs)
      else
        oper = insertion_operator_qed(real(scale2,ki), vecs)
      endif
      amp(:) = 0.0_ki
      select case(nlo_prefactors)
      case(0)
         ! The result is already in its desired form
      case(1)
         amp(:) = amp(:) * nlo_coupling
      case(2)
         amp(:) = amp(:) * nlo_coupling / 8.0_ki / pi / pi
      end select

   end subroutine ir_subtraction
   !---#] subroutine ir_subtraction :

   !---#[ subroutine ir_subtraction_h :
   subroutine     ir_subtraction_h(vecs,scale2,amp,h)
      use config, only: &
         & nlo_prefactors
      use p0_gg_hhh_dipoles, only: pi
      use p0_gg_hhh_kinematics, only: &
         & init_event, corrections_are_qcd
      use model
      implicit none
      real(ki), dimension(5, 4), intent(in) :: vecs
      real(ki), intent(in) :: scale2
      integer, optional, intent(in) :: h
      real(ki), dimension(2), intent(out) :: amp
      real(ki), dimension(2) :: heli_amp
      real(ki), dimension(5, 4) :: pvecs
      complex(ki), dimension(numcs,numcs,2) :: oper
      complex(ki), dimension(numcs) :: color_vectorl0_0, color_vectorl0_1, color_vectorl0_2
      complex(ki), dimension(numcs) :: pcolor_0, pcolor_1, pcolor_2
      real(ki) :: nlo_coupling

      
      if(corrections_are_qcd) then
         nlo_coupling = mdlG*mdlG
      else
         nlo_coupling = mdlee*mdlee
      end if

      if (corrections_are_qcd) then
        oper = insertion_operator(real(scale2,ki), vecs)
      else
        oper = insertion_operator_qed(real(scale2,ki), vecs)
      endif
      amp(:) = 0.0_ki
      select case(nlo_prefactors)
      case(0)
         ! The result is already in its desired form
      case(1)
         amp(:) = amp(:) * nlo_coupling
      case(2)
         amp(:) = amp(:) * nlo_coupling / 8.0_ki / pi / pi
      end select

   end subroutine ir_subtraction_h
   !---#] subroutine ir_subtraction_h :


   !---#[ color correlated ME :
   pure subroutine color_correlated_lo(color_vector1,perm,res,color_vector2)
      use p0_gg_hhh_color, only: T1T1, &
      & T1T2, &
      & T2T2
      implicit none
      complex(ki), dimension(numcs), intent(in) :: color_vector1
      complex(ki), dimension(numcs), optional, intent(in) :: color_vector2
      integer, dimension(num_legs), intent(in) :: perm
      real(ki), dimension(num_legs,num_legs), intent(out) :: res
      res(:,:)=0.0_ki
      if(present(color_vector2)) then
      res(perm(1),perm(1)) = square(color_vector1,T1T1,color_vector2)
      res(perm(1),perm(2)) = square(color_vector1,T1T2,color_vector2)
      res(perm(2),perm(1)) = res(perm(1),perm(2))
      res(perm(2),perm(2)) = square(color_vector1,T2T2,color_vector2)
      else
      res(perm(1),perm(1)) = square(color_vector1,T1T1)
      res(perm(1),perm(2)) = square(color_vector1,T1T2)
      res(perm(2),perm(1)) = res(perm(1),perm(2))
      res(perm(2),perm(2)) = square(color_vector1,T2T2)
      end if
   end subroutine color_correlated_lo


   subroutine     color_correlated_lo2(vecs,borncc)
      use p0_gg_hhh_kinematics, only: init_event
      use p0_gg_hhh_dipoles, only: pi
      use config, only: nlo_prefactors
      use model
      implicit none
      real(ki), dimension(num_legs, 4), intent(in) :: vecs
      real(ki), dimension(num_legs,num_legs), intent(out) :: borncc
      real(ki), dimension(num_legs,num_legs) :: borncc_heli
      real(ki), dimension(num_legs,num_legs) :: borncc_heli_tmp1, borncc_heli_tmp2
      real(ki), dimension(num_legs, 4) :: pvecs
      integer, dimension(num_legs) :: perm
      complex(ki), dimension(numcs) :: color_vector_0, color_vector_1, color_vector_2
      complex(ki), dimension(numcs,-2:0) :: colorvec_0, colorvec_1, colorvec_2
      integer :: c
      logical :: my_ok
      real(ki) :: rational2, scale2
      real(ki) :: nlo_coupling
      borncc(:,:) = 0.0_ki
      perm = (/1,2,3,4,5/)
   ! For loop induced diagrams the scale should not matter
      scale2 = 100.0_ki
      !---#[ reinitialize kinematics:
      pvecs(1,:) = vecs(1,:)
      pvecs(2,:) = vecs(2,:)
      pvecs(3,:) = vecs(3,:)
      pvecs(4,:) = vecs(4,:)
      pvecs(5,:) = vecs(5,:)
      perm = (/1,2,3,4,5/)
      call init_event(pvecs, -1, -1)
      !---#] reinitialize kinematics:
         select case (EFTcount)
         ! amplitude*_0 -> SM
         ! amplitude*_1 -> dim-6 coefficient (NP=1)
         ! amplitude*_2 -> dim-6 loop-suppressed coefficient (QL=1)
         ! => "without loopcounting" means that the loop-supressed vertices
         !    are included despite their suppression!
         case (0)
            ! sigma(SM X SM)
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            call color_correlated_lo(color_vector_0,perm,borncc_heli_tmp1)
            borncc_heli = borncc_heli_tmp1
         case(1,2,3,4)
            ! Truncation options without loop-counting => cannot be defined unambiguously for loop-induced processes
            write(unit=*,fmt="(A74)") "EFTcount options 1, 2, 3 and 4 are not defined for loop-induced processes."
            write(unit=*,fmt="(A10,1x,I1,A44)") "You picked", EFTcount, ". Please choose 0, 11, 12, 13 or 14 instead."
            stop
         case(11)
            ! sigma(SM X SM) + sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call color_correlated_lo(color_vector_0,perm,borncc_heli_tmp1)
            call color_correlated_lo(color_vector_0,perm,borncc_heli_tmp2,color_vector_1+color_vector_2)
            borncc_heli = borncc_heli_tmp1 + borncc_heli_tmp2
         case(12)
            ! sigma(SM + dim6 X SM + dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call color_correlated_lo(color_vector_0+color_vector_1+color_vector_2,perm,borncc_heli_tmp1)
            borncc_heli = borncc_heli_tmp1
         case (13)
            ! sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call color_correlated_lo(color_vector_0,perm,borncc_heli_tmp1,color_vector_1+color_vector_2)
            borncc_heli = borncc_heli_tmp1
         case(14)
            ! sigma(dim6 X dim6) with loopcounting
            do c=1,numcs
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call color_correlated_lo(color_vector_1+color_vector_2,perm,borncc_heli_tmp1)
            borncc_heli = borncc_heli_tmp1
         end select
      ! The minus is part in the definition according to PowHEG Box.
      ! Since they use it we include it:
      borncc(:,:) = borncc(:,:) - borncc_heli(:,:)
      !---#[ reinitialize kinematics:
      pvecs(1,:) = vecs(1,:)
      pvecs(2,:) = vecs(2,:)
      pvecs(3,:) = vecs(4,:)
      pvecs(4,:) = vecs(5,:)
      pvecs(5,:) = vecs(3,:)
      perm = (/1,2,4,5,3/)
      call init_event(pvecs, +1, -1)
      !---#] reinitialize kinematics:
         select case (EFTcount)
         ! amplitude*_0 -> SM
         ! amplitude*_1 -> dim-6 coefficient (NP=1)
         ! amplitude*_2 -> dim-6 loop-suppressed coefficient (QL=1)
         ! => "without loopcounting" means that the loop-supressed vertices
         !    are included despite their suppression!
         case (0)
            ! sigma(SM X SM)
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            call color_correlated_lo(color_vector_0,perm,borncc_heli_tmp1)
            borncc_heli = borncc_heli_tmp1
         case(1,2,3,4)
            ! Truncation options without loop-counting => cannot be defined unambiguously for loop-induced processes
            write(unit=*,fmt="(A74)") "EFTcount options 1, 2, 3 and 4 are not defined for loop-induced processes."
            write(unit=*,fmt="(A10,1x,I1,A44)") "You picked", EFTcount, ". Please choose 0, 11, 12, 13 or 14 instead."
            stop
         case(11)
            ! sigma(SM X SM) + sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call color_correlated_lo(color_vector_0,perm,borncc_heli_tmp1)
            call color_correlated_lo(color_vector_0,perm,borncc_heli_tmp2,color_vector_1+color_vector_2)
            borncc_heli = borncc_heli_tmp1 + borncc_heli_tmp2
         case(12)
            ! sigma(SM + dim6 X SM + dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call color_correlated_lo(color_vector_0+color_vector_1+color_vector_2,perm,borncc_heli_tmp1)
            borncc_heli = borncc_heli_tmp1
         case (13)
            ! sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call color_correlated_lo(color_vector_0,perm,borncc_heli_tmp1,color_vector_1+color_vector_2)
            borncc_heli = borncc_heli_tmp1
         case(14)
            ! sigma(dim6 X dim6) with loopcounting
            do c=1,numcs
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call color_correlated_lo(color_vector_1+color_vector_2,perm,borncc_heli_tmp1)
            borncc_heli = borncc_heli_tmp1
         end select
      borncc(:,:) = borncc(:,:) - borncc_heli(:,:)
      !---#[ reinitialize kinematics:
      pvecs(1,:) = vecs(1,:)
      pvecs(2,:) = vecs(2,:)
      pvecs(3,:) = vecs(4,:)
      pvecs(4,:) = vecs(5,:)
      pvecs(5,:) = vecs(3,:)
      perm = (/1,2,4,5,3/)
      call init_event(pvecs, -1, +1)
      !---#] reinitialize kinematics:
         select case (EFTcount)
         ! amplitude*_0 -> SM
         ! amplitude*_1 -> dim-6 coefficient (NP=1)
         ! amplitude*_2 -> dim-6 loop-suppressed coefficient (QL=1)
         ! => "without loopcounting" means that the loop-supressed vertices
         !    are included despite their suppression!
         case (0)
            ! sigma(SM X SM)
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            call color_correlated_lo(color_vector_0,perm,borncc_heli_tmp1)
            borncc_heli = borncc_heli_tmp1
         case(1,2,3,4)
            ! Truncation options without loop-counting => cannot be defined unambiguously for loop-induced processes
            write(unit=*,fmt="(A74)") "EFTcount options 1, 2, 3 and 4 are not defined for loop-induced processes."
            write(unit=*,fmt="(A10,1x,I1,A44)") "You picked", EFTcount, ". Please choose 0, 11, 12, 13 or 14 instead."
            stop
         case(11)
            ! sigma(SM X SM) + sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call color_correlated_lo(color_vector_0,perm,borncc_heli_tmp1)
            call color_correlated_lo(color_vector_0,perm,borncc_heli_tmp2,color_vector_1+color_vector_2)
            borncc_heli = borncc_heli_tmp1 + borncc_heli_tmp2
         case(12)
            ! sigma(SM + dim6 X SM + dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call color_correlated_lo(color_vector_0+color_vector_1+color_vector_2,perm,borncc_heli_tmp1)
            borncc_heli = borncc_heli_tmp1
         case (13)
            ! sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call color_correlated_lo(color_vector_0,perm,borncc_heli_tmp1,color_vector_1+color_vector_2)
            borncc_heli = borncc_heli_tmp1
         case(14)
            ! sigma(dim6 X dim6) with loopcounting
            do c=1,numcs
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call color_correlated_lo(color_vector_1+color_vector_2,perm,borncc_heli_tmp1)
            borncc_heli = borncc_heli_tmp1
         end select
      borncc(:,:) = borncc(:,:) - borncc_heli(:,:)
      !---#[ reinitialize kinematics:
      pvecs(1,:) = vecs(1,:)
      pvecs(2,:) = vecs(2,:)
      pvecs(3,:) = vecs(4,:)
      pvecs(4,:) = vecs(5,:)
      pvecs(5,:) = vecs(3,:)
      perm = (/1,2,4,5,3/)
      call init_event(pvecs, +1, +1)
      !---#] reinitialize kinematics:
         select case (EFTcount)
         ! amplitude*_0 -> SM
         ! amplitude*_1 -> dim-6 coefficient (NP=1)
         ! amplitude*_2 -> dim-6 loop-suppressed coefficient (QL=1)
         ! => "without loopcounting" means that the loop-supressed vertices
         !    are included despite their suppression!
         case (0)
            ! sigma(SM X SM)
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            call color_correlated_lo(color_vector_0,perm,borncc_heli_tmp1)
            borncc_heli = borncc_heli_tmp1
         case(1,2,3,4)
            ! Truncation options without loop-counting => cannot be defined unambiguously for loop-induced processes
            write(unit=*,fmt="(A74)") "EFTcount options 1, 2, 3 and 4 are not defined for loop-induced processes."
            write(unit=*,fmt="(A10,1x,I1,A44)") "You picked", EFTcount, ". Please choose 0, 11, 12, 13 or 14 instead."
            stop
         case(11)
            ! sigma(SM X SM) + sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call color_correlated_lo(color_vector_0,perm,borncc_heli_tmp1)
            call color_correlated_lo(color_vector_0,perm,borncc_heli_tmp2,color_vector_1+color_vector_2)
            borncc_heli = borncc_heli_tmp1 + borncc_heli_tmp2
         case(12)
            ! sigma(SM + dim6 X SM + dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call color_correlated_lo(color_vector_0+color_vector_1+color_vector_2,perm,borncc_heli_tmp1)
            borncc_heli = borncc_heli_tmp1
         case (13)
            ! sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call color_correlated_lo(color_vector_0,perm,borncc_heli_tmp1,color_vector_1+color_vector_2)
            borncc_heli = borncc_heli_tmp1
         case(14)
            ! sigma(dim6 X dim6) with loopcounting
            do c=1,numcs
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call color_correlated_lo(color_vector_1+color_vector_2,perm,borncc_heli_tmp1)
            borncc_heli = borncc_heli_tmp1
         end select
      borncc(:,:) = borncc(:,:) - borncc_heli(:,:)
      if (include_helicity_avg_factor) then
         borncc = borncc / real(in_helicities, ki)
      end if
      if (include_color_avg_factor) then
         borncc = borncc / incolors
      end if
      if (include_symmetry_factor) then
         borncc = borncc / real(symmetry_factor, ki)
      end if

      
      if(corrections_are_qcd) then
         nlo_coupling = mdlG*mdlG
      else
         nlo_coupling = mdlee*mdlee
      end if

      select case(nlo_prefactors)
      case(0)
         ! The result is already in its desired form
      case(1)
         ! loop-induced
         borncc = borncc * nlo_coupling * nlo_coupling
      case(2)
         ! loop-induced
         borncc = borncc * (nlo_coupling / 8.0_ki / pi / pi)**2
      end select

   end subroutine color_correlated_lo2


   pure subroutine OLP_color_correlated_lo(color_vector1,perm,res,color_vector2)
      use p0_gg_hhh_color, only: T1T1, &
      & T1T2, &
      & T2T2
      implicit none
      complex(ki), dimension(numcs), intent(in) :: color_vector1
      complex(ki), dimension(numcs), optional, intent(in) :: color_vector2
      integer, dimension(num_legs), intent(in) :: perm
      real(ki), dimension(num_legs*(num_legs-1)/2), intent(out) :: res
      real(ki), dimension(num_legs, num_legs) :: cij
      cij(:,:) = 0.0_ki
      if(present(color_vector2)) then   
      cij(perm(1),perm(2)) = square(color_vector1,T1T2,color_vector2)
      cij(perm(2),perm(1)) = cij(perm(1),perm(2))   
      else   
      cij(perm(1),perm(2)) = square(color_vector1,T1T2)
      cij(perm(2),perm(1)) = cij(perm(1),perm(2))   
      end if
      res(:)=0.0_ki   
      res(1) = cij(1,2)   
   end subroutine OLP_color_correlated_lo


   subroutine OLP_color_correlated(vecs,ampcc)
      use p0_gg_hhh_kinematics, only: init_event
      use p0_gg_hhh_dipoles, only: pi
      use config, only: nlo_prefactors
      use model
      implicit none
      real(ki), dimension(num_legs, 4), intent(in) :: vecs
      real(ki), dimension(num_legs*(num_legs-1)/2), intent(out) :: ampcc
      real(ki), dimension(num_legs*(num_legs-1)/2) :: ampcc_heli
      real(ki), dimension(num_legs*(num_legs-1)/2) :: ampcc_heli_tmp1, ampcc_heli_tmp2
      real(ki), dimension(num_legs, 4) :: pvecs
      integer, dimension(num_legs) :: perm
      complex(ki), dimension(numcs) :: color_vector_0, color_vector_1, color_vector_2
      complex(ki), dimension(numcs,-2:0) :: colorvec_0, colorvec_1, colorvec_2
      integer :: c
      logical :: my_ok
      real(ki) :: rational2, scale2
      real(ki) :: nlo_coupling
      ampcc(:) = 0.0_ki
      perm = (/1,2,3,4,5/)
   ! For loop induced diagrams the scale should not matter
      scale2 = 100.0_ki
      !---#[ reinitialize kinematics:
      pvecs(1,:) = vecs(1,:)
      pvecs(2,:) = vecs(2,:)
      pvecs(3,:) = vecs(3,:)
      pvecs(4,:) = vecs(4,:)
      pvecs(5,:) = vecs(5,:)
      perm = (/1,2,3,4,5/)
      call init_event(pvecs, -1, -1)
      !---#] reinitialize kinematics:
         select case (EFTcount)
         ! amplitude*_0 -> SM
         ! amplitude*_1 -> dim-6 coefficient (NP=1)
         ! amplitude*_2 -> dim-6 loop-suppressed coefficient (QL=1)
         ! => "without loopcounting" means that the loop-supressed vertices
         !    are included despite their suppression!
         case (0)
            ! sigma(SM X SM)
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            call OLP_color_correlated_lo(color_vector_0,perm,ampcc_heli_tmp1)
            ampcc_heli = ampcc_heli_tmp1
         case(1,2,3,4)
            ! Truncation options without loop-counting => cannot be defined unambiguously for loop-induced processes
            write(unit=*,fmt="(A74)") "EFTcount options 1, 2, 3 and 4 are not defined for loop-induced processes."
            write(unit=*,fmt="(A10,1x,I1,A44)") "You picked", EFTcount, ". Please choose 0, 11, 12, 13 or 14 instead."
            stop
         case(11)
            ! sigma(SM X SM) + sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call OLP_color_correlated_lo(color_vector_0,perm,ampcc_heli_tmp1)
            call OLP_color_correlated_lo(color_vector_0,perm,ampcc_heli_tmp2,color_vector_1+color_vector_2)
            ampcc_heli = ampcc_heli_tmp1 + ampcc_heli_tmp2
         case(12)
            ! sigma(SM + dim6 X SM + dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call OLP_color_correlated_lo(color_vector_0+color_vector_1+color_vector_2,perm,ampcc_heli_tmp1)
            ampcc_heli = ampcc_heli_tmp1
         case (13)
            ! sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call OLP_color_correlated_lo(color_vector_0,perm,ampcc_heli_tmp1,color_vector_1+color_vector_2)
            ampcc_heli = ampcc_heli_tmp1
         case(14)
            ! sigma(dim6 X dim6) with loopcounting
            do c=1,numcs
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call OLP_color_correlated_lo(color_vector_1+color_vector_2,perm,ampcc_heli_tmp1)
            ampcc_heli = ampcc_heli_tmp1
         end select
      ampcc(:) = ampcc(:) + ampcc_heli(:)
      !---#[ reinitialize kinematics:
      pvecs(1,:) = vecs(1,:)
      pvecs(2,:) = vecs(2,:)
      pvecs(3,:) = vecs(4,:)
      pvecs(4,:) = vecs(5,:)
      pvecs(5,:) = vecs(3,:)
      perm = (/1,2,4,5,3/)
      call init_event(pvecs, +1, -1)
      !---#] reinitialize kinematics:
         select case (EFTcount)
         ! amplitude*_0 -> SM
         ! amplitude*_1 -> dim-6 coefficient (NP=1)
         ! amplitude*_2 -> dim-6 loop-suppressed coefficient (QL=1)
         ! => "without loopcounting" means that the loop-supressed vertices
         !    are included despite their suppression!
         case (0)
            ! sigma(SM X SM)
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            call OLP_color_correlated_lo(color_vector_0,perm,ampcc_heli_tmp1)
            ampcc_heli = ampcc_heli_tmp1
         case(1,2,3,4)
            ! Truncation options without loop-counting => cannot be defined unambiguously for loop-induced processes
            write(unit=*,fmt="(A74)") "EFTcount options 1, 2, 3 and 4 are not defined for loop-induced processes."
            write(unit=*,fmt="(A10,1x,I1,A44)") "You picked", EFTcount, ". Please choose 0, 11, 12, 13 or 14 instead."
            stop
         case(11)
            ! sigma(SM X SM) + sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call OLP_color_correlated_lo(color_vector_0,perm,ampcc_heli_tmp1)
            call OLP_color_correlated_lo(color_vector_0,perm,ampcc_heli_tmp2,color_vector_1+color_vector_2)
            ampcc_heli = ampcc_heli_tmp1 + ampcc_heli_tmp2
         case(12)
            ! sigma(SM + dim6 X SM + dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call OLP_color_correlated_lo(color_vector_0+color_vector_1+color_vector_2,perm,ampcc_heli_tmp1)
            ampcc_heli = ampcc_heli_tmp1
         case (13)
            ! sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call OLP_color_correlated_lo(color_vector_0,perm,ampcc_heli_tmp1,color_vector_1+color_vector_2)
            ampcc_heli = ampcc_heli_tmp1
         case(14)
            ! sigma(dim6 X dim6) with loopcounting
            do c=1,numcs
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call OLP_color_correlated_lo(color_vector_1+color_vector_2,perm,ampcc_heli_tmp1)
            ampcc_heli = ampcc_heli_tmp1
         end select
      ampcc(:) = ampcc(:) + ampcc_heli(:)
      !---#[ reinitialize kinematics:
      pvecs(1,:) = vecs(1,:)
      pvecs(2,:) = vecs(2,:)
      pvecs(3,:) = vecs(4,:)
      pvecs(4,:) = vecs(5,:)
      pvecs(5,:) = vecs(3,:)
      perm = (/1,2,4,5,3/)
      call init_event(pvecs, -1, +1)
      !---#] reinitialize kinematics:
         select case (EFTcount)
         ! amplitude*_0 -> SM
         ! amplitude*_1 -> dim-6 coefficient (NP=1)
         ! amplitude*_2 -> dim-6 loop-suppressed coefficient (QL=1)
         ! => "without loopcounting" means that the loop-supressed vertices
         !    are included despite their suppression!
         case (0)
            ! sigma(SM X SM)
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            call OLP_color_correlated_lo(color_vector_0,perm,ampcc_heli_tmp1)
            ampcc_heli = ampcc_heli_tmp1
         case(1,2,3,4)
            ! Truncation options without loop-counting => cannot be defined unambiguously for loop-induced processes
            write(unit=*,fmt="(A74)") "EFTcount options 1, 2, 3 and 4 are not defined for loop-induced processes."
            write(unit=*,fmt="(A10,1x,I1,A44)") "You picked", EFTcount, ". Please choose 0, 11, 12, 13 or 14 instead."
            stop
         case(11)
            ! sigma(SM X SM) + sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call OLP_color_correlated_lo(color_vector_0,perm,ampcc_heli_tmp1)
            call OLP_color_correlated_lo(color_vector_0,perm,ampcc_heli_tmp2,color_vector_1+color_vector_2)
            ampcc_heli = ampcc_heli_tmp1 + ampcc_heli_tmp2
         case(12)
            ! sigma(SM + dim6 X SM + dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call OLP_color_correlated_lo(color_vector_0+color_vector_1+color_vector_2,perm,ampcc_heli_tmp1)
            ampcc_heli = ampcc_heli_tmp1
         case (13)
            ! sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call OLP_color_correlated_lo(color_vector_0,perm,ampcc_heli_tmp1,color_vector_1+color_vector_2)
            ampcc_heli = ampcc_heli_tmp1
         case(14)
            ! sigma(dim6 X dim6) with loopcounting
            do c=1,numcs
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call OLP_color_correlated_lo(color_vector_1+color_vector_2,perm,ampcc_heli_tmp1)
            ampcc_heli = ampcc_heli_tmp1
         end select
      ampcc(:) = ampcc(:) + ampcc_heli(:)
      !---#[ reinitialize kinematics:
      pvecs(1,:) = vecs(1,:)
      pvecs(2,:) = vecs(2,:)
      pvecs(3,:) = vecs(4,:)
      pvecs(4,:) = vecs(5,:)
      pvecs(5,:) = vecs(3,:)
      perm = (/1,2,4,5,3/)
      call init_event(pvecs, +1, +1)
      !---#] reinitialize kinematics:
         select case (EFTcount)
         ! amplitude*_0 -> SM
         ! amplitude*_1 -> dim-6 coefficient (NP=1)
         ! amplitude*_2 -> dim-6 loop-suppressed coefficient (QL=1)
         ! => "without loopcounting" means that the loop-supressed vertices
         !    are included despite their suppression!
         case (0)
            ! sigma(SM X SM)
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            call OLP_color_correlated_lo(color_vector_0,perm,ampcc_heli_tmp1)
            ampcc_heli = ampcc_heli_tmp1
         case(1,2,3,4)
            ! Truncation options without loop-counting => cannot be defined unambiguously for loop-induced processes
            write(unit=*,fmt="(A74)") "EFTcount options 1, 2, 3 and 4 are not defined for loop-induced processes."
            write(unit=*,fmt="(A10,1x,I1,A44)") "You picked", EFTcount, ". Please choose 0, 11, 12, 13 or 14 instead."
            stop
         case(11)
            ! sigma(SM X SM) + sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call OLP_color_correlated_lo(color_vector_0,perm,ampcc_heli_tmp1)
            call OLP_color_correlated_lo(color_vector_0,perm,ampcc_heli_tmp2,color_vector_1+color_vector_2)
            ampcc_heli = ampcc_heli_tmp1 + ampcc_heli_tmp2
         case(12)
            ! sigma(SM + dim6 X SM + dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call OLP_color_correlated_lo(color_vector_0+color_vector_1+color_vector_2,perm,ampcc_heli_tmp1)
            ampcc_heli = ampcc_heli_tmp1
         case (13)
            ! sigma(SM X dim6) with loopcounting
            do c=1,numcs
               colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_0 = colorvec_0(:,0)
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call OLP_color_correlated_lo(color_vector_0,perm,ampcc_heli_tmp1,color_vector_1+color_vector_2)
            ampcc_heli = ampcc_heli_tmp1
         case(14)
            ! sigma(dim6 X dim6) with loopcounting
            do c=1,numcs
               colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
            end do
            color_vector_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            color_vector_2 = amplitude0l0_2()*8._ki*pi*pi
            call OLP_color_correlated_lo(color_vector_1+color_vector_2,perm,ampcc_heli_tmp1)
            ampcc_heli = ampcc_heli_tmp1
         end select
      ampcc(:) = ampcc(:) + ampcc_heli(:)
  
      if (include_helicity_avg_factor) then
         ampcc = ampcc / real(in_helicities, ki)
      end if
      if (include_color_avg_factor) then
         ampcc = ampcc / incolors
      end if
      if (include_symmetry_factor) then
         ampcc = ampcc / real(symmetry_factor, ki)
      end if


      if(corrections_are_qcd) then
         nlo_coupling = mdlG*mdlG
      else
         nlo_coupling = mdlee*mdlee
      end if

      select case(nlo_prefactors)
      case(0)
         ! The result is already in its desired form
      case(1)
         ! loop-induced
         ampcc = ampcc * nlo_coupling * nlo_coupling
      case(2)
         ! loop-induced
         ampcc = ampcc * (nlo_coupling / 8.0_ki / pi / pi)**2
      end select

   end subroutine OLP_color_correlated
   !---#] color correlated ME :


   !---#[ spin correlated ME :

   subroutine spin_correlated_lo2(vecs, bornsc)
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_dipoles, only: pi
      use config, only: nlo_prefactors
      use model
      implicit none
      real(ki), dimension(num_legs, 4), intent(in) :: vecs
      real(ki), dimension(num_legs,4,4) :: bornsc
      real(ki), dimension(num_legs, 4) :: pvecs
      complex(ki), dimension(4,4) :: tens
      complex(ki) :: pp, pm, mp, mm
      complex(ki), dimension(numcs) :: heli_amp0_0, heli_amp0_1, heli_amp0_2
      complex(ki), dimension(numcs) :: heli_amp1_0, heli_amp1_1, heli_amp1_2
      complex(ki), dimension(numcs) :: heli_amp2_0, heli_amp2_1, heli_amp2_2
      complex(ki), dimension(numcs) :: heli_amp3_0, heli_amp3_1, heli_amp3_2
      complex(ki), dimension(4) :: eps1
      complex(ki), dimension(4) :: eps2
      complex(ki), dimension(numcs,-2:0) :: colorvec_0, colorvec_1, colorvec_2
      integer :: c
      logical :: my_ok
      real(ki) :: rational2, scale2
      real(ki) :: nlo_coupling


      bornsc(:,:,:) = 0.0_ki! For loop induced diagrams the scale should not matter
      scale2 = 100.0_ki

      !---#[ Initialize helicity amplitudes :
      !---#[ reinitialize kinematics:
      pvecs(1,:) = vecs(1,:)
      pvecs(2,:) = vecs(2,:)
      pvecs(3,:) = vecs(3,:)
      pvecs(4,:) = vecs(4,:)
      pvecs(5,:) = vecs(5,:)
      call init_event(pvecs, -1, -1)
      !---#] reinitialize kinematics:
         do c=1,numcs
            colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
            colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
         end do
         heli_amp0_0 = colorvec_0(:,0)
         heli_amp0_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            heli_amp0_2 = amplitude0l0_2()*8._ki*pi*pi
      !---#[ reinitialize kinematics:
      pvecs(1,:) = vecs(1,:)
      pvecs(2,:) = vecs(2,:)
      pvecs(3,:) = vecs(4,:)
      pvecs(4,:) = vecs(5,:)
      pvecs(5,:) = vecs(3,:)
      call init_event(pvecs, +1, -1)
      !---#] reinitialize kinematics:
         do c=1,numcs
            colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
            colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
         end do
         heli_amp1_0 = colorvec_0(:,0)
         heli_amp1_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            heli_amp1_2 = amplitude0l0_2()*8._ki*pi*pi
      !---#[ reinitialize kinematics:
      pvecs(1,:) = vecs(1,:)
      pvecs(2,:) = vecs(2,:)
      pvecs(3,:) = vecs(4,:)
      pvecs(4,:) = vecs(5,:)
      pvecs(5,:) = vecs(3,:)
      call init_event(pvecs, -1, +1)
      !---#] reinitialize kinematics:
         do c=1,numcs
            colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
            colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
         end do
         heli_amp2_0 = colorvec_0(:,0)
         heli_amp2_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            heli_amp2_2 = amplitude0l0_2()*8._ki*pi*pi
      !---#[ reinitialize kinematics:
      pvecs(1,:) = vecs(1,:)
      pvecs(2,:) = vecs(2,:)
      pvecs(3,:) = vecs(4,:)
      pvecs(4,:) = vecs(5,:)
      pvecs(5,:) = vecs(3,:)
      call init_event(pvecs, +1, +1)
      !---#] reinitialize kinematics:
         do c=1,numcs
            colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
            colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
         end do
         heli_amp3_0 = colorvec_0(:,0)
         heli_amp3_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            heli_amp3_2 = amplitude0l0_2()*8._ki*pi*pi
      !---#] Initialize helicity amplitudes :
      !---#[ Initialize polarization vectors :
      eps1 = spvak2k1/Spaa(k2,k1)/sqrt2
      eps2 = spvak1k2/Spaa(k1,k2)/sqrt2
      !---#] Initialize polarization vectors :
      ! Note: By omitting the imaginary parts we lose a term:
      !   Imag(B_j(mu,nu)) = i_ * e_(k_j, mu, q_j, nu) * |Born|^2
      ! where q_j is the reference momentum chosen for the paticle
      ! of momentum k_j. This term should, however not be phenomenologically
      ! relevant.
      !---#[ particle 1 :
      select case (EFTcount)
      ! amplitude*_0 -> SM
      ! amplitude*_1 -> dim-6 coefficient (NP=1)
      ! amplitude*_2 -> dim-6 loop-suppressed coefficient (QL=1)
      ! => "without loopcounting" means that the loop-supressed vertices
      !    are included despite their suppression!
      case (0)
         ! sigma(SM X SM)
         pp  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp1_0,heli_amp1_0) &
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp3_0)
         pm  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp1_0,heli_amp0_0) &
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp2_0)
         mp  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp1_0) &
         &          + square_0l_0l_sc(heli_amp2_0,heli_amp3_0)
         mm  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp0_0) &
         &          + square_0l_0l_sc(heli_amp2_0,heli_amp2_0)
      case(1,2,3,4)
            ! Truncation options without loop-counting => cannot be defined unambiguously for loop-induced processes
            write(unit=*,fmt="(A74)") "EFTcount options 1, 2, 3 and 4 are not defined for loop-induced processes."
            write(unit=*,fmt="(A10,1x,I1,A44)") "You picked", EFTcount, ". Please choose 0, 11, 12, 13 or 14 instead."
            stop
      case (11)
         ! sigma(SM X SM) + sigma(SM X dim6) with loopcounting
         ! Note: for loop-induced heli_amp_0 & heli_amp_1 = 1-loop amps, heli_amp_2 = tree (see above)
         pp  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp1_0,heli_amp1_0)&
              &          + square_0l_0l_sc(heli_amp1_0,heli_amp1_1+heli_amp1_2)&
              &          + square_0l_0l_sc(heli_amp1_1+heli_amp1_2,heli_amp1_0) &
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp3_0)&
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp3_1+heli_amp3_2)&
              &          + square_0l_0l_sc(heli_amp3_1+heli_amp3_2,heli_amp3_0)
         pm  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp1_0,heli_amp0_0)&
              &          + square_0l_0l_sc(heli_amp1_0,heli_amp0_1+heli_amp0_2)&
              &          + square_0l_0l_sc(heli_amp1_1+heli_amp1_2,heli_amp0_0) &
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp2_0)&
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp2_1+heli_amp2_2)&
              &          + square_0l_0l_sc(heli_amp3_1+heli_amp3_2,heli_amp2_0)
         mp  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp1_0)&
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp1_1+heli_amp1_2)&
         &          + square_0l_0l_sc(heli_amp0_1+heli_amp0_2,heli_amp1_0) &
         &          + square_0l_0l_sc(heli_amp2_0,heli_amp3_0)&
         &          + square_0l_0l_sc(heli_amp2_0,heli_amp3_1+heli_amp3_2)&
         &          + square_0l_0l_sc(heli_amp2_1+heli_amp2_2,heli_amp3_0)
         mm  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp0_0)&
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp0_1+heli_amp0_2)&
         &          + square_0l_0l_sc(heli_amp0_1+heli_amp0_2,heli_amp0_0) &
         &          + square_0l_0l_sc(heli_amp2_0,heli_amp2_0)&
         &          + square_0l_0l_sc(heli_amp2_0,heli_amp2_1+heli_amp2_2)&
         &          + square_0l_0l_sc(heli_amp2_1+heli_amp2_2,heli_amp2_0)
      case (12)
         ! sigma(SM + dim6 X SM + dim6) with loopcounting
         ! Note: for loop-induced heli_amp_0 & heli_amp_1 = 1-loop amps, heli_amp_2 = tree (see above)
         pp  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp1_0+heli_amp1_1+heli_amp1_2,&
              &                            heli_amp1_0+heli_amp1_1+heli_amp1_2) &
              &          + square_0l_0l_sc(heli_amp3_0+heli_amp3_1+heli_amp3_2,&
              &                            heli_amp3_0+heli_amp3_1+heli_amp3_2)
         pm  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp1_0+heli_amp1_1+heli_amp1_2,&
         &                            heli_amp0_0+heli_amp0_1+heli_amp0_2) &
         &          + square_0l_0l_sc(heli_amp3_0+heli_amp3_1+heli_amp3_2,&
         &                            heli_amp2_0+heli_amp2_1+heli_amp2_2)
         mp  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0+heli_amp0_1+heli_amp0_2,&
         &                            heli_amp1_0+heli_amp1_1+heli_amp1_2) &
         &          + square_0l_0l_sc(heli_amp2_0+heli_amp2_1+heli_amp2_2,&
         &                            heli_amp3_0+heli_amp3_1+heli_amp3_2)
         mm  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0+heli_amp0_1+heli_amp0_2,&
         &                            heli_amp0_0+heli_amp0_1+heli_amp0_2) &
         &          + square_0l_0l_sc(heli_amp2_0+heli_amp2_1+heli_amp2_2,&
         &                            heli_amp2_0+heli_amp2_1+heli_amp2_2)
      case (13)
         ! sigma(SM X dim6) with loopcounting
         ! Note: for loop-induced heli_amp_0 & heli_amp_1 = 1-loop amps, heli_amp_2 = tree (see above)
         pp  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp1_0,heli_amp1_1+heli_amp1_2)&
              &          + square_0l_0l_sc(heli_amp1_1+heli_amp1_2,heli_amp1_0) &
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp3_1+heli_amp3_2)&
              &          + square_0l_0l_sc(heli_amp3_1+heli_amp3_2,heli_amp3_0)
         pm  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp1_0,heli_amp0_1+heli_amp0_2)&
              &          + square_0l_0l_sc(heli_amp1_1+heli_amp1_2,heli_amp0_0) &
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp2_1+heli_amp2_2)&
              &          + square_0l_0l_sc(heli_amp3_1+heli_amp3_2,heli_amp2_0)
         mp  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp1_1+heli_amp1_2)&
         &          + square_0l_0l_sc(heli_amp0_1+heli_amp0_2,heli_amp1_0) &
         &          + square_0l_0l_sc(heli_amp2_0,heli_amp3_1+heli_amp3_2)&
         &          + square_0l_0l_sc(heli_amp2_1+heli_amp2_2,heli_amp3_0)
         mm  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp0_1+heli_amp0_2)&
         &          + square_0l_0l_sc(heli_amp0_1+heli_amp0_2,heli_amp0_0) &
         &          + square_0l_0l_sc(heli_amp2_0,heli_amp2_1+heli_amp2_2)&
         &          + square_0l_0l_sc(heli_amp2_1+heli_amp2_2,heli_amp2_0)
      case (14)
         ! sigma(dim6 X dim6) with loopcounting
         ! Note: for loop-induced heli_amp_0 & heli_amp_1 = 1-loop amps, heli_amp_2 = tree (see above)
         pp  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp1_1+heli_amp1_2,&
              &                            heli_amp1_1+heli_amp1_2) &
              &          + square_0l_0l_sc(heli_amp3_1+heli_amp3_2,&
              &                            heli_amp3_1+heli_amp3_2)
         pm  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp1_1+heli_amp1_2,&
         &                            heli_amp0_1+heli_amp0_2) &
         &          + square_0l_0l_sc(heli_amp3_1+heli_amp3_2,&
         &                            heli_amp2_1+heli_amp2_2)
         mp  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_1+heli_amp0_2,&
         &                            heli_amp1_1+heli_amp1_2) &
         &          + square_0l_0l_sc(heli_amp2_1+heli_amp2_2,&
         &                            heli_amp3_1+heli_amp3_2)
         mm  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_1+heli_amp0_2,&
         &                            heli_amp0_1+heli_amp0_2) &
         &          + square_0l_0l_sc(heli_amp2_1+heli_amp2_2,&
         &                            heli_amp2_1+heli_amp2_2)
      end select

      
      call construct_polarization_tensor(conjg(eps1),eps1,tens)
      bornsc(1,:,:) = bornsc(1,:,:) + real(tens(:,:) * pp, ki)
      call construct_polarization_tensor(conjg(eps1),conjg(eps1),tens)
      bornsc(1,:,:) = bornsc(1,:,:) + real(tens(:,:) * pm, ki)
      call construct_polarization_tensor(eps1,eps1,tens)
      bornsc(1,:,:) = bornsc(1,:,:) + real(tens(:,:) * mp, ki)
      call construct_polarization_tensor(eps1,conjg(eps1),tens)
      bornsc(1,:,:) = bornsc(1,:,:) + real(tens(:,:) * mm, ki)
      
      !---#] particle 1 :
      !---#[ particle 2 :
      select case (EFTcount)
      ! amplitude*_0 -> SM
      ! amplitude*_1 -> dim-6 coefficient (NP=1)
      ! amplitude*_2 -> dim-6 loop-suppressed coefficient (QL=1)
      ! => "without loopcounting" means that the loop-supressed vertices
      !    are included despite their suppression!
      case (0)
         ! sigma(SM X SM)
         pp  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp2_0,heli_amp2_0) &
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp3_0)
         pm  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp2_0,heli_amp0_0) &
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp1_0)
         mp  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp2_0) &
         &          + square_0l_0l_sc(heli_amp1_0,heli_amp3_0)
         mm  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp0_0) &
         &          + square_0l_0l_sc(heli_amp1_0,heli_amp1_0)
      case(1,2,3,4)
            ! Truncation options without loop-counting => cannot be defined unambiguously for loop-induced processes
            write(unit=*,fmt="(A74)") "EFTcount options 1, 2, 3 and 4 are not defined for loop-induced processes."
            write(unit=*,fmt="(A10,1x,I1,A44)") "You picked", EFTcount, ". Please choose 0, 11, 12, 13 or 14 instead."
            stop
      case (11)
         ! sigma(SM X SM) + sigma(SM X dim6) with loopcounting
         ! Note: for loop-induced heli_amp_0 & heli_amp_1 = 1-loop amps, heli_amp_2 = tree (see above)
         pp  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp2_0,heli_amp2_0)&
              &          + square_0l_0l_sc(heli_amp2_0,heli_amp2_1+heli_amp2_2)&
              &          + square_0l_0l_sc(heli_amp2_1+heli_amp2_2,heli_amp2_0) &
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp3_0)&
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp3_1+heli_amp3_2)&
              &          + square_0l_0l_sc(heli_amp3_1+heli_amp3_2,heli_amp3_0)
         pm  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp2_0,heli_amp0_0)&
              &          + square_0l_0l_sc(heli_amp2_0,heli_amp0_1+heli_amp0_2)&
              &          + square_0l_0l_sc(heli_amp2_1+heli_amp2_2,heli_amp0_0) &
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp1_0)&
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp1_1+heli_amp1_2)&
              &          + square_0l_0l_sc(heli_amp3_1+heli_amp3_2,heli_amp1_0)
         mp  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp2_0)&
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp2_1+heli_amp2_2)&
         &          + square_0l_0l_sc(heli_amp0_1+heli_amp0_2,heli_amp2_0) &
         &          + square_0l_0l_sc(heli_amp1_0,heli_amp3_0)&
         &          + square_0l_0l_sc(heli_amp1_0,heli_amp3_1+heli_amp3_2)&
         &          + square_0l_0l_sc(heli_amp1_1+heli_amp1_2,heli_amp3_0)
         mm  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp0_0)&
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp0_1+heli_amp0_2)&
         &          + square_0l_0l_sc(heli_amp0_1+heli_amp0_2,heli_amp0_0) &
         &          + square_0l_0l_sc(heli_amp1_0,heli_amp1_0)&
         &          + square_0l_0l_sc(heli_amp1_0,heli_amp1_1+heli_amp1_2)&
         &          + square_0l_0l_sc(heli_amp1_1+heli_amp1_2,heli_amp1_0)
      case (12)
         ! sigma(SM + dim6 X SM + dim6) with loopcounting
         ! Note: for loop-induced heli_amp_0 & heli_amp_1 = 1-loop amps, heli_amp_2 = tree (see above)
         pp  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp2_0+heli_amp2_1+heli_amp2_2,&
              &                            heli_amp2_0+heli_amp2_1+heli_amp2_2) &
              &          + square_0l_0l_sc(heli_amp3_0+heli_amp3_1+heli_amp3_2,&
              &                            heli_amp3_0+heli_amp3_1+heli_amp3_2)
         pm  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp2_0+heli_amp2_1+heli_amp2_2,&
         &                            heli_amp0_0+heli_amp0_1+heli_amp0_2) &
         &          + square_0l_0l_sc(heli_amp3_0+heli_amp3_1+heli_amp3_2,&
         &                            heli_amp1_0+heli_amp1_1+heli_amp1_2)
         mp  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0+heli_amp0_1+heli_amp0_2,&
         &                            heli_amp2_0+heli_amp2_1+heli_amp2_2) &
         &          + square_0l_0l_sc(heli_amp1_0+heli_amp1_1+heli_amp1_2,&
         &                            heli_amp3_0+heli_amp3_1+heli_amp3_2)
         mm  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0+heli_amp0_1+heli_amp0_2,&
         &                            heli_amp0_0+heli_amp0_1+heli_amp0_2) &
         &          + square_0l_0l_sc(heli_amp1_0+heli_amp1_1+heli_amp1_2,&
         &                            heli_amp1_0+heli_amp1_1+heli_amp1_2)
      case (13)
         ! sigma(SM X dim6) with loopcounting
         ! Note: for loop-induced heli_amp_0 & heli_amp_1 = 1-loop amps, heli_amp_2 = tree (see above)
         pp  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp2_0,heli_amp2_1+heli_amp2_2)&
              &          + square_0l_0l_sc(heli_amp2_1+heli_amp2_2,heli_amp2_0) &
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp3_1+heli_amp3_2)&
              &          + square_0l_0l_sc(heli_amp3_1+heli_amp3_2,heli_amp3_0)
         pm  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp2_0,heli_amp0_1+heli_amp0_2)&
              &          + square_0l_0l_sc(heli_amp2_1+heli_amp2_2,heli_amp0_0) &
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp1_1+heli_amp1_2)&
              &          + square_0l_0l_sc(heli_amp3_1+heli_amp3_2,heli_amp1_0)
         mp  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp2_1+heli_amp2_2)&
         &          + square_0l_0l_sc(heli_amp0_1+heli_amp0_2,heli_amp2_0) &
         &          + square_0l_0l_sc(heli_amp1_0,heli_amp3_1+heli_amp3_2)&
         &          + square_0l_0l_sc(heli_amp1_1+heli_amp1_2,heli_amp3_0)
         mm  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp0_1+heli_amp0_2)&
         &          + square_0l_0l_sc(heli_amp0_1+heli_amp0_2,heli_amp0_0) &
         &          + square_0l_0l_sc(heli_amp1_0,heli_amp1_1+heli_amp1_2)&
         &          + square_0l_0l_sc(heli_amp1_1+heli_amp1_2,heli_amp1_0)
      case (14)
         ! sigma(dim6 X dim6) with loopcounting
         ! Note: for loop-induced heli_amp_0 & heli_amp_1 = 1-loop amps, heli_amp_2 = tree (see above)
         pp  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp2_1+heli_amp2_2,&
              &                            heli_amp2_1+heli_amp2_2) &
              &          + square_0l_0l_sc(heli_amp3_1+heli_amp3_2,&
              &                            heli_amp3_1+heli_amp3_2)
         pm  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp2_1+heli_amp2_2,&
         &                            heli_amp0_1+heli_amp0_2) &
         &          + square_0l_0l_sc(heli_amp3_1+heli_amp3_2,&
         &                            heli_amp1_1+heli_amp1_2)
         mp  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_1+heli_amp0_2,&
         &                            heli_amp2_1+heli_amp2_2) &
         &          + square_0l_0l_sc(heli_amp1_1+heli_amp1_2,&
         &                            heli_amp3_1+heli_amp3_2)
         mm  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_1+heli_amp0_2,&
         &                            heli_amp0_1+heli_amp0_2) &
         &          + square_0l_0l_sc(heli_amp1_1+heli_amp1_2,&
         &                            heli_amp1_1+heli_amp1_2)
      end select

      
      call construct_polarization_tensor(conjg(eps2),eps2,tens)
      bornsc(2,:,:) = bornsc(2,:,:) + real(tens(:,:) * pp, ki)
      call construct_polarization_tensor(conjg(eps2),conjg(eps2),tens)
      bornsc(2,:,:) = bornsc(2,:,:) + real(tens(:,:) * pm, ki)
      call construct_polarization_tensor(eps2,eps2,tens)
      bornsc(2,:,:) = bornsc(2,:,:) + real(tens(:,:) * mp, ki)
      call construct_polarization_tensor(eps2,conjg(eps2),tens)
      bornsc(2,:,:) = bornsc(2,:,:) + real(tens(:,:) * mm, ki)
      
      !---#] particle 2 :

      
      if (include_helicity_avg_factor) then
         bornsc = bornsc / real(in_helicities, ki)
      end if
      if (include_color_avg_factor) then
         bornsc = bornsc / incolors
      end if
      if (include_symmetry_factor) then
         bornsc = bornsc / real(symmetry_factor, ki)
      end if

      
      if(corrections_are_qcd) then
         nlo_coupling = mdlG*mdlG
      else
         nlo_coupling = mdlee*mdlee
      end if

      select case(nlo_prefactors)
      case(0)
         ! The result is already in its desired form
      case(1)
         ! loop-induced
         bornsc = bornsc * nlo_coupling * nlo_coupling
      case(2)
         ! loop-induced
         bornsc = bornsc * (nlo_coupling / 8.0_ki / pi / pi)**2
      end select

   end subroutine spin_correlated_lo2

   subroutine spin_correlated_lo2_whizard(vecs, bornsc)
     ! This is a version of the original spin_correlated_lo2, but using
     ! the OpenLoops (HELAS) convention for the polarization vectors.
     ! This is required by Whizard.
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_dipoles, only: pi
      use config, only: nlo_prefactors
      use model
      implicit none
      real(ki), dimension(num_legs, 4), intent(in) :: vecs
      real(ki), dimension(num_legs,4,4) :: bornsc
      real(ki), dimension(num_legs, 4) :: pvecs
      complex(ki), dimension(4,4) :: tens
      complex(ki) :: pp, pm, mp, mm
      complex(ki), dimension(numcs) :: heli_amp0_0, heli_amp0_1, heli_amp0_2
      complex(ki), dimension(numcs) :: heli_amp1_0, heli_amp1_1, heli_amp1_2
      complex(ki), dimension(numcs) :: heli_amp2_0, heli_amp2_1, heli_amp2_2
      complex(ki), dimension(numcs) :: heli_amp3_0, heli_amp3_1, heli_amp3_2
      complex(ki), dimension(4) :: eps1, epsp1, epsm1
      complex(ki) :: phasefac1
      complex(ki), dimension(4) :: eps2, epsp2, epsm2
      complex(ki) :: phasefac2
      complex(ki), dimension(numcs,-2:0) :: colorvec_0, colorvec_1, colorvec_2
      integer :: c
      logical :: my_ok
      real(ki) :: rational2, scale2
      real(ki) :: nlo_coupling


      bornsc(:,:,:) = 0.0_ki! For loop induced diagrams the scale should not matter
      scale2 = 100.0_ki

      !---#[ Initialize helicity amplitudes :
      !---#[ reinitialize kinematics:
      pvecs(1,:) = vecs(1,:)
      pvecs(2,:) = vecs(2,:)
      pvecs(3,:) = vecs(3,:)
      pvecs(4,:) = vecs(4,:)
      pvecs(5,:) = vecs(5,:)
      call init_event(pvecs, -1, -1)
      !---#] reinitialize kinematics:
         do c=1,numcs
            colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
            colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
         end do
         heli_amp0_0 = colorvec_0(:,0)
         heli_amp0_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            heli_amp0_2 = amplitude0l0_2()*8._ki*pi*pi
      !---#[ reinitialize kinematics:
      pvecs(1,:) = vecs(1,:)
      pvecs(2,:) = vecs(2,:)
      pvecs(3,:) = vecs(4,:)
      pvecs(4,:) = vecs(5,:)
      pvecs(5,:) = vecs(3,:)
      call init_event(pvecs, +1, -1)
      !---#] reinitialize kinematics:
         do c=1,numcs
            colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
            colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
         end do
         heli_amp1_0 = colorvec_0(:,0)
         heli_amp1_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            heli_amp1_2 = amplitude0l0_2()*8._ki*pi*pi
      !---#[ reinitialize kinematics:
      pvecs(1,:) = vecs(1,:)
      pvecs(2,:) = vecs(2,:)
      pvecs(3,:) = vecs(4,:)
      pvecs(4,:) = vecs(5,:)
      pvecs(5,:) = vecs(3,:)
      call init_event(pvecs, -1, +1)
      !---#] reinitialize kinematics:
         do c=1,numcs
            colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
            colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
         end do
         heli_amp2_0 = colorvec_0(:,0)
         heli_amp2_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            heli_amp2_2 = amplitude0l0_2()*8._ki*pi*pi
      !---#[ reinitialize kinematics:
      pvecs(1,:) = vecs(1,:)
      pvecs(2,:) = vecs(2,:)
      pvecs(3,:) = vecs(4,:)
      pvecs(4,:) = vecs(5,:)
      pvecs(5,:) = vecs(3,:)
      call init_event(pvecs, +1, +1)
      !---#] reinitialize kinematics:
         do c=1,numcs
            colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
            colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
         end do
         heli_amp3_0 = colorvec_0(:,0)
         heli_amp3_1 = colorvec_1(:,0)
            ! contributions of tree diagrams with loop-order vertex
            heli_amp3_2 = amplitude0l0_2()*8._ki*pi*pi
      !---#] Initialize helicity amplitudes :
      !---#[ Initialize polarization vectors :
      ! Initializing the polarization vectors according to the OpenLoops
      ! convention as used by Whizard. Calculating the relative phasefactor
      ! accounting for the different conventions used for the helicity amplitudes.
      eps1 = spvak2k1/Spaa(k2,k1)/sqrt2
      call eps_MG(k1, 0.0_ki, -1, epsm1)
      call eps_MG(k1, 0.0_ki, 1, epsp1)
      phasefac1 = (eps1(2)-vecs(1,2)/vecs(1,1)*eps1(1))/epsm1(2)
      phasefac1 = -phasefac1**2
      eps2 = spvak1k2/Spaa(k1,k2)/sqrt2
      call eps_MG(k2, 0.0_ki, -1, epsm2)
      call eps_MG(k2, 0.0_ki, 1, epsp2)
      phasefac2 = (eps2(2)-vecs(2,2)/vecs(2,1)*eps2(1))/epsm2(2)
      phasefac2 = -phasefac2**2
      !---#] Initialize polarization vectors :
      ! Note: By omitting the imaginary parts we lose a term:
      !   Imag(B_j(mu,nu)) = i_ * e_(k_j, mu, q_j, nu) * |Born|^2
      ! where q_j is the reference momentum chosen for the paticle
      ! of momentum k_j. This term should, however not be phenomenologically
      ! relevant.
      !---#[ particle 1 :
      select case (EFTcount)
      ! amplitude*_0 -> SM
      ! amplitude*_1 -> dim-6 coefficient (NP=1)
      ! amplitude*_2 -> dim-6 loop-suppressed coefficient (QL=1)
      ! => "without loopcounting" means that the loop-supressed vertices
      !    are included despite their suppression!
      case (0)
         ! sigma(SM X SM)
         pp  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp1_0,heli_amp1_0) &
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp3_0)
         pm  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp1_0,heli_amp0_0) &
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp2_0)
         mp  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp1_0) &
         &          + square_0l_0l_sc(heli_amp2_0,heli_amp3_0)
         mm  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp0_0) &
         &          + square_0l_0l_sc(heli_amp2_0,heli_amp2_0)
      case(1,2,3,4)
            ! Truncation options without loop-counting => cannot be defined unambiguously for loop-induced processes
            write(unit=*,fmt="(A74)") "EFTcount options 1, 2, 3 and 4 are not defined for loop-induced processes."
            write(unit=*,fmt="(A10,1x,I1,A44)") "You picked", EFTcount, ". Please choose 0, 11, 12, 13 or 14 instead."
            stop
      case (11)
         ! sigma(SM X SM) + sigma(SM X dim6) with loopcounting
         ! Note: for loop-induced heli_amp_0 & heli_amp_1 = 1-loop amps, heli_amp_2 = tree (see above)
         pp  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp1_0,heli_amp1_0)&
              &          + square_0l_0l_sc(heli_amp1_0,heli_amp1_1+heli_amp1_2)&
              &          + square_0l_0l_sc(heli_amp1_1+heli_amp1_2,heli_amp1_0) &
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp3_0)&
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp3_1+heli_amp3_2)&
              &          + square_0l_0l_sc(heli_amp3_1+heli_amp3_2,heli_amp3_0)
         pm  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp1_0,heli_amp0_0)&
              &          + square_0l_0l_sc(heli_amp1_0,heli_amp0_1+heli_amp0_2)&
              &          + square_0l_0l_sc(heli_amp1_1+heli_amp1_2,heli_amp0_0) &
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp2_0)&
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp2_1+heli_amp2_2)&
              &          + square_0l_0l_sc(heli_amp3_1+heli_amp3_2,heli_amp2_0)
         mp  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp1_0)&
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp1_1+heli_amp1_2)&
         &          + square_0l_0l_sc(heli_amp0_1+heli_amp0_2,heli_amp1_0) &
         &          + square_0l_0l_sc(heli_amp2_0,heli_amp3_0)&
         &          + square_0l_0l_sc(heli_amp2_0,heli_amp3_1+heli_amp3_2)&
         &          + square_0l_0l_sc(heli_amp2_1+heli_amp2_2,heli_amp3_0)
         mm  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp0_0)&
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp0_1+heli_amp0_2)&
         &          + square_0l_0l_sc(heli_amp0_1+heli_amp0_2,heli_amp0_0) &
         &          + square_0l_0l_sc(heli_amp2_0,heli_amp2_0)&
         &          + square_0l_0l_sc(heli_amp2_0,heli_amp2_1+heli_amp2_2)&
         &          + square_0l_0l_sc(heli_amp2_1+heli_amp2_2,heli_amp2_0)
      case (12)
         ! sigma(SM + dim6 X SM + dim6) with loopcounting
         ! Note: for loop-induced heli_amp_0 & heli_amp_1 = 1-loop amps, heli_amp_2 = tree (see above)
         pp  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp1_0+heli_amp1_1+heli_amp1_2,&
              &                            heli_amp1_0+heli_amp1_1+heli_amp1_2) &
              &          + square_0l_0l_sc(heli_amp3_0+heli_amp3_1+heli_amp3_2,&
              &                            heli_amp3_0+heli_amp3_1+heli_amp3_2)
         pm  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp1_0+heli_amp1_1+heli_amp1_2,&
         &                            heli_amp0_0+heli_amp0_1+heli_amp0_2) &
         &          + square_0l_0l_sc(heli_amp3_0+heli_amp3_1+heli_amp3_2,&
         &                            heli_amp2_0+heli_amp2_1+heli_amp2_2)
         mp  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0+heli_amp0_1+heli_amp0_2,&
         &                            heli_amp1_0+heli_amp1_1+heli_amp1_2) &
         &          + square_0l_0l_sc(heli_amp2_0+heli_amp2_1+heli_amp2_2,&
         &                            heli_amp3_0+heli_amp3_1+heli_amp3_2)
         mm  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0+heli_amp0_1+heli_amp0_2,&
         &                            heli_amp0_0+heli_amp0_1+heli_amp0_2) &
         &          + square_0l_0l_sc(heli_amp2_0+heli_amp2_1+heli_amp2_2,&
         &                            heli_amp2_0+heli_amp2_1+heli_amp2_2)
      case (13)
         ! sigma(SM X dim6) with loopcounting
         ! Note: for loop-induced heli_amp_0 & heli_amp_1 = 1-loop amps, heli_amp_2 = tree (see above)
         pp  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp1_0,heli_amp1_1+heli_amp1_2)&
              &          + square_0l_0l_sc(heli_amp1_1+heli_amp1_2,heli_amp1_0) &
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp3_1+heli_amp3_2)&
              &          + square_0l_0l_sc(heli_amp3_1+heli_amp3_2,heli_amp3_0)
         pm  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp1_0,heli_amp0_1+heli_amp0_2)&
              &          + square_0l_0l_sc(heli_amp1_1+heli_amp1_2,heli_amp0_0) &
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp2_1+heli_amp2_2)&
              &          + square_0l_0l_sc(heli_amp3_1+heli_amp3_2,heli_amp2_0)
         mp  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp1_1+heli_amp1_2)&
         &          + square_0l_0l_sc(heli_amp0_1+heli_amp0_2,heli_amp1_0) &
         &          + square_0l_0l_sc(heli_amp2_0,heli_amp3_1+heli_amp3_2)&
         &          + square_0l_0l_sc(heli_amp2_1+heli_amp2_2,heli_amp3_0)
         mm  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp0_1+heli_amp0_2)&
         &          + square_0l_0l_sc(heli_amp0_1+heli_amp0_2,heli_amp0_0) &
         &          + square_0l_0l_sc(heli_amp2_0,heli_amp2_1+heli_amp2_2)&
         &          + square_0l_0l_sc(heli_amp2_1+heli_amp2_2,heli_amp2_0)
      case (14)
         ! sigma(dim6 X dim6) with loopcounting
         ! Note: for loop-induced heli_amp_0 & heli_amp_1 = 1-loop amps, heli_amp_2 = tree (see above)
         pp  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp1_1+heli_amp1_2,&
              &                            heli_amp1_1+heli_amp1_2) &
              &          + square_0l_0l_sc(heli_amp3_1+heli_amp3_2,&
              &                            heli_amp3_1+heli_amp3_2)
         pm  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp1_1+heli_amp1_2,&
         &                            heli_amp0_1+heli_amp0_2) &
         &          + square_0l_0l_sc(heli_amp3_1+heli_amp3_2,&
         &                            heli_amp2_1+heli_amp2_2)
         mp  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_1+heli_amp0_2,&
         &                            heli_amp1_1+heli_amp1_2) &
         &          + square_0l_0l_sc(heli_amp2_1+heli_amp2_2,&
         &                            heli_amp3_1+heli_amp3_2)
         mm  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_1+heli_amp0_2,&
         &                            heli_amp0_1+heli_amp0_2) &
         &          + square_0l_0l_sc(heli_amp2_1+heli_amp2_2,&
         &                            heli_amp2_1+heli_amp2_2)
      end select

      
      pm = phasefac1*pm
      mp = conjg(phasefac1)*mp

      call construct_polarization_tensor(conjg(epsp1),epsp1,tens)
      bornsc(1,:,:) = bornsc(1,:,:) + real(tens(:,:) * pp, ki)
      call construct_polarization_tensor(conjg(epsp1),epsm1,tens)
      bornsc(1,:,:) = bornsc(1,:,:) + real(tens(:,:) * pm, ki)
      call construct_polarization_tensor(conjg(epsm1),epsp1,tens)
      bornsc(1,:,:) = bornsc(1,:,:) + real(tens(:,:) * mp, ki)
      call construct_polarization_tensor(conjg(epsm1),epsm1,tens)
      bornsc(1,:,:) = bornsc(1,:,:) + real(tens(:,:) * mm, ki)
      !---#] particle 1 :
      !---#[ particle 2 :
      select case (EFTcount)
      ! amplitude*_0 -> SM
      ! amplitude*_1 -> dim-6 coefficient (NP=1)
      ! amplitude*_2 -> dim-6 loop-suppressed coefficient (QL=1)
      ! => "without loopcounting" means that the loop-supressed vertices
      !    are included despite their suppression!
      case (0)
         ! sigma(SM X SM)
         pp  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp2_0,heli_amp2_0) &
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp3_0)
         pm  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp2_0,heli_amp0_0) &
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp1_0)
         mp  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp2_0) &
         &          + square_0l_0l_sc(heli_amp1_0,heli_amp3_0)
         mm  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp0_0) &
         &          + square_0l_0l_sc(heli_amp1_0,heli_amp1_0)
      case(1,2,3,4)
            ! Truncation options without loop-counting => cannot be defined unambiguously for loop-induced processes
            write(unit=*,fmt="(A74)") "EFTcount options 1, 2, 3 and 4 are not defined for loop-induced processes."
            write(unit=*,fmt="(A10,1x,I1,A44)") "You picked", EFTcount, ". Please choose 0, 11, 12, 13 or 14 instead."
            stop
      case (11)
         ! sigma(SM X SM) + sigma(SM X dim6) with loopcounting
         ! Note: for loop-induced heli_amp_0 & heli_amp_1 = 1-loop amps, heli_amp_2 = tree (see above)
         pp  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp2_0,heli_amp2_0)&
              &          + square_0l_0l_sc(heli_amp2_0,heli_amp2_1+heli_amp2_2)&
              &          + square_0l_0l_sc(heli_amp2_1+heli_amp2_2,heli_amp2_0) &
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp3_0)&
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp3_1+heli_amp3_2)&
              &          + square_0l_0l_sc(heli_amp3_1+heli_amp3_2,heli_amp3_0)
         pm  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp2_0,heli_amp0_0)&
              &          + square_0l_0l_sc(heli_amp2_0,heli_amp0_1+heli_amp0_2)&
              &          + square_0l_0l_sc(heli_amp2_1+heli_amp2_2,heli_amp0_0) &
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp1_0)&
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp1_1+heli_amp1_2)&
              &          + square_0l_0l_sc(heli_amp3_1+heli_amp3_2,heli_amp1_0)
         mp  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp2_0)&
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp2_1+heli_amp2_2)&
         &          + square_0l_0l_sc(heli_amp0_1+heli_amp0_2,heli_amp2_0) &
         &          + square_0l_0l_sc(heli_amp1_0,heli_amp3_0)&
         &          + square_0l_0l_sc(heli_amp1_0,heli_amp3_1+heli_amp3_2)&
         &          + square_0l_0l_sc(heli_amp1_1+heli_amp1_2,heli_amp3_0)
         mm  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp0_0)&
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp0_1+heli_amp0_2)&
         &          + square_0l_0l_sc(heli_amp0_1+heli_amp0_2,heli_amp0_0) &
         &          + square_0l_0l_sc(heli_amp1_0,heli_amp1_0)&
         &          + square_0l_0l_sc(heli_amp1_0,heli_amp1_1+heli_amp1_2)&
         &          + square_0l_0l_sc(heli_amp1_1+heli_amp1_2,heli_amp1_0)
      case (12)
         ! sigma(SM + dim6 X SM + dim6) with loopcounting
         ! Note: for loop-induced heli_amp_0 & heli_amp_1 = 1-loop amps, heli_amp_2 = tree (see above)
         pp  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp2_0+heli_amp2_1+heli_amp2_2,&
              &                            heli_amp2_0+heli_amp2_1+heli_amp2_2) &
              &          + square_0l_0l_sc(heli_amp3_0+heli_amp3_1+heli_amp3_2,&
              &                            heli_amp3_0+heli_amp3_1+heli_amp3_2)
         pm  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp2_0+heli_amp2_1+heli_amp2_2,&
         &                            heli_amp0_0+heli_amp0_1+heli_amp0_2) &
         &          + square_0l_0l_sc(heli_amp3_0+heli_amp3_1+heli_amp3_2,&
         &                            heli_amp1_0+heli_amp1_1+heli_amp1_2)
         mp  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0+heli_amp0_1+heli_amp0_2,&
         &                            heli_amp2_0+heli_amp2_1+heli_amp2_2) &
         &          + square_0l_0l_sc(heli_amp1_0+heli_amp1_1+heli_amp1_2,&
         &                            heli_amp3_0+heli_amp3_1+heli_amp3_2)
         mm  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0+heli_amp0_1+heli_amp0_2,&
         &                            heli_amp0_0+heli_amp0_1+heli_amp0_2) &
         &          + square_0l_0l_sc(heli_amp1_0+heli_amp1_1+heli_amp1_2,&
         &                            heli_amp1_0+heli_amp1_1+heli_amp1_2)
      case (13)
         ! sigma(SM X dim6) with loopcounting
         ! Note: for loop-induced heli_amp_0 & heli_amp_1 = 1-loop amps, heli_amp_2 = tree (see above)
         pp  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp2_0,heli_amp2_1+heli_amp2_2)&
              &          + square_0l_0l_sc(heli_amp2_1+heli_amp2_2,heli_amp2_0) &
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp3_1+heli_amp3_2)&
              &          + square_0l_0l_sc(heli_amp3_1+heli_amp3_2,heli_amp3_0)
         pm  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp2_0,heli_amp0_1+heli_amp0_2)&
              &          + square_0l_0l_sc(heli_amp2_1+heli_amp2_2,heli_amp0_0) &
              &          + square_0l_0l_sc(heli_amp3_0,heli_amp1_1+heli_amp1_2)&
              &          + square_0l_0l_sc(heli_amp3_1+heli_amp3_2,heli_amp1_0)
         mp  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp2_1+heli_amp2_2)&
         &          + square_0l_0l_sc(heli_amp0_1+heli_amp0_2,heli_amp2_0) &
         &          + square_0l_0l_sc(heli_amp1_0,heli_amp3_1+heli_amp3_2)&
         &          + square_0l_0l_sc(heli_amp1_1+heli_amp1_2,heli_amp3_0)
         mm  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_0,heli_amp0_1+heli_amp0_2)&
         &          + square_0l_0l_sc(heli_amp0_1+heli_amp0_2,heli_amp0_0) &
         &          + square_0l_0l_sc(heli_amp1_0,heli_amp1_1+heli_amp1_2)&
         &          + square_0l_0l_sc(heli_amp1_1+heli_amp1_2,heli_amp1_0)
      case (14)
         ! sigma(dim6 X dim6) with loopcounting
         ! Note: for loop-induced heli_amp_0 & heli_amp_1 = 1-loop amps, heli_amp_2 = tree (see above)
         pp  = 0.0_ki &
              &          + square_0l_0l_sc(heli_amp2_1+heli_amp2_2,&
              &                            heli_amp2_1+heli_amp2_2) &
              &          + square_0l_0l_sc(heli_amp3_1+heli_amp3_2,&
              &                            heli_amp3_1+heli_amp3_2)
         pm  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp2_1+heli_amp2_2,&
         &                            heli_amp0_1+heli_amp0_2) &
         &          + square_0l_0l_sc(heli_amp3_1+heli_amp3_2,&
         &                            heli_amp1_1+heli_amp1_2)
         mp  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_1+heli_amp0_2,&
         &                            heli_amp2_1+heli_amp2_2) &
         &          + square_0l_0l_sc(heli_amp1_1+heli_amp1_2,&
         &                            heli_amp3_1+heli_amp3_2)
         mm  = 0.0_ki &
         &          + square_0l_0l_sc(heli_amp0_1+heli_amp0_2,&
         &                            heli_amp0_1+heli_amp0_2) &
         &          + square_0l_0l_sc(heli_amp1_1+heli_amp1_2,&
         &                            heli_amp1_1+heli_amp1_2)
      end select

      
      pm = phasefac2*pm
      mp = conjg(phasefac2)*mp

      call construct_polarization_tensor(conjg(epsp2),epsp2,tens)
      bornsc(2,:,:) = bornsc(2,:,:) + real(tens(:,:) * pp, ki)
      call construct_polarization_tensor(conjg(epsp2),epsm2,tens)
      bornsc(2,:,:) = bornsc(2,:,:) + real(tens(:,:) * pm, ki)
      call construct_polarization_tensor(conjg(epsm2),epsp2,tens)
      bornsc(2,:,:) = bornsc(2,:,:) + real(tens(:,:) * mp, ki)
      call construct_polarization_tensor(conjg(epsm2),epsm2,tens)
      bornsc(2,:,:) = bornsc(2,:,:) + real(tens(:,:) * mm, ki)
      !---#] particle 2 :

      
      if (include_helicity_avg_factor) then
         bornsc = bornsc / real(in_helicities, ki)
      end if
      if (include_color_avg_factor) then
         bornsc = bornsc / incolors
      end if
      if (include_symmetry_factor) then
         bornsc = bornsc / real(symmetry_factor, ki)
      end if

      
      if(corrections_are_qcd) then
         nlo_coupling = mdlG*mdlG
      else
         nlo_coupling = mdlee*mdlee
      end if

      select case(nlo_prefactors)
      case(0)
         ! The result is already in its desired form
      case(1)
         ! loop-induced
         bornsc = bornsc * nlo_coupling * nlo_coupling
      case(2)
         ! loop-induced
         bornsc = bornsc * (nlo_coupling / 8.0_ki / pi / pi)**2
      end select

   end subroutine spin_correlated_lo2_whizard


   subroutine OLP_spin_correlated_lo2(vecs, ampsc)
      use p0_gg_hhh_kinematics
      use p0_gg_hhh_dipoles, only: pi
      use config, only: nlo_prefactors
      use model
      implicit none
      real(ki), dimension(num_legs, 4), intent(in) :: vecs
      real(ki), dimension(2*num_legs*num_legs) :: ampsc
      real(ki), dimension(num_legs, 4) :: pvecs
      integer :: i
      complex(ki) :: pm, mp
      complex(ki), dimension(numcs) :: heli_amp0_0, heli_amp0_1, heli_amp0_2
      complex(ki), dimension(numcs) :: heli_amp1_0, heli_amp1_1, heli_amp1_2
      complex(ki), dimension(numcs) :: heli_amp2_0, heli_amp2_1, heli_amp2_2
      complex(ki), dimension(numcs) :: heli_amp3_0, heli_amp3_1, heli_amp3_2
      complex(ki), dimension(4) :: eps1
      complex(ki), dimension(4) :: eps2
      complex(ki), dimension(numcs,-2:0) :: colorvec_0, colorvec_1, colorvec_2
      integer :: c
      logical :: my_ok
      real(ki) :: rational2, scale2
      real(ki) :: nlo_coupling

      ampsc(:) = 0.0_ki! For loop induced diagrams the scale should not matter
      scale2 = 100.0_ki

      !---#[ Initialize helicity amplitudes :
      !---#[ reinitialize kinematics:
      pvecs(1,:) = vecs(1,:)
      pvecs(2,:) = vecs(2,:)
      pvecs(3,:) = vecs(3,:)
      pvecs(4,:) = vecs(4,:)
      pvecs(5,:) = vecs(5,:)
      call init_event(pvecs, -1, -1)
      !---#] reinitialize kinematics:
      do c=1,numcs
         colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
         colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
      end do
      heli_amp0_0 = colorvec_0(:, 0)
      heli_amp0_1 = colorvec_1(:, 0)
            ! contributions of tree diagrams with loop-order vertex
      heli_amp0_2 = amplitude0l0_2()*8._ki*pi*pi
      !---#[ reinitialize kinematics:
      pvecs(1,:) = vecs(1,:)
      pvecs(2,:) = vecs(2,:)
      pvecs(3,:) = vecs(4,:)
      pvecs(4,:) = vecs(5,:)
      pvecs(5,:) = vecs(3,:)
      call init_event(pvecs, +1, -1)
      !---#] reinitialize kinematics:
      do c=1,numcs
         colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
         colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
      end do
      heli_amp1_0 = colorvec_0(:, 0)
      heli_amp1_1 = colorvec_1(:, 0)
            ! contributions of tree diagrams with loop-order vertex
      heli_amp1_2 = amplitude0l0_2()*8._ki*pi*pi
      !---#[ reinitialize kinematics:
      pvecs(1,:) = vecs(1,:)
      pvecs(2,:) = vecs(2,:)
      pvecs(3,:) = vecs(4,:)
      pvecs(4,:) = vecs(5,:)
      pvecs(5,:) = vecs(3,:)
      call init_event(pvecs, -1, +1)
      !---#] reinitialize kinematics:
      do c=1,numcs
         colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
         colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
      end do
      heli_amp2_0 = colorvec_0(:, 0)
      heli_amp2_1 = colorvec_1(:, 0)
            ! contributions of tree diagrams with loop-order vertex
      heli_amp2_2 = amplitude0l0_2()*8._ki*pi*pi
      !---#[ reinitialize kinematics:
      pvecs(1,:) = vecs(1,:)
      pvecs(2,:) = vecs(2,:)
      pvecs(3,:) = vecs(4,:)
      pvecs(4,:) = vecs(5,:)
      pvecs(5,:) = vecs(3,:)
      call init_event(pvecs, +1, +1)
      !---#] reinitialize kinematics:
      do c=1,numcs
         colorvec_0(c,:) = samplitudeh0l1_0(real(scale2,ki),my_ok,rational2,c)
         colorvec_1(c,:) = samplitudeh0l1_1(real(scale2,ki),my_ok,rational2,c)
      end do
      heli_amp3_0 = colorvec_0(:, 0)
      heli_amp3_1 = colorvec_1(:, 0)
            ! contributions of tree diagrams with loop-order vertex
      heli_amp3_2 = amplitude0l0_2()*8._ki*pi*pi
      !---#] Initialize helicity amplitudes :

       
      !---#[ pair 12 :
      select case(EFTcount)
      ! amplitude*_0 -> SM
      ! amplitude*_1 -> dim-6 coefficient (NP=1)
      ! amplitude*_2 -> dim-6 loop-suppressed coefficient (QL=1)
      ! => "without loopcounting" means that the loop-supressed vertices
      !    are included despite their suppression!
      case (0)
         ! sigma(SM X SM)
         mp  = 0.0_ki &
      &          + square_1_2_sc(heli_amp0_0,heli_amp1_0) &
      &          + square_1_2_sc(heli_amp2_0,heli_amp3_0)
      case(1,2,3,4)
            ! Truncation options without loop-counting => cannot be defined unambiguously for loop-induced processes
            write(unit=*,fmt="(A74)") "EFTcount options 1, 2, 3 and 4 are not defined for loop-induced processes."
            write(unit=*,fmt="(A10,1x,I1,A44)") "You picked", EFTcount, ". Please choose 0, 11, 12, 13 or 14 instead."
            stop
      case (11)
         ! sigma(SM X SM) + sigma(SM X dim6) with loopcounting
         ! Note: for loop-induced heli_amp_0 & heli_amp_1 = 1-loop amps, heli_amp_2 = tree (see above)
         mp  = 0.0_ki &
      &          + square_1_2_sc(heli_amp0_0,heli_amp1_0) &
      &          + square_1_2_sc(heli_amp0_1+heli_amp0_2,heli_amp1_0) &
      &          + square_1_2_sc(heli_amp0_0,heli_amp1_1+heli_amp1_2) &
      &          + square_1_2_sc(heli_amp2_0,heli_amp3_0) &
      &          + square_1_2_sc(heli_amp2_1+heli_amp2_2,heli_amp3_0) &
      &          + square_1_2_sc(heli_amp2_0,heli_amp3_1+heli_amp3_2)
      case (12)
         ! sigma(SM + dim6 X SM + dim6) with loopcounting
         ! Note: for loop-induced heli_amp_0 & heli_amp_1 = 1-loop amps, heli_amp_2 = tree (see above)
         mp  = 0.0_ki &
      &          + square_1_2_sc(heli_amp0_0+heli_amp0_1+heli_amp0_2,heli_amp1_0+heli_amp1_1+heli_amp1_2) &
      &          + square_1_2_sc(heli_amp2_0+heli_amp2_1+heli_amp2_2,heli_amp3_0+heli_amp3_1+heli_amp3_2)
      case (13)
         ! sigma(SM X dim6) with loopcounting
         ! Note: for loop-induced heli_amp_0 & heli_amp_1 = 1-loop amps, heli_amp_2 = tree (see above)
         mp  = 0.0_ki &
      &          + square_1_2_sc(heli_amp0_1+heli_amp0_2,heli_amp1_0) &
      &          + square_1_2_sc(heli_amp0_0,heli_amp1_1+heli_amp1_2) &
      &          + square_1_2_sc(heli_amp2_1+heli_amp2_2,heli_amp3_0) &
      &          + square_1_2_sc(heli_amp2_0,heli_amp3_1+heli_amp3_2)
      case (14)
         ! sigma(dim6 X dim6) with loopcounting
         ! Note: for loop-induced heli_amp_0 & heli_amp_1 = 1-loop amps, heli_amp_2 = tree (see above)
         mp  = 0.0_ki &
      &          + square_1_2_sc(heli_amp0_1+heli_amp0_2,heli_amp1_1+heli_amp1_2) &
      &          + square_1_2_sc(heli_amp2_1+heli_amp2_2,heli_amp3_1+heli_amp3_2)
      end select

      ampsc(2*(1-1)+2*(2-1)*num_legs+1)   = ampsc(2*(1-1)+2*(2-1)*num_legs +1) + real(mp, ki)
      ampsc(2*(1-1)+2*(2-1)*num_legs+2) = ampsc(2*(1-1)+2*(2-1)*num_legs + 2)  + real(aimag(mp),ki)

      !---#] pair 12 :
      
      !---#[ pair 21 :
      select case(EFTcount)
      ! amplitude*_0 -> SM
      ! amplitude*_1 -> dim-6 coefficient (NP=1)
      ! amplitude*_2 -> dim-6 loop-suppressed coefficient (QL=1)
      ! => "without loopcounting" means that the loop-supressed vertices
      !    are included despite their suppression!
      case (0)
         ! sigma(SM X SM)
         mp  = 0.0_ki &
      &          + square_2_1_sc(heli_amp0_0,heli_amp2_0) &
      &          + square_2_1_sc(heli_amp1_0,heli_amp3_0)
      case(1,2,3,4)
            ! Truncation options without loop-counting => cannot be defined unambiguously for loop-induced processes
            write(unit=*,fmt="(A74)") "EFTcount options 1, 2, 3 and 4 are not defined for loop-induced processes."
            write(unit=*,fmt="(A10,1x,I1,A44)") "You picked", EFTcount, ". Please choose 0, 11, 12, 13 or 14 instead."
            stop
      case (11)
         ! sigma(SM X SM) + sigma(SM X dim6) with loopcounting
         ! Note: for loop-induced heli_amp_0 & heli_amp_1 = 1-loop amps, heli_amp_2 = tree (see above)
         mp  = 0.0_ki &
      &          + square_2_1_sc(heli_amp0_0,heli_amp2_0) &
      &          + square_2_1_sc(heli_amp0_1+heli_amp0_2,heli_amp2_0) &
      &          + square_2_1_sc(heli_amp0_0,heli_amp2_1+heli_amp2_2) &
      &          + square_2_1_sc(heli_amp1_0,heli_amp3_0) &
      &          + square_2_1_sc(heli_amp1_1+heli_amp1_2,heli_amp3_0) &
      &          + square_2_1_sc(heli_amp1_0,heli_amp3_1+heli_amp3_2)
      case (12)
         ! sigma(SM + dim6 X SM + dim6) with loopcounting
         ! Note: for loop-induced heli_amp_0 & heli_amp_1 = 1-loop amps, heli_amp_2 = tree (see above)
         mp  = 0.0_ki &
      &          + square_2_1_sc(heli_amp0_0+heli_amp0_1+heli_amp0_2,heli_amp2_0+heli_amp2_1+heli_amp2_2) &
      &          + square_2_1_sc(heli_amp1_0+heli_amp1_1+heli_amp1_2,heli_amp3_0+heli_amp3_1+heli_amp3_2)
      case (13)
         ! sigma(SM X dim6) with loopcounting
         ! Note: for loop-induced heli_amp_0 & heli_amp_1 = 1-loop amps, heli_amp_2 = tree (see above)
         mp  = 0.0_ki &
      &          + square_2_1_sc(heli_amp0_1+heli_amp0_2,heli_amp2_0) &
      &          + square_2_1_sc(heli_amp0_0,heli_amp2_1+heli_amp2_2) &
      &          + square_2_1_sc(heli_amp1_1+heli_amp1_2,heli_amp3_0) &
      &          + square_2_1_sc(heli_amp1_0,heli_amp3_1+heli_amp3_2)
      case (14)
         ! sigma(dim6 X dim6) with loopcounting
         ! Note: for loop-induced heli_amp_0 & heli_amp_1 = 1-loop amps, heli_amp_2 = tree (see above)
         mp  = 0.0_ki &
      &          + square_2_1_sc(heli_amp0_1+heli_amp0_2,heli_amp2_1+heli_amp2_2) &
      &          + square_2_1_sc(heli_amp1_1+heli_amp1_2,heli_amp3_1+heli_amp3_2)
      end select

      ampsc(2*(2-1)+2*(1-1)*num_legs+1)   = ampsc(2*(2-1)+2*(1-1)*num_legs +1) + real(mp, ki)
      ampsc(2*(2-1)+2*(1-1)*num_legs+2) = ampsc(2*(2-1)+2*(1-1)*num_legs + 2)  + real(aimag(mp),ki)

      !---#] pair 21 :
       

      

      if (include_helicity_avg_factor) then
         ampsc = ampsc / real(in_helicities, ki)
      end if
      if (include_color_avg_factor) then
         ampsc = ampsc / incolors
      end if
      if (include_symmetry_factor) then
         ampsc = ampsc / real(symmetry_factor, ki)
      end if

      
      if(corrections_are_qcd) then
         nlo_coupling = mdlG*mdlG
      else
         nlo_coupling = mdlee*mdlee
      end if

      select case(nlo_prefactors)
      case(0)
         ! The result is already in its desired form
      case(1)
         ! loop-induced
         ampsc = ampsc * nlo_coupling * nlo_coupling
      case(2)
         ! loop-induced
         ampsc = ampsc * (nlo_coupling / 8.0_ki / pi / pi)**2
      end select

   end subroutine OLP_spin_correlated_lo2
   !---#] spin correlated ME :


   !---#[ construct polarisation tensor :
   pure subroutine construct_polarization_tensor(eps1, eps2, tens)
      implicit none
      complex(ki), dimension(0:3), intent(in) :: eps1, eps2
      complex(ki), dimension(0:3,0:3), intent(out) :: tens

      integer :: mu, nu

      do mu = 0,3
         do nu = 0, 3
            tens(mu,nu) = eps1(mu) * eps2(nu)
         end do
      end do
   end  subroutine construct_polarization_tensor
   !---#] construct polarisation tensor :


   !---#[ polarisation vectors in HELAS/MadGraph Konvention :
   ! Note: this subroutine is a (slightly modified) copy of wfIN_V_MG from
   ! OpenLoops2 ([1]: Eur. Phys. J. C 79 (2019) no.10, 866; arXiv:1907.13071 [hep-ph])
   ! See Appendix A.2 of [2]: KEK-91-11 (HELAS)
  pure subroutine eps_MG(P, M, POL, EPS)
     implicit none
     real(ki), intent(in)  :: P(0:3), M
     integer, intent(in)  :: POL
     complex(ki), intent(out) :: EPS(4)
     real(ki) :: P2_T, P_T, P_MOD
     complex(ki) :: ea(4), eb(4), epss(4)
     real(ki) :: small_real
     complex(ki) :: CI
     real(ki) :: sqrt05

     small_real = 1e-44_ki
     CI = (0.0_ki,1.0_ki)
     sqrt05 = 1.0_ki/sqrt(2.0_ki)

     P2_T  = P(1)*P(1) + P(2)*P(2)
     P_T   = sqrt(P2_T)
     P_MOD = sqrt(P2_T + P(3)*P(3))

     if (POL == -1 .or. POL == 1) then

       if (P_MOD == 0) then

          ea(1)   = 0
          ea(2)   = 1
          ea(3:4) = 0

          eb(1:2) = 0
          eb(3)   = 1
          eb(4)   = 0

       else if (P2_T == 0) then

          ea(1)   = 0
          ea(2)   = 1
          ea(3:4) = 0

          eb(1:2) = 0
          eb(3)   = P(3)/P_MOD
          eb(4)   = 0

       else

          ea(1)   =   0
          ea(2:3) =   P(1:2)*P(3)/(P_MOD*P_T)
          ea(4)   = - P_T/P_MOD

          eb(1) =   0
          eb(2) = - P(2)/P_T
          eb(3) =   P(1)/P_T
          eb(4) =   0

       end if

       ! Note: helicities swapped compared to original publication [2]
       if (POL == -1) then
          epss = - (ea + CI * eb) * sqrt05
       else if (POL == 1) then
          epss =   (ea - CI * eb) * sqrt05
       end if

     else if (POL == 0) then
       if (P_MOD == 0) then
          epss(1) =     0
          epss(2) =     0
          epss(3) =     0
          epss(4) =     1
       else
          epss(1) =     P_MOD / M
          epss(2) = P(1)*P(0) / (M*P_MOD)
          epss(3) = P(2)*P(0) / (M*P_MOD)
          epss(4) = P(3)*P(0) / (M*P_MOD)
       end if
     end if

     EPS(1) = epss(1)
     EPS(2) = epss(2)
     EPS(3) = epss(3)
     EPS(4) = epss(4)

     ! workaround (copied from OpenLoops. Doesn't hurt to have it here.)
     EPS = EPS + small_real

   end subroutine eps_MG
   !---#] polarisation vectors in HELAS/MadGraph Konvention :


   pure function square_0l_0l_sc(color_vector1, color_vector2) result(amp)
      use p0_gg_hhh_color, only: cmat => CC
      implicit none
      complex(ki), dimension(numcs), intent(in) :: color_vector1, color_vector2
      complex(ki) :: amp
      complex(ki), dimension(numcs) :: v1, v2

      v1 = matmul(cmat, color_vector2)
      v2 = conjg(color_vector1)
      amp = sum(v1(:) * v2(:))
   end function  square_0l_0l_sc


    
   pure function square_1_2_sc(color_vector1, color_vector2) result(amp)
      use p0_gg_hhh_color, only: cmat => T1T2
      
      implicit none
      complex(ki), dimension(numcs), intent(in) :: color_vector1, color_vector2
      complex(ki) :: amp
      complex(ki), dimension(numcs) :: v1, v2

      v1 = matmul(cmat, color_vector2)
      v2 = conjg(color_vector1)
      amp = sum(v1(:) * v2(:))
   end function  square_1_2_sc
      
   pure function square_2_1_sc(color_vector1, color_vector2) result(amp)
      use p0_gg_hhh_color, only: cmat => T1T2
      
      implicit none
      complex(ki), dimension(numcs), intent(in) :: color_vector1, color_vector2
      complex(ki) :: amp
      complex(ki), dimension(numcs) :: v1, v2

      v1 = matmul(cmat, color_vector2)
      v2 = conjg(color_vector1)
      amp = sum(v1(:) * v2(:))
   end function  square_2_1_sc
       

   

   

end module p0_gg_hhh_matrix_dp
