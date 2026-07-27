* vim: ts=3:sw=3:expandtab:syntax=form

#define R2PREFACTOR "1"

#procedure ReduceDiagramR2(DIAG)
   #call shiftmomenta(`DIAG',0)
   Argument Spab, Spaa, Spbb, Spba;
      #Call shiftmomenta(`DIAG',0)
   EndArgument;
   Id fDUMMY1?{Spaa,Spab,Spbb,Spba}(vDUMMY1?, iDUMMY2?, vDUMMY3?) =
      fDUMMY1(vDUMMY1, iDUMMY2, vDUMMY3);
   ToTensor Functions, Q, ptens;
   If(count(ptens,1)==0) Multiply ptens;

   #switch `DIAG'
*---#[ Diagram group 0:
   #case 71
      #define r1 "-k3-k4"
      #define m1sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r2 "-k2+k5"
      #define m2sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r3 "-k2"
      #define m3sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r4 "0"
      #define m4sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r5 "-k3"
      #define m5sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #break
*---#] Diagram group 0:
*---#[ Diagram group 1:
   #case 23
   #case 59
      #define r1 "-k3"
      #define m1sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r2 "-k2+k4+k5"
      #define m2sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r3 "-k2+k5"
      #define m3sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r4 "-k2"
      #define m4sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r5 "0"
      #define m5sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #break
*---#] Diagram group 1:
*---#[ Diagram group 2:
   #case 69
      #define r1 "-k2+k4"
      #define m1sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r2 "-k3-k5"
      #define m2sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r3 "-k3"
      #define m3sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r4 "0"
      #define m4sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r5 "-k2"
      #define m5sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #break
*---#] Diagram group 2:
*---#[ Diagram group 3:
   #case 63
      #define r1 "-k3"
      #define m1sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r2 "-k2+k4+k5"
      #define m2sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r3 "-k2+k4"
      #define m3sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r4 "-k2"
      #define m4sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r5 "0"
      #define m5sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #break
*---#] Diagram group 3:
*---#[ Diagram group 4:
   #case 9
   #case 49
      #define r1 "-k2"
      #define m1sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r2 "-k3-k4-k5"
      #define m2sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r3 "-k3-k4"
      #define m3sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r4 "-k3"
      #define m4sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r5 "0"
      #define m5sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #break
*---#] Diagram group 4:
*---#[ Diagram group 5:
   #case 7
   #case 11
   #case 43
      #define r1 "-k2"
      #define m1sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r2 "-k3-k4-k5"
      #define m2sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r3 "-k3-k5"
      #define m3sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r4 "-k3"
      #define m4sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r5 "0"
      #define m5sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #break
*---#] Diagram group 5:
*---#[ Diagram group 6:
   #case 27
   #case 65
      #define r1 "-k3-k4"
      #define m1sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r2 "-k2+k5"
      #define m2sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r3 "-k2"
      #define m3sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r4 "0"
      #define m4sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r5 "-k4"
      #define m5sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #break
*---#] Diagram group 6:
*---#[ Diagram group 7:
   #case 25
   #case 61
      #define r1 "-k2+k3+k5"
      #define m1sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r2 "-k4"
      #define m2sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r3 "0"
      #define m3sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r4 "-k2"
      #define m4sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r5 "-k2+k5"
      #define m5sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #break
*---#] Diagram group 7:
*---#[ Diagram group 8:
   #case 51
      #define r1 "-k2"
      #define m1sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r2 "-k3-k4-k5"
      #define m2sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r3 "-k3-k4"
      #define m3sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r4 "-k4"
      #define m4sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r5 "0"
      #define m5sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #break
*---#] Diagram group 8:
*---#[ Diagram group 9:
   #case 1
   #case 5
   #case 13
   #case 37
      #define r1 "-k2"
      #define m1sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r2 "-k3-k4-k5"
      #define m2sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r3 "-k4-k5"
      #define m3sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r4 "-k4"
      #define m4sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r5 "0"
      #define m5sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #break
*---#] Diagram group 9:
*---#[ Diagram group 10:
   #case 45
      #define r1 "-k2"
      #define m1sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r2 "-k3-k4-k5"
      #define m2sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r3 "-k3-k5"
      #define m3sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r4 "-k5"
      #define m4sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r5 "0"
      #define m5sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #break
*---#] Diagram group 10:
*---#[ Diagram group 11:
   #case 15
   #case 39
      #define r1 "-k2"
      #define m1sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r2 "-k3-k4-k5"
      #define m2sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r3 "-k4-k5"
      #define m3sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r4 "-k5"
      #define m4sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #define r5 "0"
      #define m5sq "(mdlMT)^2-i_*(mdlWT*mdlMT)"
      #break
*---#] Diagram group 11:
   #endswitch
   #switch `DIAG'
*---#[ Diagram group 0:
*------#[ Diagram 71:
   #case 71
      #call ReduceR2N5
      #break
*------#] Diagram 71:
*---#] Diagram group 0:
*---#[ Diagram group 1:
*------#[ Diagram 23:
   #case 23
      #call ReduceR2N4(`r1',`r2',`r4',`r5')
      #break
*------#] Diagram 23:
*------#[ Diagram 59:
   #case 59
      #call ReduceR2N5
      #break
*------#] Diagram 59:
*---#] Diagram group 1:
*---#[ Diagram group 2:
*------#[ Diagram 69:
   #case 69
      #call ReduceR2N5
      #break
*------#] Diagram 69:
*---#] Diagram group 2:
*---#[ Diagram group 3:
*------#[ Diagram 63:
   #case 63
      #call ReduceR2N5
      #break
*------#] Diagram 63:
*---#] Diagram group 3:
*---#[ Diagram group 4:
*------#[ Diagram 9:
   #case 9
      #call ReduceR2N4(`r1',`r2',`r3',`r5')
      #break
*------#] Diagram 9:
*------#[ Diagram 49:
   #case 49
      #call ReduceR2N5
      #break
*------#] Diagram 49:
*---#] Diagram group 4:
*---#[ Diagram group 5:
*------#[ Diagram 7:
   #case 7
      #call ReduceR2N4(`r1',`r2',`r3',`r5')
      #break
*------#] Diagram 7:
*------#[ Diagram 11:
   #case 11
      #call ReduceR2N4(`r1',`r2',`r4',`r5')
      #break
*------#] Diagram 11:
*------#[ Diagram 43:
   #case 43
      #call ReduceR2N5
      #break
*------#] Diagram 43:
*---#] Diagram group 5:
*---#[ Diagram group 6:
*------#[ Diagram 27:
   #case 27
      #call ReduceR2N4(`r1',`r2',`r3',`r4')
      #break
*------#] Diagram 27:
*------#[ Diagram 65:
   #case 65
      #call ReduceR2N5
      #break
*------#] Diagram 65:
*---#] Diagram group 6:
*---#[ Diagram group 7:
*------#[ Diagram 25:
   #case 25
      #call ReduceR2N4(`r1',`r2',`r3',`r4')
      #break
*------#] Diagram 25:
*------#[ Diagram 61:
   #case 61
      #call ReduceR2N5
      #break
*------#] Diagram 61:
*---#] Diagram group 7:
*---#[ Diagram group 8:
*------#[ Diagram 51:
   #case 51
      #call ReduceR2N5
      #break
*------#] Diagram 51:
*---#] Diagram group 8:
*---#[ Diagram group 9:
*------#[ Diagram 1:
   #case 1
      #call ReduceR2N3(`r1',`m1sq',`r2',`m2sq',`r5',`m5sq')
      #break
*------#] Diagram 1:
*------#[ Diagram 5:
   #case 5
      #call ReduceR2N4(`r1',`r2',`r3',`r5')
      #break
*------#] Diagram 5:
*------#[ Diagram 13:
   #case 13
      #call ReduceR2N4(`r1',`r2',`r4',`r5')
      #break
*------#] Diagram 13:
*------#[ Diagram 37:
   #case 37
      #call ReduceR2N5
      #break
*------#] Diagram 37:
*---#] Diagram group 9:
*---#[ Diagram group 10:
*------#[ Diagram 45:
   #case 45
      #call ReduceR2N5
      #break
*------#] Diagram 45:
*---#] Diagram group 10:
*---#[ Diagram group 11:
*------#[ Diagram 15:
   #case 15
      #call ReduceR2N4(`r1',`r2',`r4',`r5')
      #break
*------#] Diagram 15:
*------#[ Diagram 39:
   #case 39
      #call ReduceR2N5
      #break
*------#] Diagram 39:
*---#] Diagram group 11:
   #endswitch

   Id Qt2 = 0;
   Id eps = 0;

   Id fDUMMY1?{Spaa,Spab,Spbb,Spba}(vDUMMY1?, 0, vDUMMY3?) = 0;
   #call SpContractMetrics
   #call SpContract
   #call SpOpen(`LIGHTLIKE')
#endprocedure
