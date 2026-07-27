module     p0_gg_hhh_rescue_system
   use config, only: ki, &
     & PSP_chk_th1, &
     & PSP_chk_th2, PSP_chk_th3, PSP_chk_th4, PSP_chk_th5, &
     & PSP_chk_kfactor, PSP_chk_kfactor_li, &
     & PSP_chk_rotdiff, PSP_chk_rotdiff_li, &
     & reduction_interoperation, &
     & PSP_chk_li1, PSP_chk_li2, PSP_chk_li3, PSP_chk_li4, &
     & PSP_chk_li5, &
     & reduction_interoperation_rescue
   use p0_gg_hhh_kinematics, only: k1, k2, k3, k4, k5, es12, es45, es23, es3, es5, es51, es34, &
     & es4
   use p0_gg_hhh_matrix_dp, only: samplitudel01, ir_subtraction

   implicit none
   save

   private

   public :: pole_check, rotation_check, rescue

contains

   !---#[ subroutine pole_check :
   subroutine     pole_check(vecs, scale2, amp, irp, prec, icheck, ok, h)
      implicit none
      real(ki), dimension(5, 4), intent(in) :: vecs
      real(ki), intent(in) :: scale2
      real(ki), dimension(1:4), intent(in) :: amp
      real(ki) :: kfac
      real(ki) :: maxscale2
      real(ki), dimension(2:3), intent(out) :: irp
      integer, intent(inout) :: prec
      integer, intent(inout) :: icheck
      logical, intent(inout), optional :: ok
      integer, intent(in), optional :: h
      integer spprec1, fpprec1
      kfac=0.0_ki
      irp=0.0_ki
      spprec1 = 18
      fpprec1 = 18
      ! poles should be zero for loop-induced processes
      ! write(*,*) '--performing pole_check (loop-induced)--'
      maxscale2=max( abs(es12), abs(es12), abs(es45), abs(es23), abs(es3), abs(es5), abs(es51), abs(es34), &
     & abs(es4))
      if(amp(2) .ne. 0.0_ki .and. amp(3) .ne. 0.0_ki) then
        spprec1 = -int(log10(abs((amp(3)/amp(2)))))
      endif
      kfac = abs(amp(2)*maxscale2**(5-4)) ! dimensionless finite part
      icheck=1                                                              ! ACCEPT
      if(spprec1.lt.PSP_chk_li1.and.spprec1.ge.PSP_chk_li2) then
         ! write(*,*) 'failed pole_check: spprec1.lt.PSP_chk_li1', spprec1, PSP_chk_li1
         icheck=2                                                           ! ROTATION
      endif
      if (kfac.gt.PSP_chk_kfactor_li.and.PSP_chk_kfactor.gt.0) then
         ! write(*,*) 'failed pole_check: kfac.gt.PSP_chk_kfactor_li', kfac, PSP_chk_kfactor_li
         icheck=2                                                           ! ROTATION
      endif
      if(spprec1.lt.PSP_chk_li2) then                                       ! RESCUE
         ! write(*,*) 'failed pole_check: spprec1.lt.PSP_chk_li2', spprec1, PSP_chk_li2
         icheck=3
         fpprec1=-10        ! Set -10 as finite part precision
      endif
      prec = min(prec,spprec1,fpprec1)
      ! if(icheck.eq.1) write(*,*) 'passed pole_check', amp(2), amp(3), irp(2), kfac, spprec1, fpprec1, prec
      ! if(icheck.eq.2) write(*,*) 'failed pole_check (=> rotation)', amp(2), amp(3), irp(2), kfac, spprec1, fpprec1, prec
      ! if(icheck.eq.3) write(*,*) 'failed pole_check (=> rescue)', amp(2), amp(3), irp(2), kfac, spprec1, fpprec1, prec
   end subroutine pole_check
   !---#] subroutine pole_check

   !---#[ subroutine rotation_check
   subroutine     rotation_check(vecs, scale2, amp, amprot, prec, icheck, ok, h)
      implicit none
      real(ki), dimension(5, 4), intent(in) :: vecs
      real(ki), dimension(5, 4) :: vecsrot
      real(ki), intent(in) :: scale2
      real(ki), dimension(1:4), intent(in) :: amp
      real(ki), dimension(1:4), intent(out) :: amprot
      real(ki) :: diff, maxscale2
      real(ki) :: rat2, angle
      integer, intent(inout) :: prec
      integer, intent(inout) :: icheck
      logical, intent(inout), optional :: ok
      integer, intent(in), optional :: h
      integer fpprec1
      integer irot
      amprot=0.0_ki
      angle = 1.234_ki
      fpprec1 = 18
      ! write(*,*) '--double/double rot test---'
      do irot = 1,5
         vecsrot(irot,1) = vecs(irot,1)
         vecsrot(irot,2) = vecs(irot,2)*Cos(angle)-vecs(irot,3)*Sin(angle)
         vecsrot(irot,3) = vecs(irot,2)*Sin(angle)+vecs(irot,3)*Cos(angle)
         vecsrot(irot,4) = vecs(irot,4)
      enddo
      call samplitudel01(vecsrot, scale2, amprot, rat2, ok, h)
      diff = (amprot(2)-amp(2))
      maxscale2=max( abs(es12), abs(es12), abs(es45), abs(es23), abs(es3), abs(es5), abs(es51), abs(es34), &
     & abs(es4))
      diff = abs((amprot(2)-amp(2)) * maxscale2**(5-4))
      icheck=1                                                       ! ACCEPTED
      if(diff .ne. 0.0_ki) then
         fpprec1 = -int(log10(abs((amprot(2)-amp(2))/((amprot(2)+amp(2))/2.0_ki))))
      else
         fpprec1 = 16
      endif
      if(fpprec1.lt.PSP_chk_li3) icheck=2                            ! RESCUE
      if(diff.gt.PSP_chk_rotdiff_li) then
         ! write(*,*) 'failed rotation_check: diff.gt.PSP_chk_rotdiff_li', diff, PSP_chk_rotdiff_li
         icheck=2                                                    ! RESCUE
         fpprec1=-10        ! Set -10 as finite part precision
      endif
      prec = fpprec1
      ! if(icheck.eq.1) write(*,*) 'passed double vs double_rot', amp(2), amprot(2), fpprec1, prec
      ! if(icheck.eq.2) write(*,*) 'failed double vs double_rot', amp(2), amprot(2), fpprec1, prec
   end subroutine rotation_check
   !---#] subroutine rotation_check

   !---#[ subroutine rescue
   subroutine     rescue(vecs, scale2, amp, ampdef, amprot, ampres, ampresrot, prec, icheck, ok, h)
      implicit none
      real(ki), dimension(5, 4), intent(in) :: vecs
      real(ki), intent(in) :: scale2
      real(ki), dimension(1:4), intent(inout) :: amp
      real(ki), dimension(1:4), intent(out) :: ampdef
      real(ki), dimension(1:4), intent(in) :: amprot
      real(ki), dimension(1:4), intent(out) :: ampres
      real(ki), dimension(1:4), intent(out) :: ampresrot
      real(ki) :: rat2, kfac, zero, angle
      real(ki), dimension(2:3) :: irp
      integer, intent(inout) :: prec
      integer, intent(inout) :: icheck
      logical, intent(inout), optional :: ok
      integer, intent(in), optional :: h
      integer spprec1, fpprec1, spprec2, fpprec2
      integer tmp_red_int, i, irot
      ! COMPUTE AMPLITUDE WITH reduction_interoperation_rescue
      ! write(*,*) '--double does not agree with double_rot, computing with reduction_interoperation_rescue--', amp(2), amprot(2), reduction_interoperation, reduction_interoperation_rescue
      tmp_red_int = reduction_interoperation
      reduction_interoperation = reduction_interoperation_rescue
      ampdef=amp ! store amp, will be updated by rescue system
      ampres=0.0_ki
      ampresrot=0.0_ki
      call samplitudel01(vecs, scale2, ampres, rat2, ok, h)
      amp=ampres
      ! sets prec, icheck
      call pole_check(vecs, scale2, amp, irp, prec, icheck, ok, h)
      if(icheck.eq.2) then
         ! sets ampresrot, prec, icheck
         call rotation_check(vecs, scale2, amp, ampresrot, prec, icheck, ok, h)
      endif
      ! if(icheck.eq.1) write(*,*) 'passed rescue', amp(2), amprot(2), ampres(2), ampresrot(2), prec
      ! if(icheck.eq.2) write(*,*) 'failed rescue rotation_check', amp(2), amprot(2), ampres(2), ampresrot(2), prec
      ! if(icheck.eq.3) write(*,*) 'failed rescue pole_check', amp(2), amprot(2), ampres(2), ampresrot(2), prec
      reduction_interoperation = tmp_red_int
   end subroutine rescue
   !---#] subroutine rescue

end module p0_gg_hhh_rescue_system
