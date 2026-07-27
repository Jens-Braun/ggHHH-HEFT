module     model
   ! Model parameters for the model: /home/jens/KIT/ggHHH-HEFT/Process/GoSam/mo &
   ! &del/model
   use config, only: ki, &
   & renormalisation, EFTcount, reduction_interoperation, &
   & reduction_interoperation_rescue, deltaOS, &
   & nlo_prefactors, convert_to_thv
   implicit none
   private :: ki
   private :: renormalisation, EFTcount, reduction_interoperation
   private :: reduction_interoperation_rescue
   private :: deltaOS, nlo_prefactors
   real(ki), parameter :: sqrt2 = &
      &1.414213562373095048801688724209698078&
      &5696718753769480731766797379_ki
   real(ki), parameter :: sqrt3 = &
      &1.732050807568877293527446341505872366&
      &9428052538103806280558069795_ki
   real(ki) :: mdlaEWM1 =      127.900000000000006_ki
   real(ki) :: mdlaS =        0.118400000000000_ki
   real(ki) :: mdlcggH =        0.000000000000000_ki
   real(ki) :: mdlcggHH =        0.000000000000000_ki
   real(ki) :: mdlcggHHH =        0.000000000000000_ki
   real(ki) :: mdlcHHH =        1.000000000000000_ki
   real(ki) :: mdlcHHHH =        1.000000000000000_ki
   real(ki) :: mdlcttH =        1.000000000000000_ki
   real(ki) :: mdlcttHH =        0.000000000000000_ki
   real(ki) :: mdlcttHHH =        0.000000000000000_ki
   real(ki),parameter :: mdlfloat1 =        0.000000000000000_ki
   real(ki),parameter :: mdlfloat2 =        2.000000000000000_ki
   real(ki),parameter :: mdlfloat3 =        0.333333333333333_ki
   real(ki),parameter :: mdlfloat4 =        3.000000000000000_ki
   real(ki),parameter :: mdlfloat5 =        0.500000000000000_ki
   real(ki),parameter :: mdlfloat6 =        6.000000000000000_ki
   real(ki),parameter :: mdlfloat7 =        0.250000000000000_ki
   real(ki),parameter :: mdlfloat8 =        4.000000000000000_ki
   real(ki) :: mdlMH =      125.000000000000000_ki
   real(ki) :: mdlMT =      172.000000000000000_ki
   real(ki) :: mdlMW =       80.362499999999997_ki
   real(ki) :: mdlMZ =       91.187600000000003_ki
   real(ki) :: mdlWH =        0.004070000000000_ki
   real(ki) :: mdlWT =        1.508336490000000_ki
   real(ki) :: mdlWW =        2.085000000000000_ki
   real(ki) :: mdlWZ =        2.495200000000000_ki
   real(ki) :: mdlymt =      172.000000000000000_ki
   real(ki) :: NC =        3.000000000000000_ki
   real(ki) :: Nf =        5.000000000000000_ki
   real(ki) :: Nfgen =       -1.000000000000000_ki
   real(ki) :: mdlZERO
   real(ki) :: mdlaEW
   real(ki) :: mdlsw2
   real(ki) :: mdlG
   real(ki) :: mdlye
   real(ki) :: mdlym
   real(ki) :: mdlytau
   real(ki) :: mdlyup
   real(ki) :: mdlyc
   real(ki) :: mdlydo
   real(ki) :: mdlys
   real(ki) :: mdlyb
   real(ki) :: mdlcw
   real(ki) :: mdlsw
   real(ki) :: mdlee
   real(ki) :: mdlg1
   real(ki) :: mdlgw
   real(ki) :: mdlvev
   real(ki) :: mdllam
   real(ki) :: mdlyt
   real(ki) :: mdlmuH
   real(ki) :: Nfrat
   complex(ki) :: mdlGC1
   complex(ki) :: mdlGC2
   complex(ki) :: mdlGC3
   complex(ki) :: mdlGC4
   complex(ki) :: mdlGC5
   complex(ki) :: mdlGC6
   complex(ki) :: mdlGC7
   complex(ki) :: mdlGC8
   complex(ki) :: mdlGC9
   complex(ki) :: mdlGC10
   complex(ki) :: mdlGC11
   complex(ki) :: mdlGC12
   complex(ki) :: mdlGC13
   complex(ki) :: mdlGC14
   complex(ki) :: mdlGC15
   complex(ki) :: mdlGC16
   complex(ki) :: mdlGC17
   complex(ki) :: mdlGC18
   complex(ki) :: mdlGC19
   complex(ki) :: mdlGC20
   complex(ki) :: mdlGC21
   complex(ki) :: mdlGC22
   complex(ki) :: mdlGC23
   complex(ki) :: mdlGC24
   complex(ki) :: mdlGC25
   complex(ki) :: mdlGC26
   complex(ki) :: mdlGC27
   complex(ki) :: mdlGC28
   complex(ki) :: mdlGC29
   complex(ki) :: mdlGC30
   complex(ki) :: mdlGC31
   complex(ki) :: mdlGC32
   complex(ki) :: mdlGC33
   complex(ki) :: mdlGC34
   complex(ki) :: mdlGC35
   complex(ki) :: mdlGC36
   complex(ki) :: mdlGC37
   complex(ki) :: mdlGC38
   complex(ki) :: mdlGC39
   complex(ki) :: mdlGC40
   complex(ki) :: mdlGC41
   complex(ki) :: mdlGC42
   complex(ki) :: mdlGC43
   complex(ki) :: mdlGC44
   complex(ki) :: mdlGC45
   integer, parameter, private :: line_length = 80
   integer, parameter, private :: name_length = max(9,24)
   character(len=name_length), dimension(22) :: names = (/&
      & "mdlaEWM1 ", &
      & "mdlaS    ", &
      & "mdlcggH  ", &
      & "mdlcggHH ", &
      & "mdlcggHHH", &
      & "mdlcHHH  ", &
      & "mdlcHHHH ", &
      & "mdlcttH  ", &
      & "mdlcttHH ", &
      & "mdlcttHHH", &
      & "mdlMH    ", &
      & "mdlMT    ", &
      & "mdlMW    ", &
      & "mdlMZ    ", &
      & "mdlWH    ", &
      & "mdlWT    ", &
      & "mdlWW    ", &
      & "mdlWZ    ", &
      & "mdlymt   ", &
      & "NC       ", &
      & "Nf       ", &
      & "Nfgen    "/)
   character(len=1), dimension(3) :: cc = (/ '#', '!', ';'/)
   private :: digit, parsereal, names, cc
contains
!---#[ print_parameter:
   ! Print current parameters / setup to stdout or output_unit
   subroutine   print_parameter(verbose,output_unit)
      implicit none
      logical, intent(in), optional :: verbose
      integer, intent(in), optional :: output_unit
      logical :: is_verbose
      integer :: unit
      real(ki), parameter :: pi = 3.14159265358979323846264&
     &3383279502884197169399375105820974944592307816406286209_ki
      is_verbose = .false.
      if(present(verbose)) then
          is_verbose = verbose
      end if
      unit = 6 ! stdout
      if(present(output_unit)) then
          unit = output_unit
      end if
   write(unit,'(A1,1x,A26)') "#", "--------- SETUP ---------"
   write(unit,'(A1,1x,A11,I2)') "#", "EFTcount = ", EFTcount
   write(unit,'(A1,1x,A18,I2)') "#", "renormalisation = ", renormalisation
   if(convert_to_thv) then
      write(unit,'(A1,1x,A9,A3)') "#", "scheme = ", "tHV"
   else
      write(unit,'(A1,1x,A9,A4)') "#", "scheme = ", "DRED"
   end if
   if(reduction_interoperation.eq.1) then
      write(unit,'(A1,1x,A15,A7)') "#", "reduction with ", "GOLEM95"
   else if(reduction_interoperation.eq.2) then
      write(unit,'(A1,1x,A15,A15)') "#", "reduction with ", "NINJA"
   else if(reduction_interoperation.eq.3) then
      write(unit,'(A1,1x,A15,A5)') "#", "reduction with ", "PJFRY"
   end if
   if(reduction_interoperation_rescue.ne.reduction_interoperation) then
      if(reduction_interoperation_rescue.eq.1) then
         write(unit,'(A1,1x,A15,A7)') "#", "    --> rescue ", "GOLEM95"
      else if(reduction_interoperation_rescue.eq.2) then
         write(unit,'(A1,1x,A15,A15)') "#", "    --> rescue ", "NINJA"
      else if(reduction_interoperation_rescue.eq.3) then
         write(unit,'(A1,1x,A15,A5)') "#", "    --> rescue ", "PJFRY"
      end if
   end if
   write(unit,'(A1,1x,A21)') "#", "--- ALL PARAMETERS ---"
   write(unit,'(A1,1x,A11,G23.16)') "#", "mdlaEWM1= ", mdlaEWM1
   write(unit,'(A1,1x,A11,G23.16)') "#", "mdlaS= ", mdlaS
   write(unit,'(A1,1x,A11,G23.16)') "#", "mdlcggH= ", mdlcggH
   write(unit,'(A1,1x,A11,G23.16)') "#", "mdlcggHH= ", mdlcggHH
   write(unit,'(A1,1x,A11,G23.16)') "#", "mdlcggHHH= ", mdlcggHHH
   write(unit,'(A1,1x,A11,G23.16)') "#", "mdlcHHH= ", mdlcHHH
   write(unit,'(A1,1x,A11,G23.16)') "#", "mdlcHHHH= ", mdlcHHHH
   write(unit,'(A1,1x,A11,G23.16)') "#", "mdlcttH= ", mdlcttH
   write(unit,'(A1,1x,A11,G23.16)') "#", "mdlcttHH= ", mdlcttHH
   write(unit,'(A1,1x,A11,G23.16)') "#", "mdlcttHHH= ", mdlcttHHH
   write(unit,'(A1,1x,A11,G23.16,"const.")') "#", "mdlfloat1= ", mdlfloat1
   write(unit,'(A1,1x,A11,G23.16,"const.")') "#", "mdlfloat2= ", mdlfloat2
   write(unit,'(A1,1x,A11,G23.16,"const.")') "#", "mdlfloat3= ", mdlfloat3
   write(unit,'(A1,1x,A11,G23.16,"const.")') "#", "mdlfloat4= ", mdlfloat4
   write(unit,'(A1,1x,A11,G23.16,"const.")') "#", "mdlfloat5= ", mdlfloat5
   write(unit,'(A1,1x,A11,G23.16,"const.")') "#", "mdlfloat6= ", mdlfloat6
   write(unit,'(A1,1x,A11,G23.16,"const.")') "#", "mdlfloat7= ", mdlfloat7
   write(unit,'(A1,1x,A11,G23.16,"const.")') "#", "mdlfloat8= ", mdlfloat8
   write(unit,'(A1,1x,A11,G23.16)') "#", "mdlMH= ", mdlMH
   write(unit,'(A1,1x,A11,G23.16)') "#", "mdlMT= ", mdlMT
   write(unit,'(A1,1x,A11,G23.16)') "#", "mdlMW= ", mdlMW
   write(unit,'(A1,1x,A11,G23.16)') "#", "mdlMZ= ", mdlMZ
   write(unit,'(A1,1x,A11,G23.16)') "#", "mdlWH= ", mdlWH
   write(unit,'(A1,1x,A11,G23.16)') "#", "mdlWT= ", mdlWT
   write(unit,'(A1,1x,A11,G23.16)') "#", "mdlWW= ", mdlWW
   write(unit,'(A1,1x,A11,G23.16)') "#", "mdlWZ= ", mdlWZ
   write(unit,'(A1,1x,A11,G23.16)') "#", "mdlymt= ", mdlymt
   write(unit,'(A1,1x,A11,G23.16)') "#", "NC   = ", NC
   write(unit,'(A1,1x,A11,G23.16)') "#", "Nf   = ", Nf
   write(unit,'(A1,1x,A11,G23.16)') "#", "Nfgen= ", Nfgen
   if(is_verbose) then
   write(unit,'(A1,1x,A11,G23.16,"calc.")') "#", "mdlZERO= ", mdlZERO
   write(unit,'(A1,1x,A11,G23.16,"calc.")') "#", "mdlaEW= ", mdlaEW
   write(unit,'(A1,1x,A11,G23.16,"calc.")') "#", "mdlsw2= ", mdlsw2
   write(unit,'(A1,1x,A11,G23.16,"calc.")') "#", "mdlG = ", mdlG
   write(unit,'(A1,1x,A11,G23.16,"calc.")') "#", "mdlye= ", mdlye
   write(unit,'(A1,1x,A11,G23.16,"calc.")') "#", "mdlym= ", mdlym
   write(unit,'(A1,1x,A11,G23.16,"calc.")') "#", "mdlytau= ", mdlytau
   write(unit,'(A1,1x,A11,G23.16,"calc.")') "#", "mdlyup= ", mdlyup
   write(unit,'(A1,1x,A11,G23.16,"calc.")') "#", "mdlyc= ", mdlyc
   write(unit,'(A1,1x,A11,G23.16,"calc.")') "#", "mdlydo= ", mdlydo
   write(unit,'(A1,1x,A11,G23.16,"calc.")') "#", "mdlys= ", mdlys
   write(unit,'(A1,1x,A11,G23.16,"calc.")') "#", "mdlyb= ", mdlyb
   write(unit,'(A1,1x,A11,G23.16,"calc.")') "#", "mdlcw= ", mdlcw
   write(unit,'(A1,1x,A11,G23.16,"calc.")') "#", "mdlsw= ", mdlsw
   write(unit,'(A1,1x,A11,G23.16,"calc.")') "#", "mdlee= ", mdlee
   write(unit,'(A1,1x,A11,G23.16,"calc.")') "#", "mdlg1= ", mdlg1
   write(unit,'(A1,1x,A11,G23.16,"calc.")') "#", "mdlgw= ", mdlgw
   write(unit,'(A1,1x,A11,G23.16,"calc.")') "#", "mdlvev= ", mdlvev
   write(unit,'(A1,1x,A11,G23.16,"calc.")') "#", "mdllam= ", mdllam
   write(unit,'(A1,1x,A11,G23.16,"calc.")') "#", "mdlyt= ", mdlyt
   write(unit,'(A1,1x,A11,G23.16,"calc.")') "#", "mdlmuH= ", mdlmuH
   write(unit,'(A1,1x,A11,G23.16,"calc.")') "#", "Nfrat= ", Nfrat
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC1= ", md&
   &lGC1
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC2= ", md&
   &lGC2
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC3= ", md&
   &lGC3
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC4= ", md&
   &lGC4
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC5= ", md&
   &lGC5
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC6= ", md&
   &lGC6
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC7= ", md&
   &lGC7
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC8= ", md&
   &lGC8
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC9= ", md&
   &lGC9
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC10= ", m&
   &dlGC10
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC11= ", m&
   &dlGC11
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC12= ", m&
   &dlGC12
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC13= ", m&
   &dlGC13
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC14= ", m&
   &dlGC14
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC15= ", m&
   &dlGC15
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC16= ", m&
   &dlGC16
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC17= ", m&
   &dlGC17
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC18= ", m&
   &dlGC18
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC19= ", m&
   &dlGC19
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC20= ", m&
   &dlGC20
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC21= ", m&
   &dlGC21
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC22= ", m&
   &dlGC22
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC23= ", m&
   &dlGC23
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC24= ", m&
   &dlGC24
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC25= ", m&
   &dlGC25
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC26= ", m&
   &dlGC26
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC27= ", m&
   &dlGC27
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC28= ", m&
   &dlGC28
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC29= ", m&
   &dlGC29
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC30= ", m&
   &dlGC30
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC31= ", m&
   &dlGC31
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC32= ", m&
   &dlGC32
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC33= ", m&
   &dlGC33
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC34= ", m&
   &dlGC34
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC35= ", m&
   &dlGC35
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC36= ", m&
   &dlGC36
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC37= ", m&
   &dlGC37
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC38= ", m&
   &dlGC38
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC39= ", m&
   &dlGC39
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC40= ", m&
   &dlGC40
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC41= ", m&
   &dlGC41
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC42= ", m&
   &dlGC42
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC43= ", m&
   &dlGC43
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC44= ", m&
   &dlGC44
   write(unit,'(A1,1x,A11,"(",G23.16,G23.16,")"," calc.")') "#", "mdlGC45= ", m&
   &dlGC45
   end if
   write(unit,'(A1,1x,A25)') "#", "-------------------------"
   end subroutine
!---#] print_parameter:
   function     digit(ch, lnr) result(d)
      implicit none
      character(len=1), intent(in) :: ch
      integer, intent(in) :: lnr
      integer :: d
      d = -1
      select case(ch)
         case('0')
            d = 0
         case('1')
            d = 1
         case('2')
            d = 2
         case('3')
            d = 3
         case('4')
            d = 4
         case('5')
            d = 5
         case('6')
            d = 6
         case('7')
            d = 7
         case('8')
            d = 8
         case('9')
            d = 9
         case default
            write(*,'(A21,1x,I5)') 'invalid digit in line', lnr
         end select
   end function digit
   function     parsereal(str, ierr, lnr) result(num)
      implicit none
      character(len=*), intent(in) :: str
      integer, intent(out) :: ierr
      integer, intent(in) :: lnr
      integer, dimension(0:3,0:4), parameter :: DFA = &
      & reshape( (/1,  1,  2, -1,   & ! state = 0
      &            1, -1,  2,  3,   & ! state = 1
      &            2, -1, -1,  3,   & ! state = 2
      &            4,  4, -1, -1,   & ! state = 3
      &            4, -1, -1, -1/), (/4, 5/))
      real(ki) :: num
      integer :: i, expo, ofs, state, cclass, d, s1, s2
      num = 0.0_ki
      expo = 0
      state = 0
      ofs = 0
      s1 = 1
      s2 = 1
      d = -1
      cclass = -1
      do i=1,len(str)
         select case(str(i:i))
         case('_', '''', ' ')
            cycle
         case('+', '-')
            cclass = 1
         case('.')
            cclass = 2
         case('E', 'e')
            cclass = 3
         case default
            cclass = 0
            d = digit(str(i:i), lnr)
            if (d .eq. -1) then
               ierr = 1
               return
            end if
         end select
         if (cclass .eq. 0) then
            select case(state)
            case(0, 1)
               num = 10.0_ki * num + d
            case(2)
               num = 10.0_ki * num + d
               ofs = ofs - 1
            case(4)
               expo = 10 * expo + d
            end select
         elseif ((cclass .eq. 1) .and. (str(i:i) .eq. '-')) then
            if (state .eq. 0) then
               s1 = -1
            else
               s2 = -1
            endif
         end if
         ! Advance in the DFA
         state = DFA(cclass, state)
         if (state < 0) then
            write(*,'(A21,1x,A1,1x,A7,I5)') 'invalid position for', &
            & str(i:i), 'in line', lnr
            ierr = 1
            return
         end if
      end do
      num = s1 * num * 10.0_ki**(ofs + s2 * expo)
      ierr = 0
   end function parsereal
   subroutine     parseline(line,stat,line_number)
      implicit none
      character(len=*), intent(in) :: line
      integer, intent(out) :: stat
      integer, intent(in), optional :: line_number
      character(len=line_length) :: rvalue, ivalue, value
      character(len=name_length) :: name
      real(ki) :: re, im
      integer :: idx, icomma, idx1, idx2, lnr, nidx, ierr, pdg
      if(present(line_number)) then
         lnr = line_number
      else
         lnr = 0
      end if
      idx = scan(line, '=', .false.)
      if (idx .eq. 0) then
         if(present(line_number)) then
            write(*,'(A13,1x,I5)') 'error at line', line_number
         else
            write(*,'(A18)') 'error in parseline'
         end if
         stat = 1
         return
      end if
      name = adjustl(line(1:idx-1))
      value = adjustl(line(idx+1:len(line)))
      idx = scan(value, ',', .false.)
      if (name .eq. "renormalisation") then
         re = parsereal(value, ierr, lnr)
         if (ierr .ne. 0) then
            stat = 1
            return
         end if
         renormalisation = int(re)
      elseif (name .eq. "EFTcount") then
         re = parsereal(value, ierr, lnr)
         if (ierr .ne. 0) then
            stat = 1
            return
         end if
         EFTcount = int(re)
      elseif (name .eq. "nlo_prefactors") then
         re = parsereal(value, ierr, lnr)
         if (ierr .ne. 0) then
            stat = 1
            return
         end if
         nlo_prefactors = int(re)
      elseif (name .eq. "deltaOS") then
         re = parsereal(value, ierr, lnr)
         if (ierr .ne. 0) then
            stat = 1
            return
         end if
         deltaOS = int(re)
      elseif (name .eq. "reduction_interoperation") then
         re = parsereal(value, ierr, lnr)
         if (ierr .ne. 0) then
            stat = 1
            return
         end if
         reduction_interoperation = int(re)
      elseif (any(names .eq. name)) then
         do nidx=1,size(names)
            if (names(nidx) .eq. name) exit
         end do
         if (idx .gt. 0) then
            rvalue = value(1:idx-1)
            ivalue = value(idx+1:len(value))
            re = parsereal(rvalue, ierr, lnr)
            if (ierr .ne. 0) then
               stat = 1
               return
            end if
            im = parsereal(ivalue, ierr, lnr)
            if (ierr .ne. 0) then
               stat = 1
               return
            end if
         else
            re = parsereal(value, ierr, lnr)
            if (ierr .ne. 0) then
               stat = 1
               return
            end if
            im = 0.0_ki
         end if
         select case (nidx)
         case(1)
            mdlaEWM1 = re
         case(2)
            mdlaS = re
         case(3)
            mdlcggH = re
         case(4)
            mdlcggHH = re
         case(5)
            mdlcggHHH = re
         case(6)
            mdlcHHH = re
         case(7)
            mdlcHHHH = re
         case(8)
            mdlcttH = re
         case(9)
            mdlcttHH = re
         case(10)
            mdlcttHHH = re
         case(11)
            mdlMH = re
         case(12)
            mdlMT = re
         case(13)
            mdlMW = re
         case(14)
            mdlMZ = re
         case(15)
            mdlWH = re
         case(16)
            mdlWT = re
         case(17)
            mdlWW = re
         case(18)
            mdlWZ = re
         case(19)
            mdlymt = re
         case(20)
            NC = re
         case(21)
            Nf = re
         case(22)
            Nfgen = re
         end select
      elseif (name(1:5).eq."heft(") then
         idx = scan(name, ')', .false.)
         if (idx.eq.0) then
            if(present(line_number)) then
               write(*,'(A13,1x,I5)') 'error at line', line_number
            else
               write(*,'(A18)') 'error in parseline'
            end if
            stat = 1
            return
         endif
         read(name(6:idx-1),*, iostat=ierr) pdg
         if (ierr.ne.0) then
            write(*,*) "Not an integer:", name(6:idx-1)
            if(present(line_number)) then
               write(*,'(A13,1x,I5)') 'error at line', line_number
            else
               write(*,'(A18)') 'error in parseline'
            end if
            stat = 1
            return
         end if
         select case(pdg)
            case(1)
               mdlcHHH = parsereal(value, ierr, lnr)
            case(2)
               mdlcHHHH = parsereal(value, ierr, lnr)
            case(3)
               mdlcttH = parsereal(value, ierr, lnr)
            case(4)
               mdlcttHH = parsereal(value, ierr, lnr)
            case(5)
               mdlcttHHH = parsereal(value, ierr, lnr)
            case(6)
               mdlcggH = parsereal(value, ierr, lnr)
            case(7)
               mdlcggHH = parsereal(value, ierr, lnr)
            case(8)
               mdlcggHHH = parsereal(value, ierr, lnr)
            case default
               write(*,'(A20,1x,I10)') "Cannot set heft for code:", pdg
               stat = 1
               return
         end select
      elseif (name(1:9).eq."sminputs(") then
         idx = scan(name, ')', .false.)
         if (idx.eq.0) then
            if(present(line_number)) then
               write(*,'(A13,1x,I5)') 'error at line', line_number
            else
               write(*,'(A18)') 'error in parseline'
            end if
            stat = 1
            return
         endif
         read(name(10:idx-1),*, iostat=ierr) pdg
         if (ierr.ne.0) then
            write(*,*) "Not an integer:", name(10:idx-1)
            if(present(line_number)) then
               write(*,'(A13,1x,I5)') 'error at line', line_number
            else
               write(*,'(A18)') 'error in parseline'
            end if
            stat = 1
            return
         end if
         select case(pdg)
            case(1)
               mdlaEWM1 = parsereal(value, ierr, lnr)
            case(3)
               mdlaS = parsereal(value, ierr, lnr)
            case default
               write(*,'(A20,1x,I10)') "Cannot set sminputs for code:", pdg
               stat = 1
               return
         end select
      elseif (name(1:7).eq."yukawa(") then
         idx = scan(name, ')', .false.)
         if (idx.eq.0) then
            if(present(line_number)) then
               write(*,'(A13,1x,I5)') 'error at line', line_number
            else
               write(*,'(A18)') 'error in parseline'
            end if
            stat = 1
            return
         endif
         read(name(8:idx-1),*, iostat=ierr) pdg
         if (ierr.ne.0) then
            write(*,*) "Not an integer:", name(8:idx-1)
            if(present(line_number)) then
               write(*,'(A13,1x,I5)') 'error at line', line_number
            else
               write(*,'(A18)') 'error in parseline'
            end if
            stat = 1
            return
         end if
         select case(pdg)
            case(6)
               mdlymt = parsereal(value, ierr, lnr)
            case default
               write(*,'(A20,1x,I10)') "Cannot set yukawa for code:", pdg
               stat = 1
               return
         end select
      elseif (name(1:5).eq."mass(") then
         idx = scan(name, ')', .false.)
         if (idx.eq.0) then
            if(present(line_number)) then
               write(*,'(A13,1x,I5)') 'error at line', line_number
            else
               write(*,'(A18)') 'error in parseline'
            end if
            stat = 1
            return
         endif
         read(name(6:idx-1),*, iostat=ierr) pdg
         if (ierr.ne.0) then
            write(*,*) "Not an integer:", name(6:idx-1)
            if(present(line_number)) then
               write(*,'(A13,1x,I5)') 'error at line', line_number
            else
               write(*,'(A18)') 'error in parseline'
            end if
            stat = 1
            return
         end if
         select case(pdg)
            case(23)
               mdlMZ = parsereal(value, ierr, lnr)
            case(24)
               mdlMW = parsereal(value, ierr, lnr)
            case(6)
               mdlMT = parsereal(value, ierr, lnr)
            case(25)
               mdlMH = parsereal(value, ierr, lnr)
            case default
               write(*,'(A20,1x,I10)') "Cannot set mass for code:", pdg
               stat = 1
               return
         end select
      elseif (name(1:6).eq."decay(") then
         idx = scan(name, ')', .false.)
         if (idx.eq.0) then
            if(present(line_number)) then
               write(*,'(A13,1x,I5)') 'error at line', line_number
            else
               write(*,'(A18)') 'error in parseline'
            end if
            stat = 1
            return
         endif
         read(name(7:idx-1),*, iostat=ierr) pdg
         if (ierr.ne.0) then
            write(*,*) "Not an integer:", name(7:idx-1)
            if(present(line_number)) then
               write(*,'(A13,1x,I5)') 'error at line', line_number
            else
               write(*,'(A18)') 'error in parseline'
            end if
            stat = 1
            return
         end if
         select case(pdg)
            case(23)
               mdlWZ = parsereal(value, ierr, lnr)
            case(24)
               mdlWW = parsereal(value, ierr, lnr)
            case(6)
               mdlWT = parsereal(value, ierr, lnr)
            case(25)
               mdlWH = parsereal(value, ierr, lnr)
            case default
               write(*,'(A20,1x,I10)') "Cannot set decay for code:", pdg
               stat = 1
               return
         end select
      elseif (name(1:2).eq."m(" .or. name(1:2).eq."w(") then
         idx = scan(name, ')', .false.)
         if (idx.eq.0) then
            if(present(line_number)) then
               write(*,'(A13,1x,I5)') 'error at line', line_number
            else
               write(*,'(A18)') 'error in parseline'
            end if
            stat = 1
            return
         endif
         read(name(3:idx-1),*, iostat=ierr) pdg
         if (ierr.ne.0) then
            write(*,*) "pdg is not an integer:", name(3:idx-1)
            if(present(line_number)) then
               write(*,'(A13,1x,I5)') 'error at line', line_number
            else
               write(*,'(A18)') 'error in parseline'
            end if
            stat = 1
            return
         end if
         if (name(1:1).eq."m") then
            ! set mass according to PDG code
            select case(pdg)
            case(23)
               mdlMZ = parsereal(value, ierr, lnr)
            case(24)
               mdlMW = parsereal(value, ierr, lnr)
            case(6)
               mdlMT = parsereal(value, ierr, lnr)
            case(25)
               mdlMH = parsereal(value, ierr, lnr)
            case default
               write(*,'(A20,1x,I10)') "Cannot set mass for PDG code:", pdg
               stat = 1
               return
            end select
         else
            ! set width according to PDG code
            select case(pdg)
            case(23)
               mdlWZ = parsereal(value, ierr, lnr)
            case(24)
               mdlWW = parsereal(value, ierr, lnr)
            case(6)
               mdlWT = parsereal(value, ierr, lnr)
            case(25)
               mdlWH = parsereal(value, ierr, lnr)
            case default
               write(*,'(A20,1x,I10)') "Cannot set width for PDG code:", pdg
               stat = 1
               return
            end select
         endif
      else
         write(*,'(A20,1x,A20)') 'Unrecognized option:', name
         stat = 1
         return
      end if
      stat = 0
   end subroutine parseline
   subroutine     parse(aunit)
      implicit none
      integer, intent(in) :: aunit
      character(len=line_length) :: line
      integer :: ios, lnr
      lnr = 0
      loop1: do
         read(unit=aunit,fmt='(A80)',iostat=ios) line
         if(ios .ne. 0) exit
         lnr = lnr + 1
         line = adjustl(line)
         if (line .eq. '') cycle loop1
         if (any(cc .eq. line(1:1))) cycle loop1
         call parseline(line,ios,lnr)
         if(ios .ne. 0) then
            write(*,'(A44,I2,A1)') &
            & 'Error while reading parameter file in parse(', aunit, ')'
         end if
      end do loop1
   end subroutine parse
!---#[ SLHA READER:
   subroutine     read_slha(ch, ierr)
      implicit none
      integer, intent(in) :: ch
      integer, intent(out), optional :: ierr
      integer :: lnr, i, l, ofs, ios
      character(len=255) :: line
      integer :: block
      ofs = iachar('A') - iachar('a')
      lnr = 0
      loop1: do
         read(unit=ch,fmt='(A80)',iostat=ios) line
         if(ios .ne. 0) exit
         lnr = lnr + 1
         i = scan(line, '#', .false.)
         if (i .eq. 0) then
            l = len_trim(line)
         else
            l = i - 1
         end if
         if (l .eq. 0) cycle loop1
         ucase: do i = 1, l
            if (line(i:i) >= 'a' .and. line(i:i) <= 'z') then
               line(i:i) = achar(iachar(line(i:i))+ofs)
            end if
         end do ucase
         if (line(1:1) .eq. 'B') then
            if (line(1:5) .eq. 'BLOCK') then
               line = adjustl(line(6:l))
               do i=1,l
                 if (line(i:i) <= ' ') exit
               end do
               l = i
           if ("HEFT" .eq. line(1:l)) then
                  block = 0
           else           if ("SMINPUTS" .eq. line(1:l)) then
                  block = 1
           else           if ("YUKAWA" .eq. line(1:l)) then
                  block = 2
           else           if ("MASS" .eq. line(1:l)) then
                  block = 3
           else           if ("DECAY" .eq. line(1:l)) then
                  block = 4
               else
                  block = -1
               end if
            else
               write(*,'(A37,I5)') "Illegal statement in SLHA file, line ", lnr
               if (present(ierr)) ierr = 1
               return
            end if
         elseif (line(1:1) .eq. 'D') then
            if (line(1:5) .eq. 'DECAY') then
               line = adjustl(line(6:l))
               call read_slha_line_decay(line, i)
               block = 2
            else
               write(*,'(A37,I5)') "Illegal statement in SLHA file, line ", lnr
               if (present(ierr)) ierr = 1
               return
            end if
         else
            ! read a parameter line
            select case(block)
            case(0)
               call read_slha_block_heft(line(1:l), i)
               if (i .ne. 0) then
                  if (present(ierr)) ierr = 1
                  write(*,'(A44,I5)') &
                  & "Unrecognized line format in SLHA file, line ", lnr
                  return
               end if
            case(1)
               call read_slha_block_sminputs(line(1:l), i)
               if (i .ne. 0) then
                  if (present(ierr)) ierr = 1
                  write(*,'(A44,I5)') &
                  & "Unrecognized line format in SLHA file, line ", lnr
                  return
               end if
            case(2)
               call read_slha_block_yukawa(line(1:l), i)
               if (i .ne. 0) then
                  if (present(ierr)) ierr = 1
                  write(*,'(A44,I5)') &
                  & "Unrecognized line format in SLHA file, line ", lnr
                  return
               end if
            case(3)
               call read_slha_block_mass(line(1:l), i)
               if (i .ne. 0) then
                  if (present(ierr)) ierr = 1
                  write(*,'(A44,I5)') &
                  & "Unrecognized line format in SLHA file, line ", lnr
                  return
               end if
            case(4)
               call read_slha_block_decay(line(1:l), i)
               if (i .ne. 0) then
                  if (present(ierr)) ierr = 1
                  write(*,'(A44,I5)') &
                  & "Unrecognized line format in SLHA file, line ", lnr
                  return
               end if
            case default
               cycle loop1
            end select
         end if
      end do loop1
      if (present(ierr)) ierr = 0
   end subroutine read_slha
   subroutine read_slha_block_heft(line, ierr)
      implicit none
      character(len=*), intent(in) :: line
      integer, intent(out), optional :: ierr
      integer :: idx1,ioerr
      real(ki) :: value
      read(line,*,iostat=ioerr) idx1, value
      if (ioerr .ne. 0) then
         if (present(ierr)) ierr = 1
         return
      end if
      select case(idx1)
      case(1)
         mdlcHHH = value
      case(2)
         mdlcHHHH = value
      case(3)
         mdlcttH = value
      case(4)
         mdlcttHH = value
      case(5)
         mdlcttHHH = value
      case(6)
         mdlcggH = value
      case(7)
         mdlcggHH = value
      case(8)
         mdlcggHHH = value
      end select
      if (present(ierr)) ierr = 0
   end subroutine read_slha_block_heft
   subroutine read_slha_block_sminputs(line, ierr)
      implicit none
      character(len=*), intent(in) :: line
      integer, intent(out), optional :: ierr
      integer :: idx1,ioerr
      real(ki) :: value
      read(line,*,iostat=ioerr) idx1, value
      if (ioerr .ne. 0) then
         if (present(ierr)) ierr = 1
         return
      end if
      select case(idx1)
      case(1)
         mdlaEWM1 = value
      case(3)
         mdlaS = value
      end select
      if (present(ierr)) ierr = 0
   end subroutine read_slha_block_sminputs
   subroutine read_slha_block_yukawa(line, ierr)
      implicit none
      character(len=*), intent(in) :: line
      integer, intent(out), optional :: ierr
      integer :: idx1,ioerr
      real(ki) :: value
      read(line,*,iostat=ioerr) idx1, value
      if (ioerr .ne. 0) then
         if (present(ierr)) ierr = 1
         return
      end if
      select case(idx1)
      case(6)
         mdlymt = value
      end select
      if (present(ierr)) ierr = 0
   end subroutine read_slha_block_yukawa
   subroutine read_slha_block_mass(line, ierr)
      implicit none
      character(len=*), intent(in) :: line
      integer, intent(out), optional :: ierr
      integer :: idx1,ioerr
      real(ki) :: value
      read(line,*,iostat=ioerr) idx1, value
      if (ioerr .ne. 0) then
         if (present(ierr)) ierr = 1
         return
      end if
      select case(idx1)
      case(23)
         mdlMZ = value
      case(24)
         mdlMW = value
      case(6)
         mdlMT = value
      case(25)
         mdlMH = value
      end select
      if (present(ierr)) ierr = 0
   end subroutine read_slha_block_mass
   subroutine read_slha_block_decay(line, ierr)
   !  This subroutine reads the 'branching ratios' of
   !  the slha file: these are just thrown away
      implicit none
      character(len=*), intent(in) :: line
      integer, intent(out), optional :: ierr
      integer :: idx1,idx2,ioerr,nda
      real(ki) :: value
      read(line,*,iostat=ioerr) value, nda, idx1, idx2
      if (ioerr .ne. 0) then
         if (present(ierr)) ierr = 1
         return
      end if
      if (present(ierr)) ierr = 0
   end subroutine read_slha_block_decay
   subroutine read_slha_line_decay(line, ierr)
      implicit none
      character(len=*), intent(in) :: line
      integer, intent(out), optional :: ierr
      integer :: idx1,ioerr
      real(ki) :: value
      read(line,*,iostat=ioerr) idx1, value
      if (ioerr .ne. 0) then
         if (present(ierr)) ierr = 1
         return
      end if
      select case(idx1)
      case(23)
         mdlWZ = value
      case(24)
         mdlWW = value
      case(6)
         mdlWT = value
      case(25)
         mdlWH = value
      end select
      if (present(ierr)) ierr = 0
   end subroutine read_slha_line_decay
!---#] SLHA READER:
!---#[ subroutine set_parameter
   recursive subroutine set_parameter(name, re, im, ierr)
      implicit none
      real(ki), parameter :: pi = 3.14159265358979323846264&
     &3383279502884197169399375105820974944592307816406286209_ki
      character(len=*), intent(in) :: name
      real(ki), intent(in) :: re, im
      integer, intent(out) :: ierr
      integer :: err, pdg, nidx, idx
      complex(ki) :: tmp
      logical :: must_be_real
      must_be_real = .false.
      ierr = 1 ! OK
if (name(1:min(len_trim(name),5)).eq."mass(" .and. len_trim(name)>=7) then
         idx = scan(name,")",.false.)
         if (idx.eq.0) then
            idx=len_trim(name)+1
         end if
         read(name(6:idx-1),*, iostat=err) pdg
         if (err.ne.0) then
            ierr=0 !FAIL
            return
         end if
         must_be_real = .true.
         select case(pdg)
            case(23)
               mdlMZ = re
            case(24)
               mdlMW = re
            case(6)
               mdlMT = re
            case(25)
               mdlMH = re
            case default
               write(*,'(A20,1x,I10)') "Cannot set mass for PDG code:", pdg
               ierr = 0
               return
            end select
     elseif (len_trim(name)>=8 .and. name(1:min(len_trim(name),6)).eq."width(")&
     & then
         idx = scan(name,")",.false.)
         if (idx.eq.0) then
            idx=len_trim(name)+1
         end if
         read(name(7:idx-1),*, iostat=err) pdg
         if (err.ne.0) then
            ierr=0 !FAIL
            return
         end if
         must_be_real = .true.
         select case(pdg)
            case(23)
               mdlWZ = re
            case(24)
               mdlWW = re
            case(6)
               mdlWT = re
            case(25)
               mdlWH = re
            case default
               write(*,'(A20,1x,I10)') "Cannot set width for PDG code:", pdg
               ierr = 0 !FAIL
               return
            end select
     elseif (name .eq. "HEFT&&1") then
               must_be_real = .true.
               mdlcHHH = re
     elseif (name .eq. "HEFT&&2") then
               must_be_real = .true.
               mdlcHHHH = re
     elseif (name .eq. "HEFT&&3") then
               must_be_real = .true.
               mdlcttH = re
     elseif (name .eq. "HEFT&&4") then
               must_be_real = .true.
               mdlcttHH = re
     elseif (name .eq. "HEFT&&5") then
               must_be_real = .true.
               mdlcttHHH = re
     elseif (name .eq. "HEFT&&6") then
               must_be_real = .true.
               mdlcggH = re
     elseif (name .eq. "HEFT&&7") then
               must_be_real = .true.
               mdlcggHH = re
     elseif (name .eq. "HEFT&&8") then
               must_be_real = .true.
               mdlcggHHH = re
     elseif (name .eq. "SMINPUTS&&1") then
               must_be_real = .true.
               mdlaEWM1 = re
     elseif (name .eq. "SMINPUTS&&3") then
               must_be_real = .true.
               mdlaS = re
     elseif (name .eq. "YUKAWA&&6") then
               must_be_real = .true.
               mdlymt = re
     elseif (name .eq. "MASS&&23") then
               must_be_real = .true.
               mdlMZ = re
     elseif (name .eq. "MASS&&24") then
               must_be_real = .true.
               mdlMW = re
     elseif (name .eq. "MASS&&6") then
               must_be_real = .true.
               mdlMT = re
     elseif (name .eq. "MASS&&25") then
               must_be_real = .true.
               mdlMH = re
     elseif (name .eq. "DECAY&&23") then
               must_be_real = .true.
               mdlWZ = re
     elseif (name .eq. "DECAY&&24") then
               must_be_real = .true.
               mdlWW = re
     elseif (name .eq. "DECAY&&6") then
               must_be_real = .true.
               mdlWT = re
     elseif (name .eq. "DECAY&&25") then
               must_be_real = .true.
               mdlWH = re
      elseif (name .eq. "renormalisation") then
          if ( real(int(re),ki) == re .and. im == 0.0_ki ) then
             renormalisation = int(re)
          else
             ierr=0 !FAIL
          end if
      elseif (name .eq. "EFTcount") then
          if ( real(int(re),ki) == re .and. im == 0.0_ki ) then
             EFTcount = int(re)
          else
             ierr=0 !FAIL
          end if
      elseif (name .eq. "nlo_prefactors") then
         if ( real(int(re),ki) == re .and. im == 0.0_ki ) then
            nlo_prefactors = int(re)
         else
            ierr=0 !FAIL
         end if
      elseif (name .eq. "deltaOS") then
         if ( real(int(re),ki) == re .and. im == 0.0_ki ) then
            deltaOS = int(re)
         else
            ierr=0 !FAIL
         end if
      elseif (name .eq. "reduction_interoperation") then
         if ( real(int(re),ki) == re .and. im == 0.0_ki ) then
            reduction_interoperation = int(re)
         else
            ierr=0 !FAIL
         end if
     elseif (any(names .eq. name)) then
         do nidx=1,size(names)
            if (names(nidx) .eq. name) exit
         end do
         select case (nidx)
         case(1)
            mdlaEWM1 = re
            must_be_real=.true.
         case(2)
            mdlaS = re
            must_be_real=.true.
         case(3)
            mdlcggH = re
            must_be_real=.true.
         case(4)
            mdlcggHH = re
            must_be_real=.true.
         case(5)
            mdlcggHHH = re
            must_be_real=.true.
         case(6)
            mdlcHHH = re
            must_be_real=.true.
         case(7)
            mdlcHHHH = re
            must_be_real=.true.
         case(8)
            mdlcttH = re
            must_be_real=.true.
         case(9)
            mdlcttHH = re
            must_be_real=.true.
         case(10)
            mdlcttHHH = re
            must_be_real=.true.
         case(11)
            mdlMH = re
            must_be_real=.true.
         case(12)
            mdlMT = re
            must_be_real=.true.
         case(13)
            mdlMW = re
            must_be_real=.true.
         case(14)
            mdlMZ = re
            must_be_real=.true.
         case(15)
            mdlWH = re
            must_be_real=.true.
         case(16)
            mdlWT = re
            must_be_real=.true.
         case(17)
            mdlWW = re
            must_be_real=.true.
         case(18)
            mdlWZ = re
            must_be_real=.true.
         case(19)
            mdlymt = re
            must_be_real=.true.
         case(20)
            NC = re
            must_be_real=.true.
         case(21)
            Nf = re
            must_be_real=.true.
         case(22)
            Nfgen = re
            must_be_real=.true.
         end select
      elseif (name .eq. "alpha") then
            mdlaEWM1 = 1._ki/re
            must_be_real=.true.
      elseif (name .eq. "alphaEW") then
            mdlaEWM1 = 1._ki/re
            must_be_real=.true.
      elseif (name .eq. "alphaS") then
            mdlaS = re
            must_be_real=.true.
      elseif (name .eq. "alphas") then
            mdlaS = re
            must_be_real=.true.
     else
         if (name(1:3) /= "mdl") then
            call set_parameter("mdl" // name,re,im,ierr)
            return
         end if
         ierr = 0 !FAIL / UNKNOWN
     end if
     if (must_be_real .and. im /= 0.0_ki .and. ierr.eq.1) then
        ierr = 0 ! FAIL
     end if
     call init_functions()
      ! TODO init_color
   end subroutine
!---#] subroutine set_parameter
!---#[ subroutine init_functions:
   subroutine     init_functions()
      implicit none
      complex(ki), parameter :: i_ = (0.0_ki, 1.0_ki)
      real(ki), parameter :: pi = 3.14159265358979323846264&
     &3383279502884197169399375105820974944592307816406286209_ki
      mdlZERO=mdlfloat1
      mdlaEW=mdlaEWM1**(-1)
      mdlsw2=1.0_ki-mdlMW**2*mdlMZ**(-2)
      mdlG=2.0_ki*sqrt(pi)*sqrt(mdlaS)
      mdlye=0.0_ki
      mdlym=0.0_ki
      mdlytau=0.0_ki
      mdlyup=0.0_ki
      mdlyc=0.0_ki
      mdlydo=0.0_ki
      mdlys=0.0_ki
      mdlyb=0.0_ki
      mdlcw=sqrt(1.0_ki-mdlsw2)
      mdlsw=sqrt(mdlsw2)
      mdlee=2.0_ki*sqrt(pi)*sqrt(mdlaEW)
      mdlg1=mdlcw**(-1)*mdlee
      mdlgw=mdlsw**(-1)*mdlee
      mdlvev=2.0_ki*mdlsw*mdlee**(-1)*mdlMW
      mdllam=mdlvev**(-2)*mdlfloat2**(-1)*mdlMH**2
      mdlyt=sqrt(2.0_ki)*mdlvev**(-1)*mdlymt
      mdlmuH=sqrt(mdlvev**2*mdllam)
      Nfrat=ifpos(Nfgen,Nf*Nfgen**(-1),1.0_ki)
      mdlGC1=-i_*mdlee*mdlfloat3
      mdlGC2=2.0_ki*i_*mdlee*mdlfloat4**(-1)
      mdlGC3=-i_*mdlee
      mdlGC4=i_*mdlee
      mdlGC5=i_*mdlee**2
      mdlGC6=-mdlG
      mdlGC7=i_*mdlG
      mdlGC8=i_*mdlG**2
      mdlGC9=-i_*mdlsw**(-2)*mdlee**2
      mdlGC10=i_*mdlcw**2*mdlsw**(-2)*mdlee**2
      mdlGC11=1.0_ki/(sqrt(2.0_ki))*i_*mdlsw**(-1)*mdlee
      mdlGC12=-i_*mdlcw*mdlsw**(-1)*mdlee
      mdlGC13=i_*mdlcw*mdlsw**(-1)*mdlee
      mdlGC14=-2.0_ki*i_*mdlcw*mdlsw**(-1)*mdlee**2
      mdlGC15=i_*mdlcw**(-1)*mdlsw*mdlee*mdlfloat4**(-1)
      mdlGC16=-2.0_ki*i_*mdlcw**(-1)*mdlsw*mdlee*mdlfloat4**(-1)
      mdlGC17=i_*mdlcw**(-1)*mdlsw*mdlee
      mdlGC18=-i_*mdlcw**(-1)*mdlsw*mdlee*mdlfloat6**(-1)-i_*mdlcw*mdlsw**(-1)*&
      &mdlee*mdlfloat5
      mdlGC19=-i_*mdlcw**(-1)*mdlsw*mdlee*mdlfloat6**(-1)+i_*mdlcw*mdlsw**(-1)*&
      &mdlee*mdlfloat2**(-1)
      mdlGC20=i_*mdlcw**(-1)*mdlsw*mdlee*mdlfloat2**(-1)-i_*mdlcw*mdlsw**(-1)*m&
      &dlee*mdlfloat5
      mdlGC21=i_*mdlcw**(-1)*mdlsw*mdlee*mdlfloat2**(-1)+i_*mdlcw*mdlsw**(-1)*m&
      &dlee*mdlfloat2**(-1)
      mdlGC22=3.0_ki/(pi)*i_*mdlvev**(-3)*mdlaS*mdlcggHHH
      mdlGC23=3.0_ki/(pi)*mdlG*mdlvev**(-3)*mdlaS*mdlcggHHH
      mdlGC24=-3.0_ki/(pi)*i_*mdlG**2*mdlvev**(-3)*mdlaS*mdlcggHHH
      mdlGC25=-3.0_ki*i_*mdlvev**(-2)*mdlcHHHH*mdlMH**2
      mdlGC26=1.0_ki/(pi)*i_*mdlvev**(-2)*mdlaS*mdlcggHH
      mdlGC27=1.0_ki/(pi)*mdlG*mdlvev**(-2)*mdlaS*mdlcggHH
      mdlGC28=-1.0_ki/(pi)*i_*mdlG**2*mdlvev**(-2)*mdlaS*mdlcggHH
      mdlGC29=-3.0_ki*i_*mdlvev**(-1)*mdlcHHH*mdlMH**2
      mdlGC30=1.0_ki/(pi)*i_*mdlvev**(-1)*mdlaS*mdlcggH*mdlfloat2**(-1)
      mdlGC31=1.0_ki/(pi)*mdlG*mdlvev**(-1)*mdlaS*mdlcggH*mdlfloat2**(-1)
      mdlGC32=-1.0_ki/(pi)*i_*mdlG**2*mdlvev**(-1)*mdlaS*mdlcggH*mdlfloat5
      mdlGC33=-mdlsw**(-2)*mdlee**2*mdlvev*mdlfloat7
      mdlGC34=-i_*mdlsw**(-2)*mdlee**2*mdlvev*mdlfloat7
      mdlGC35=mdlsw**(-2)*mdlee**2*mdlvev*mdlfloat8**(-1)
      mdlGC36=-mdlsw**(-1)*mdlee**2*mdlvev*mdlfloat5
      mdlGC37=mdlsw**(-1)*mdlee**2*mdlvev*mdlfloat2**(-1)
      mdlGC38=-mdlcw**(-1)*mdlee**2*mdlvev*mdlfloat7-mdlcw*mdlsw**(-2)*mdlee**2&
      &*mdlvev*mdlfloat8**(-1)
      mdlGC39=mdlcw**(-1)*mdlee**2*mdlvev*mdlfloat8**(-1)-mdlcw*mdlsw**(-2)*mdl&
      &ee**2*mdlvev*mdlfloat8**(-1)
      mdlGC40=-mdlcw**(-1)*mdlee**2*mdlvev*mdlfloat7+mdlcw*mdlsw**(-2)*mdlee**2&
      &*mdlvev*mdlfloat8**(-1)
      mdlGC41=mdlcw**(-1)*mdlee**2*mdlvev*mdlfloat8**(-1)+mdlcw*mdlsw**(-2)*mdl&
      &ee**2*mdlvev*mdlfloat8**(-1)
      mdlGC42=-i_*mdlcw**(-2)*mdlsw**2*mdlee**2*mdlvev*mdlfloat8**(-1)-i_*mdlee&
      &**2*mdlvev*mdlfloat5-i_*mdlcw**2*mdlsw**(-2)*mdlee**2*mdlvev*mdlfloat8**&
      &(-1)
      mdlGC43=1.0_ki/(sqrt(2.0_ki))*i_*mdlyt*mdlcttH
      mdlGC44=3.0_ki*sqrt(2.0_ki)*i_*mdlvev**(-2)*mdlyt*mdlcttHHH
      mdlGC45=sqrt(2.0_ki)*i_*mdlvev**(-1)*mdlyt*mdlcttHH
end subroutine init_functions
!---#] subroutine init_functions:
!---#[ utility functions for model initialization:
   pure function ifpos(x0, x1, x2)
      implicit none
      real(ki), intent(in) :: x0, x1, x2
      real(ki) :: ifpos
      if (x0 > 0.0_ki) then
         ifpos = x1
      else
         ifpos = x2
      endif
   end  function ifpos
   pure function sort4(m1, m2, m3, m4, n)
      implicit none
      real(ki), intent(in) :: m1, m2, m3, m4
      integer, intent(in) :: n
      real(ki) :: sort4
      real(ki), dimension(4) :: m
      logical :: f
      integer :: i
      real(ki) :: tmp
      m(1) = m1
      m(2) = m2
      m(3) = m3
      m(4) = m4
      ! Bubble Sort
      do
         f = .false.
         do i=1,3
            if (abs(m(i)) .gt. abs(m(i+1))) then
               tmp = m(i)
               m(i) = m(i+1)
               m(i+1) = tmp
               f = .true.
            end if
         end do
         if (.not. f) exit
      end do
      sort4 = m(n)
   end  function sort4
!---#] utility functions for model initialization:
end module model
