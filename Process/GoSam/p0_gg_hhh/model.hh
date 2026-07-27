* vim: syntax=form:ts=3:sw=3

* This file has been generated from the FeynRule model files
* in ../../ggHHH_HEFT_UFO

*---#[ Symbol Definitions:
*---#[ Coupling Orders:
AutoDeclare Symbols RK,isNP,V,CTV;
Symbol XNPorder,XQLorder,Xkeep;
*---#] Coupling Orders:
*---#[ Parameters:
Symbols
      mdlZERO,mdlcHHH,mdlcHHHH,mdlcttH,mdlcttHH,mdlcttHHH,mdlcggH,
      mdlcggHH,mdlcggHHH,mdlaEWM1,mdlaS,mdlymt,mdlMZ,mdlMW,mdlMT,mdlMH
      ,mdlWZ,mdlWW,mdlWT,mdlWH,mdlaEW,mdlsw2,mdlG,mdlye,mdlym,mdlytau,
      mdlyup,mdlyc,mdlydo,mdlys,mdlyb,mdlcw,mdlsw,mdlee,mdlg1,mdlgw,
      mdlvev,mdllam,mdlyt,mdlmuH,mdlGC1,mdlGC2,mdlGC3,mdlGC4,mdlGC5,
      mdlGC6,mdlGC7,mdlGC8,mdlGC9,mdlGC10,mdlGC11,mdlGC12,mdlGC13,
      mdlGC14,mdlGC15,mdlGC16,mdlGC17,mdlGC18,mdlGC19,mdlGC20,mdlGC21,
      mdlGC22,mdlGC23,mdlGC24,mdlGC25,mdlGC26,mdlGC27,mdlGC28,mdlGC29,
      mdlGC30,mdlGC31,mdlGC32,mdlGC33,mdlGC34,mdlGC35,mdlGC36,mdlGC37,
      mdlGC38,mdlGC39,mdlGC40,mdlGC41,mdlGC42,mdlGC43,mdlGC44,mdlGC45;
Symbols
      mdlfloat1,mdlfloat2,mdlfloat3,mdlfloat4,mdlfloat5,mdlfloat6,
      mdlfloat7,mdlfloat8;
AutoDeclare Indices ModelDummyIndex, MDLIndex;
*---#] Parameters:
*---#[ Auxilliary Symbols:
Vectors vec1, ..., vec7;
*---#] Auxilliary Symbols:
*---#] Symbol Definitions:
#Define USEVERTEXPROC "1"
*---#[ Procedure ReplaceVertices :
#Procedure ReplaceVertices
*---#[ (V_1) H -- H -- H -- H Vertex:
Identify Once vertex(iv?, V_1,
   idx1?,0,vec1?,idx1L0?,1,idx1C1?,
   idx2?,0,vec2?,idx2L0?,1,idx2C1?,
   idx3?,0,vec3?,idx3L0?,1,idx3C1?,
   idx4?,0,vec4?,idx4L0?,1,idx4C1?) =
   + mdlGC25;
Sum MDLIndex1;
*---#] (V_1) H -- H -- H -- H Vertex:
*---#[ (V_2) H -- H -- H Vertex:
Identify Once vertex(iv?, V_2,
   idx1?,0,vec1?,idx1L0?,1,idx1C1?,
   idx2?,0,vec2?,idx2L0?,1,idx2C1?,
   idx3?,0,vec3?,idx3L0?,1,idx3C1?) =
   + mdlGC29;
Sum MDLIndex1;
*---#] (V_2) H -- H -- H Vertex:
*---#[ (V_3) g -- g -- H -- H -- H Vertex:
Identify Once vertex(iv?, V_3,
   idx1?,2,vec1?,idx1L2?,8,idx1C8?,
   idx2?,2,vec2?,idx2L2?,8,idx2C8?,
   idx3?,0,vec3?,idx3L0?,1,idx3C1?,
   idx4?,0,vec4?,idx4L0?,1,idx4C1?,
   idx5?,0,vec5?,idx5L0?,1,idx5C1?) =
  XQLorder^1 * (
   + mdlGC22 * (
      dcolor8(idx1C8,idx2C8)*((-vec2(idx1L2))*(-vec1(idx2L2))-(-vec1(
      MDLIndex1))*(-vec2(MDLIndex1))*d(idx1L2,idx2L2))
   )
);
Sum MDLIndex1;
*---#] (V_3) g -- g -- H -- H -- H Vertex:
*---#[ (V_4) g -- g -- H -- H Vertex:
Identify Once vertex(iv?, V_4,
   idx1?,2,vec1?,idx1L2?,8,idx1C8?,
   idx2?,2,vec2?,idx2L2?,8,idx2C8?,
   idx3?,0,vec3?,idx3L0?,1,idx3C1?,
   idx4?,0,vec4?,idx4L0?,1,idx4C1?) =
  XQLorder^1 * (
   + mdlGC26 * (
      dcolor8(idx1C8,idx2C8)*((-vec2(idx1L2))*(-vec1(idx2L2))-(-vec1(
      MDLIndex1))*(-vec2(MDLIndex1))*d(idx1L2,idx2L2))
   )
);
Sum MDLIndex1;
*---#] (V_4) g -- g -- H -- H Vertex:
*---#[ (V_5) g -- g -- H Vertex:
Identify Once vertex(iv?, V_5,
   idx1?,2,vec1?,idx1L2?,8,idx1C8?,
   idx2?,2,vec2?,idx2L2?,8,idx2C8?,
   idx3?,0,vec3?,idx3L0?,1,idx3C1?) =
  XQLorder^1 * (
   + mdlGC30 * (
      dcolor8(idx1C8,idx2C8)*((-vec2(idx1L2))*(-vec1(idx2L2))-(-vec1(
      MDLIndex1))*(-vec2(MDLIndex1))*d(idx1L2,idx2L2))
   )
);
Sum MDLIndex1;
*---#] (V_5) g -- g -- H Vertex:
*---#[ (V_6) ghA -- ghWm~ -- W- Vertex:
Identify Once vertex(iv?, V_6,
   idx1?,0,vec1?,idx1L0?,1,idx1C1?,
   idx2?,0,vec2?,idx2L0?,1,idx2C1?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC3 * (
      -vec2(idx3L2)-vec3(idx3L2)
   );
Sum MDLIndex1;
*---#] (V_6) ghA -- ghWm~ -- W- Vertex:
*---#[ (V_7) ghA -- ghWp~ -- W+ Vertex:
Identify Once vertex(iv?, V_7,
   idx1?,0,vec1?,idx1L0?,1,idx1C1?,
   idx2?,0,vec2?,idx2L0?,1,idx2C1?,
   idx3?,-2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC4 * (
      -vec2(idx3L2)-vec3(idx3L2)
   );
Sum MDLIndex1;
*---#] (V_7) ghA -- ghWp~ -- W+ Vertex:
*---#[ (V_8) ghWm -- ghA~ -- G+ Vertex:
Identify Once vertex(iv?, V_8,
   idx1?,0,vec1?,idx1L0?,1,idx1C1?,
   idx2?,0,vec2?,idx2L0?,1,idx2C1?,
   idx3?,0,vec3?,idx3L0?,1,idx3C1?) =
   + mdlGC37;
Sum MDLIndex1;
*---#] (V_8) ghWm -- ghA~ -- G+ Vertex:
*---#[ (V_9) ghWm -- ghA~ -- W+ Vertex:
Identify Once vertex(iv?, V_9,
   idx1?,0,vec1?,idx1L0?,1,idx1C1?,
   idx2?,0,vec2?,idx2L0?,1,idx2C1?,
   idx3?,-2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC3 * (
      -vec2(idx3L2)-vec3(idx3L2)
   );
Sum MDLIndex1;
*---#] (V_9) ghWm -- ghA~ -- W+ Vertex:
*---#[ (V_10) ghWm -- ghWm~ -- G0 Vertex:
Identify Once vertex(iv?, V_10,
   idx1?,0,vec1?,idx1L0?,1,idx1C1?,
   idx2?,0,vec2?,idx2L0?,1,idx2C1?,
   idx3?,0,vec3?,idx3L0?,1,idx3C1?) =
   + mdlGC33;
Sum MDLIndex1;
*---#] (V_10) ghWm -- ghWm~ -- G0 Vertex:
*---#[ (V_11) ghWm -- ghWm~ -- H Vertex:
Identify Once vertex(iv?, V_11,
   idx1?,0,vec1?,idx1L0?,1,idx1C1?,
   idx2?,0,vec2?,idx2L0?,1,idx2C1?,
   idx3?,0,vec3?,idx3L0?,1,idx3C1?) =
   + mdlGC34;
Sum MDLIndex1;
*---#] (V_11) ghWm -- ghWm~ -- H Vertex:
*---#[ (V_12) ghWm -- ghWm~ -- a Vertex:
Identify Once vertex(iv?, V_12,
   idx1?,0,vec1?,idx1L0?,1,idx1C1?,
   idx2?,0,vec2?,idx2L0?,1,idx2C1?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC4 * (
      -vec2(idx3L2)-vec3(idx3L2)
   );
Sum MDLIndex1;
*---#] (V_12) ghWm -- ghWm~ -- a Vertex:
*---#[ (V_13) ghWm -- ghWm~ -- Z Vertex:
Identify Once vertex(iv?, V_13,
   idx1?,0,vec1?,idx1L0?,1,idx1C1?,
   idx2?,0,vec2?,idx2L0?,1,idx2C1?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC13 * (
      -vec2(idx3L2)-vec3(idx3L2)
   );
Sum MDLIndex1;
*---#] (V_13) ghWm -- ghWm~ -- Z Vertex:
*---#[ (V_14) ghWm -- ghZ~ -- G+ Vertex:
Identify Once vertex(iv?, V_14,
   idx1?,0,vec1?,idx1L0?,1,idx1C1?,
   idx2?,0,vec2?,idx2L0?,1,idx2C1?,
   idx3?,0,vec3?,idx3L0?,1,idx3C1?) =
   + mdlGC40;
Sum MDLIndex1;
*---#] (V_14) ghWm -- ghZ~ -- G+ Vertex:
*---#[ (V_15) ghWm -- ghZ~ -- W+ Vertex:
Identify Once vertex(iv?, V_15,
   idx1?,0,vec1?,idx1L0?,1,idx1C1?,
   idx2?,0,vec2?,idx2L0?,1,idx2C1?,
   idx3?,-2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC12 * (
      -vec2(idx3L2)-vec3(idx3L2)
   );
Sum MDLIndex1;
*---#] (V_15) ghWm -- ghZ~ -- W+ Vertex:
*---#[ (V_16) ghWp -- ghA~ -- G- Vertex:
Identify Once vertex(iv?, V_16,
   idx1?,0,vec1?,idx1L0?,1,idx1C1?,
   idx2?,0,vec2?,idx2L0?,1,idx2C1?,
   idx3?,0,vec3?,idx3L0?,1,idx3C1?) =
   + mdlGC36;
Sum MDLIndex1;
*---#] (V_16) ghWp -- ghA~ -- G- Vertex:
*---#[ (V_17) ghWp -- ghA~ -- W- Vertex:
Identify Once vertex(iv?, V_17,
   idx1?,0,vec1?,idx1L0?,1,idx1C1?,
   idx2?,0,vec2?,idx2L0?,1,idx2C1?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC4 * (
      -vec2(idx3L2)-vec3(idx3L2)
   );
Sum MDLIndex1;
*---#] (V_17) ghWp -- ghA~ -- W- Vertex:
*---#[ (V_18) ghWp -- ghWp~ -- G0 Vertex:
Identify Once vertex(iv?, V_18,
   idx1?,0,vec1?,idx1L0?,1,idx1C1?,
   idx2?,0,vec2?,idx2L0?,1,idx2C1?,
   idx3?,0,vec3?,idx3L0?,1,idx3C1?) =
   + mdlGC35;
Sum MDLIndex1;
*---#] (V_18) ghWp -- ghWp~ -- G0 Vertex:
*---#[ (V_19) ghWp -- ghWp~ -- H Vertex:
Identify Once vertex(iv?, V_19,
   idx1?,0,vec1?,idx1L0?,1,idx1C1?,
   idx2?,0,vec2?,idx2L0?,1,idx2C1?,
   idx3?,0,vec3?,idx3L0?,1,idx3C1?) =
   + mdlGC34;
Sum MDLIndex1;
*---#] (V_19) ghWp -- ghWp~ -- H Vertex:
*---#[ (V_20) ghWp -- ghWp~ -- a Vertex:
Identify Once vertex(iv?, V_20,
   idx1?,0,vec1?,idx1L0?,1,idx1C1?,
   idx2?,0,vec2?,idx2L0?,1,idx2C1?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC3 * (
      -vec2(idx3L2)-vec3(idx3L2)
   );
Sum MDLIndex1;
*---#] (V_20) ghWp -- ghWp~ -- a Vertex:
*---#[ (V_21) ghWp -- ghWp~ -- Z Vertex:
Identify Once vertex(iv?, V_21,
   idx1?,0,vec1?,idx1L0?,1,idx1C1?,
   idx2?,0,vec2?,idx2L0?,1,idx2C1?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC12 * (
      -vec2(idx3L2)-vec3(idx3L2)
   );
Sum MDLIndex1;
*---#] (V_21) ghWp -- ghWp~ -- Z Vertex:
*---#[ (V_22) ghWp -- ghZ~ -- G- Vertex:
Identify Once vertex(iv?, V_22,
   idx1?,0,vec1?,idx1L0?,1,idx1C1?,
   idx2?,0,vec2?,idx2L0?,1,idx2C1?,
   idx3?,0,vec3?,idx3L0?,1,idx3C1?) =
   + mdlGC39;
Sum MDLIndex1;
*---#] (V_22) ghWp -- ghZ~ -- G- Vertex:
*---#[ (V_23) ghWp -- ghZ~ -- W- Vertex:
Identify Once vertex(iv?, V_23,
   idx1?,0,vec1?,idx1L0?,1,idx1C1?,
   idx2?,0,vec2?,idx2L0?,1,idx2C1?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC13 * (
      -vec2(idx3L2)-vec3(idx3L2)
   );
Sum MDLIndex1;
*---#] (V_23) ghWp -- ghZ~ -- W- Vertex:
*---#[ (V_24) ghZ -- ghWm~ -- G- Vertex:
Identify Once vertex(iv?, V_24,
   idx1?,0,vec1?,idx1L0?,1,idx1C1?,
   idx2?,0,vec2?,idx2L0?,1,idx2C1?,
   idx3?,0,vec3?,idx3L0?,1,idx3C1?) =
   + mdlGC41;
Sum MDLIndex1;
*---#] (V_24) ghZ -- ghWm~ -- G- Vertex:
*---#[ (V_25) ghZ -- ghWm~ -- W- Vertex:
Identify Once vertex(iv?, V_25,
   idx1?,0,vec1?,idx1L0?,1,idx1C1?,
   idx2?,0,vec2?,idx2L0?,1,idx2C1?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC12 * (
      -vec2(idx3L2)-vec3(idx3L2)
   );
Sum MDLIndex1;
*---#] (V_25) ghZ -- ghWm~ -- W- Vertex:
*---#[ (V_26) ghZ -- ghWp~ -- G+ Vertex:
Identify Once vertex(iv?, V_26,
   idx1?,0,vec1?,idx1L0?,1,idx1C1?,
   idx2?,0,vec2?,idx2L0?,1,idx2C1?,
   idx3?,0,vec3?,idx3L0?,1,idx3C1?) =
   + mdlGC38;
Sum MDLIndex1;
*---#] (V_26) ghZ -- ghWp~ -- G+ Vertex:
*---#[ (V_27) ghZ -- ghWp~ -- W+ Vertex:
Identify Once vertex(iv?, V_27,
   idx1?,0,vec1?,idx1L0?,1,idx1C1?,
   idx2?,0,vec2?,idx2L0?,1,idx2C1?,
   idx3?,-2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC13 * (
      -vec2(idx3L2)-vec3(idx3L2)
   );
Sum MDLIndex1;
*---#] (V_27) ghZ -- ghWp~ -- W+ Vertex:
*---#[ (V_28) ghZ -- ghZ~ -- H Vertex:
Identify Once vertex(iv?, V_28,
   idx1?,0,vec1?,idx1L0?,1,idx1C1?,
   idx2?,0,vec2?,idx2L0?,1,idx2C1?,
   idx3?,0,vec3?,idx3L0?,1,idx3C1?) =
   + mdlGC42;
Sum MDLIndex1;
*---#] (V_28) ghZ -- ghZ~ -- H Vertex:
*---#[ (V_29) t~ -- t -- H Vertex:
Identify Once vertex(iv?, V_29,
   idx1?,1,vec1?,idx1L1?,3,idx1C3?,
   idx2?,-1,vec2?,idx2L1?,-3,idx2C3?,
   idx3?,0,vec3?,idx3L0?,1,idx3C1?) =
   + mdlGC43 * (
      dcolor(idx1C3,idx2C3)*NCContainer(1,idx2L1,idx1L1)
   );
Sum MDLIndex1;
*---#] (V_29) t~ -- t -- H Vertex:
*---#[ (V_30) t~ -- t -- H -- H -- H Vertex:
Identify Once vertex(iv?, V_30,
   idx1?,1,vec1?,idx1L1?,3,idx1C3?,
   idx2?,-1,vec2?,idx2L1?,-3,idx2C3?,
   idx3?,0,vec3?,idx3L0?,1,idx3C1?,
   idx4?,0,vec4?,idx4L0?,1,idx4C1?,
   idx5?,0,vec5?,idx5L0?,1,idx5C1?) =
   + mdlGC44 * (
      dcolor(idx1C3,idx2C3)*NCContainer(1,idx2L1,idx1L1)
   );
Sum MDLIndex1;
*---#] (V_30) t~ -- t -- H -- H -- H Vertex:
*---#[ (V_31) t~ -- t -- H -- H Vertex:
Identify Once vertex(iv?, V_31,
   idx1?,1,vec1?,idx1L1?,3,idx1C3?,
   idx2?,-1,vec2?,idx2L1?,-3,idx2C3?,
   idx3?,0,vec3?,idx3L0?,1,idx3C1?,
   idx4?,0,vec4?,idx4L0?,1,idx4C1?) =
   + mdlGC45 * (
      dcolor(idx1C3,idx2C3)*NCContainer(1,idx2L1,idx1L1)
   );
Sum MDLIndex1;
*---#] (V_31) t~ -- t -- H -- H Vertex:
*---#[ (V_32) ghG -- ghG~ -- g Vertex:
Identify Once vertex(iv?, V_32,
   idx1?,0,vec1?,idx1L0?,8,idx1C8?,
   idx2?,0,vec2?,idx2L0?,8,idx2C8?,
   idx3?,2,vec3?,idx3L2?,8,idx3C8?) =
   + mdlGC6 * (
      f(idx1C8,idx2C8,idx3C8)*(-vec2(idx3L2)-vec3(idx3L2))
   );
Sum MDLIndex1;
*---#] (V_32) ghG -- ghG~ -- g Vertex:
*---#[ (V_33) g -- g -- g Vertex:
Identify Once vertex(iv?, V_33,
   idx1?,2,vec1?,idx1L2?,8,idx1C8?,
   idx2?,2,vec2?,idx2L2?,8,idx2C8?,
   idx3?,2,vec3?,idx3L2?,8,idx3C8?) =
   + mdlGC6 * (
      f(idx1C8,idx2C8,idx3C8)*((-vec1(idx3L2))*d(idx1L2,idx2L2)-(-vec2
      (idx3L2))*d(idx1L2,idx2L2)-(-vec1(idx2L2))*d(idx1L2,idx3L2)+(-
      vec3(idx2L2))*d(idx1L2,idx3L2)+(-vec2(idx1L2))*d(idx2L2,idx3L2)-
      (-vec3(idx1L2))*d(idx2L2,idx3L2))
   );
Sum MDLIndex1;
*---#] (V_33) g -- g -- g Vertex:
*---#[ (V_34) g -- g -- g -- g Vertex:
Identify Once vertex(iv?, V_34,
   idx1?,2,vec1?,idx1L2?,8,idx1C8?,
   idx2?,2,vec2?,idx2L2?,8,idx2C8?,
   idx3?,2,vec3?,idx3L2?,8,idx3C8?,
   idx4?,2,vec4?,idx4L2?,8,idx4C8?) =
   + mdlGC8 * (
      f(MDLIndex1,idx1C8,idx2C8)*f(idx3C8,idx4C8,MDLIndex1)*(d(idx1L2,
      idx4L2)*d(idx2L2,idx3L2)-d(idx1L2,idx3L2)*d(idx2L2,idx4L2))
   )
   + mdlGC8 * (
      f(MDLIndex1,idx1C8,idx3C8)*f(idx2C8,idx4C8,MDLIndex1)*(d(idx1L2,
      idx4L2)*d(idx2L2,idx3L2)-d(idx1L2,idx2L2)*d(idx3L2,idx4L2))
   )
   + mdlGC8 * (
      f(MDLIndex1,idx1C8,idx4C8)*f(idx2C8,idx3C8,MDLIndex1)*(d(idx1L2,
      idx3L2)*d(idx2L2,idx4L2)-d(idx1L2,idx2L2)*d(idx3L2,idx4L2))
   );
Sum MDLIndex1;
*---#] (V_34) g -- g -- g -- g Vertex:
*---#[ (V_35) g -- g -- g -- H -- H -- H Vertex:
Identify Once vertex(iv?, V_35,
   idx1?,2,vec1?,idx1L2?,8,idx1C8?,
   idx2?,2,vec2?,idx2L2?,8,idx2C8?,
   idx3?,2,vec3?,idx3L2?,8,idx3C8?,
   idx4?,0,vec4?,idx4L0?,1,idx4C1?,
   idx5?,0,vec5?,idx5L0?,1,idx5C1?,
   idx6?,0,vec6?,idx6L0?,1,idx6C1?) =
  XQLorder^1 * (
   + mdlGC23 * (
      f(idx1C8,idx2C8,idx3C8)*((-vec1(idx3L2))*d(idx1L2,idx2L2)-(-vec2
      (idx3L2))*d(idx1L2,idx2L2)-(-vec1(idx2L2))*d(idx1L2,idx3L2)+(-
      vec3(idx2L2))*d(idx1L2,idx3L2)+(-vec2(idx1L2))*d(idx2L2,idx3L2)-
      (-vec3(idx1L2))*d(idx2L2,idx3L2))
   )
);
Sum MDLIndex1;
*---#] (V_35) g -- g -- g -- H -- H -- H Vertex:
*---#[ (V_36) g -- g -- g -- H -- H Vertex:
Identify Once vertex(iv?, V_36,
   idx1?,2,vec1?,idx1L2?,8,idx1C8?,
   idx2?,2,vec2?,idx2L2?,8,idx2C8?,
   idx3?,2,vec3?,idx3L2?,8,idx3C8?,
   idx4?,0,vec4?,idx4L0?,1,idx4C1?,
   idx5?,0,vec5?,idx5L0?,1,idx5C1?) =
  XQLorder^1 * (
   + mdlGC27 * (
      f(idx1C8,idx2C8,idx3C8)*((-vec1(idx3L2))*d(idx1L2,idx2L2)-(-vec2
      (idx3L2))*d(idx1L2,idx2L2)-(-vec1(idx2L2))*d(idx1L2,idx3L2)+(-
      vec3(idx2L2))*d(idx1L2,idx3L2)+(-vec2(idx1L2))*d(idx2L2,idx3L2)-
      (-vec3(idx1L2))*d(idx2L2,idx3L2))
   )
);
Sum MDLIndex1;
*---#] (V_36) g -- g -- g -- H -- H Vertex:
*---#[ (V_37) g -- g -- g -- H Vertex:
Identify Once vertex(iv?, V_37,
   idx1?,2,vec1?,idx1L2?,8,idx1C8?,
   idx2?,2,vec2?,idx2L2?,8,idx2C8?,
   idx3?,2,vec3?,idx3L2?,8,idx3C8?,
   idx4?,0,vec4?,idx4L0?,1,idx4C1?) =
  XQLorder^1 * (
   + mdlGC31 * (
      f(idx1C8,idx2C8,idx3C8)*((-vec1(idx3L2))*d(idx1L2,idx2L2)-(-vec2
      (idx3L2))*d(idx1L2,idx2L2)-(-vec1(idx2L2))*d(idx1L2,idx3L2)+(-
      vec3(idx2L2))*d(idx1L2,idx3L2)+(-vec2(idx1L2))*d(idx2L2,idx3L2)-
      (-vec3(idx1L2))*d(idx2L2,idx3L2))
   )
);
Sum MDLIndex1;
*---#] (V_37) g -- g -- g -- H Vertex:
*---#[ (V_38) g -- g -- g -- g -- H -- H -- H Vertex:
Identify Once vertex(iv?, V_38,
   idx1?,2,vec1?,idx1L2?,8,idx1C8?,
   idx2?,2,vec2?,idx2L2?,8,idx2C8?,
   idx3?,2,vec3?,idx3L2?,8,idx3C8?,
   idx4?,2,vec4?,idx4L2?,8,idx4C8?,
   idx5?,0,vec5?,idx5L0?,1,idx5C1?,
   idx6?,0,vec6?,idx6L0?,1,idx6C1?,
   idx7?,0,vec7?,idx7L0?,1,idx7C1?) =
  XQLorder^1 * (
   + mdlGC24 * (
      f(MDLIndex1,idx1C8,idx2C8)*f(idx3C8,idx4C8,MDLIndex1)*(d(idx1L2,
      idx4L2)*d(idx2L2,idx3L2)-d(idx1L2,idx3L2)*d(idx2L2,idx4L2))
   )
   + mdlGC24 * (
      f(MDLIndex1,idx1C8,idx3C8)*f(idx2C8,idx4C8,MDLIndex1)*(d(idx1L2,
      idx4L2)*d(idx2L2,idx3L2)-d(idx1L2,idx2L2)*d(idx3L2,idx4L2))
   )
   + mdlGC24 * (
      f(MDLIndex1,idx1C8,idx4C8)*f(idx2C8,idx3C8,MDLIndex1)*(d(idx1L2,
      idx3L2)*d(idx2L2,idx4L2)-d(idx1L2,idx2L2)*d(idx3L2,idx4L2))
   )
);
Sum MDLIndex1;
*---#] (V_38) g -- g -- g -- g -- H -- H -- H Vertex:
*---#[ (V_39) g -- g -- g -- g -- H -- H Vertex:
Identify Once vertex(iv?, V_39,
   idx1?,2,vec1?,idx1L2?,8,idx1C8?,
   idx2?,2,vec2?,idx2L2?,8,idx2C8?,
   idx3?,2,vec3?,idx3L2?,8,idx3C8?,
   idx4?,2,vec4?,idx4L2?,8,idx4C8?,
   idx5?,0,vec5?,idx5L0?,1,idx5C1?,
   idx6?,0,vec6?,idx6L0?,1,idx6C1?) =
  XQLorder^1 * (
   + mdlGC28 * (
      f(MDLIndex1,idx1C8,idx2C8)*f(idx3C8,idx4C8,MDLIndex1)*(d(idx1L2,
      idx4L2)*d(idx2L2,idx3L2)-d(idx1L2,idx3L2)*d(idx2L2,idx4L2))
   )
   + mdlGC28 * (
      f(MDLIndex1,idx1C8,idx3C8)*f(idx2C8,idx4C8,MDLIndex1)*(d(idx1L2,
      idx4L2)*d(idx2L2,idx3L2)-d(idx1L2,idx2L2)*d(idx3L2,idx4L2))
   )
   + mdlGC28 * (
      f(MDLIndex1,idx1C8,idx4C8)*f(idx2C8,idx3C8,MDLIndex1)*(d(idx1L2,
      idx3L2)*d(idx2L2,idx4L2)-d(idx1L2,idx2L2)*d(idx3L2,idx4L2))
   )
);
Sum MDLIndex1;
*---#] (V_39) g -- g -- g -- g -- H -- H Vertex:
*---#[ (V_40) g -- g -- g -- g -- H Vertex:
Identify Once vertex(iv?, V_40,
   idx1?,2,vec1?,idx1L2?,8,idx1C8?,
   idx2?,2,vec2?,idx2L2?,8,idx2C8?,
   idx3?,2,vec3?,idx3L2?,8,idx3C8?,
   idx4?,2,vec4?,idx4L2?,8,idx4C8?,
   idx5?,0,vec5?,idx5L0?,1,idx5C1?) =
  XQLorder^1 * (
   + mdlGC32 * (
      f(MDLIndex1,idx1C8,idx2C8)*f(idx3C8,idx4C8,MDLIndex1)*(d(idx1L2,
      idx4L2)*d(idx2L2,idx3L2)-d(idx1L2,idx3L2)*d(idx2L2,idx4L2))
   )
   + mdlGC32 * (
      f(MDLIndex1,idx1C8,idx3C8)*f(idx2C8,idx4C8,MDLIndex1)*(d(idx1L2,
      idx4L2)*d(idx2L2,idx3L2)-d(idx1L2,idx2L2)*d(idx3L2,idx4L2))
   )
   + mdlGC32 * (
      f(MDLIndex1,idx1C8,idx4C8)*f(idx2C8,idx3C8,MDLIndex1)*(d(idx1L2,
      idx3L2)*d(idx2L2,idx4L2)-d(idx1L2,idx2L2)*d(idx3L2,idx4L2))
   )
);
Sum MDLIndex1;
*---#] (V_40) g -- g -- g -- g -- H Vertex:
*---#[ (V_41) a -- W- -- W+ Vertex:
Identify Once vertex(iv?, V_41,
   idx1?,2,vec1?,idx1L2?,1,idx1C1?,
   idx2?,2,vec2?,idx2L2?,1,idx2C1?,
   idx3?,-2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC4 * (
      (-vec1(idx3L2))*d(idx1L2,idx2L2)-(-vec2(idx3L2))*d(idx1L2,idx2L2
      )-(-vec1(idx2L2))*d(idx1L2,idx3L2)+(-vec3(idx2L2))*d(idx1L2,
      idx3L2)+(-vec2(idx1L2))*d(idx2L2,idx3L2)-(-vec3(idx1L2))*d(
      idx2L2,idx3L2)
   );
Sum MDLIndex1;
*---#] (V_41) a -- W- -- W+ Vertex:
*---#[ (V_42) a -- a -- W- -- W+ Vertex:
Identify Once vertex(iv?, V_42,
   idx1?,2,vec1?,idx1L2?,1,idx1C1?,
   idx2?,2,vec2?,idx2L2?,1,idx2C1?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?,
   idx4?,-2,vec4?,idx4L2?,1,idx4C1?) =
   + mdlGC5 * (
      d(idx1L2,idx4L2)*d(idx2L2,idx3L2)+d(idx1L2,idx3L2)*d(idx2L2,
      idx4L2)-2*d(idx1L2,idx2L2)*d(idx3L2,idx4L2)
   );
Sum MDLIndex1;
*---#] (V_42) a -- a -- W- -- W+ Vertex:
*---#[ (V_43) W- -- W+ -- Z Vertex:
Identify Once vertex(iv?, V_43,
   idx1?,2,vec1?,idx1L2?,1,idx1C1?,
   idx2?,-2,vec2?,idx2L2?,1,idx2C1?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC13 * (
      (-vec1(idx3L2))*d(idx1L2,idx2L2)-(-vec2(idx3L2))*d(idx1L2,idx2L2
      )-(-vec1(idx2L2))*d(idx1L2,idx3L2)+(-vec3(idx2L2))*d(idx1L2,
      idx3L2)+(-vec2(idx1L2))*d(idx2L2,idx3L2)-(-vec3(idx1L2))*d(
      idx2L2,idx3L2)
   );
Sum MDLIndex1;
*---#] (V_43) W- -- W+ -- Z Vertex:
*---#[ (V_44) W- -- W- -- W+ -- W+ Vertex:
Identify Once vertex(iv?, V_44,
   idx1?,2,vec1?,idx1L2?,1,idx1C1?,
   idx2?,2,vec2?,idx2L2?,1,idx2C1?,
   idx3?,-2,vec3?,idx3L2?,1,idx3C1?,
   idx4?,-2,vec4?,idx4L2?,1,idx4C1?) =
   + mdlGC9 * (
      d(idx1L2,idx4L2)*d(idx2L2,idx3L2)+d(idx1L2,idx3L2)*d(idx2L2,
      idx4L2)-2*d(idx1L2,idx2L2)*d(idx3L2,idx4L2)
   );
Sum MDLIndex1;
*---#] (V_44) W- -- W- -- W+ -- W+ Vertex:
*---#[ (V_45) a -- W- -- W+ -- Z Vertex:
Identify Once vertex(iv?, V_45,
   idx1?,2,vec1?,idx1L2?,1,idx1C1?,
   idx2?,2,vec2?,idx2L2?,1,idx2C1?,
   idx3?,-2,vec3?,idx3L2?,1,idx3C1?,
   idx4?,2,vec4?,idx4L2?,1,idx4C1?) =
   + mdlGC14 * (
      d(idx1L2,idx4L2)*d(idx2L2,idx3L2)-d(idx1L2,idx3L2)*d(idx2L2,
      idx4L2)/mdlfloat2-d(idx1L2,idx2L2)*d(idx3L2,idx4L2)/mdlfloat2
   );
Sum MDLIndex1;
*---#] (V_45) a -- W- -- W+ -- Z Vertex:
*---#[ (V_46) W- -- W+ -- Z -- Z Vertex:
Identify Once vertex(iv?, V_46,
   idx1?,2,vec1?,idx1L2?,1,idx1C1?,
   idx2?,-2,vec2?,idx2L2?,1,idx2C1?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?,
   idx4?,2,vec4?,idx4L2?,1,idx4C1?) =
   + mdlGC10 * (
      d(idx1L2,idx4L2)*d(idx2L2,idx3L2)+d(idx1L2,idx3L2)*d(idx2L2,
      idx4L2)-2*d(idx1L2,idx2L2)*d(idx3L2,idx4L2)
   );
Sum MDLIndex1;
*---#] (V_46) W- -- W+ -- Z -- Z Vertex:
*---#[ (V_47) e+ -- e- -- a Vertex:
Identify Once vertex(iv?, V_47,
   idx1?,1,vec1?,idx1L1?,1,idx1C1?,
   idx2?,-1,vec2?,idx2L1?,1,idx2C1?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC3 * (
      NCContainer(Sm(idx3L2),idx2L1,idx1L1)
   );
Sum MDLIndex1;
*---#] (V_47) e+ -- e- -- a Vertex:
*---#[ (V_48) mu+ -- mu- -- a Vertex:
Identify Once vertex(iv?, V_48,
   idx1?,1,vec1?,idx1L1?,1,idx1C1?,
   idx2?,-1,vec2?,idx2L1?,1,idx2C1?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC3 * (
      NCContainer(Sm(idx3L2),idx2L1,idx1L1)
   );
Sum MDLIndex1;
*---#] (V_48) mu+ -- mu- -- a Vertex:
*---#[ (V_49) ta+ -- ta- -- a Vertex:
Identify Once vertex(iv?, V_49,
   idx1?,1,vec1?,idx1L1?,1,idx1C1?,
   idx2?,-1,vec2?,idx2L1?,1,idx2C1?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC3 * (
      NCContainer(Sm(idx3L2),idx2L1,idx1L1)
   );
Sum MDLIndex1;
*---#] (V_49) ta+ -- ta- -- a Vertex:
*---#[ (V_50) u~ -- u -- a Vertex:
Identify Once vertex(iv?, V_50,
   idx1?,1,vec1?,idx1L1?,3,idx1C3?,
   idx2?,-1,vec2?,idx2L1?,-3,idx2C3?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC2 * (
      dcolor(idx1C3,idx2C3)*NCContainer(Sm(idx3L2),idx2L1,idx1L1)
   );
Sum MDLIndex1;
*---#] (V_50) u~ -- u -- a Vertex:
*---#[ (V_51) c~ -- c -- a Vertex:
Identify Once vertex(iv?, V_51,
   idx1?,1,vec1?,idx1L1?,3,idx1C3?,
   idx2?,-1,vec2?,idx2L1?,-3,idx2C3?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC2 * (
      dcolor(idx1C3,idx2C3)*NCContainer(Sm(idx3L2),idx2L1,idx1L1)
   );
Sum MDLIndex1;
*---#] (V_51) c~ -- c -- a Vertex:
*---#[ (V_52) t~ -- t -- a Vertex:
Identify Once vertex(iv?, V_52,
   idx1?,1,vec1?,idx1L1?,3,idx1C3?,
   idx2?,-1,vec2?,idx2L1?,-3,idx2C3?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC2 * (
      dcolor(idx1C3,idx2C3)*NCContainer(Sm(idx3L2),idx2L1,idx1L1)
   );
Sum MDLIndex1;
*---#] (V_52) t~ -- t -- a Vertex:
*---#[ (V_53) d~ -- d -- a Vertex:
Identify Once vertex(iv?, V_53,
   idx1?,1,vec1?,idx1L1?,3,idx1C3?,
   idx2?,-1,vec2?,idx2L1?,-3,idx2C3?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC1 * (
      dcolor(idx1C3,idx2C3)*NCContainer(Sm(idx3L2),idx2L1,idx1L1)
   );
Sum MDLIndex1;
*---#] (V_53) d~ -- d -- a Vertex:
*---#[ (V_54) s~ -- s -- a Vertex:
Identify Once vertex(iv?, V_54,
   idx1?,1,vec1?,idx1L1?,3,idx1C3?,
   idx2?,-1,vec2?,idx2L1?,-3,idx2C3?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC1 * (
      dcolor(idx1C3,idx2C3)*NCContainer(Sm(idx3L2),idx2L1,idx1L1)
   );
Sum MDLIndex1;
*---#] (V_54) s~ -- s -- a Vertex:
*---#[ (V_55) b~ -- b -- a Vertex:
Identify Once vertex(iv?, V_55,
   idx1?,1,vec1?,idx1L1?,3,idx1C3?,
   idx2?,-1,vec2?,idx2L1?,-3,idx2C3?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC1 * (
      dcolor(idx1C3,idx2C3)*NCContainer(Sm(idx3L2),idx2L1,idx1L1)
   );
Sum MDLIndex1;
*---#] (V_55) b~ -- b -- a Vertex:
*---#[ (V_56) u~ -- u -- g Vertex:
Identify Once vertex(iv?, V_56,
   idx1?,1,vec1?,idx1L1?,3,idx1C3?,
   idx2?,-1,vec2?,idx2L1?,-3,idx2C3?,
   idx3?,2,vec3?,idx3L2?,8,idx3C8?) =
   + mdlGC7 * (
      T(idx3C8,idx2C3,idx1C3)*NCContainer(Sm(idx3L2),idx2L1,idx1L1)
   );
Sum MDLIndex1;
*---#] (V_56) u~ -- u -- g Vertex:
*---#[ (V_57) c~ -- c -- g Vertex:
Identify Once vertex(iv?, V_57,
   idx1?,1,vec1?,idx1L1?,3,idx1C3?,
   idx2?,-1,vec2?,idx2L1?,-3,idx2C3?,
   idx3?,2,vec3?,idx3L2?,8,idx3C8?) =
   + mdlGC7 * (
      T(idx3C8,idx2C3,idx1C3)*NCContainer(Sm(idx3L2),idx2L1,idx1L1)
   );
Sum MDLIndex1;
*---#] (V_57) c~ -- c -- g Vertex:
*---#[ (V_58) t~ -- t -- g Vertex:
Identify Once vertex(iv?, V_58,
   idx1?,1,vec1?,idx1L1?,3,idx1C3?,
   idx2?,-1,vec2?,idx2L1?,-3,idx2C3?,
   idx3?,2,vec3?,idx3L2?,8,idx3C8?) =
   + mdlGC7 * (
      T(idx3C8,idx2C3,idx1C3)*NCContainer(Sm(idx3L2),idx2L1,idx1L1)
   );
Sum MDLIndex1;
*---#] (V_58) t~ -- t -- g Vertex:
*---#[ (V_59) d~ -- d -- g Vertex:
Identify Once vertex(iv?, V_59,
   idx1?,1,vec1?,idx1L1?,3,idx1C3?,
   idx2?,-1,vec2?,idx2L1?,-3,idx2C3?,
   idx3?,2,vec3?,idx3L2?,8,idx3C8?) =
   + mdlGC7 * (
      T(idx3C8,idx2C3,idx1C3)*NCContainer(Sm(idx3L2),idx2L1,idx1L1)
   );
Sum MDLIndex1;
*---#] (V_59) d~ -- d -- g Vertex:
*---#[ (V_60) s~ -- s -- g Vertex:
Identify Once vertex(iv?, V_60,
   idx1?,1,vec1?,idx1L1?,3,idx1C3?,
   idx2?,-1,vec2?,idx2L1?,-3,idx2C3?,
   idx3?,2,vec3?,idx3L2?,8,idx3C8?) =
   + mdlGC7 * (
      T(idx3C8,idx2C3,idx1C3)*NCContainer(Sm(idx3L2),idx2L1,idx1L1)
   );
Sum MDLIndex1;
*---#] (V_60) s~ -- s -- g Vertex:
*---#[ (V_61) b~ -- b -- g Vertex:
Identify Once vertex(iv?, V_61,
   idx1?,1,vec1?,idx1L1?,3,idx1C3?,
   idx2?,-1,vec2?,idx2L1?,-3,idx2C3?,
   idx3?,2,vec3?,idx3L2?,8,idx3C8?) =
   + mdlGC7 * (
      T(idx3C8,idx2C3,idx1C3)*NCContainer(Sm(idx3L2),idx2L1,idx1L1)
   );
Sum MDLIndex1;
*---#] (V_61) b~ -- b -- g Vertex:
*---#[ (V_62) d~ -- u -- W- Vertex:
Identify Once vertex(iv?, V_62,
   idx1?,1,vec1?,idx1L1?,3,idx1C3?,
   idx2?,-1,vec2?,idx2L1?,-3,idx2C3?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC11 * (
      dcolor(idx1C3,idx2C3)*(NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*
      NCContainer(ProjMinus,MDLIndex1,idx1L1))
   );
Sum MDLIndex1;
*---#] (V_62) d~ -- u -- W- Vertex:
*---#[ (V_63) s~ -- c -- W- Vertex:
Identify Once vertex(iv?, V_63,
   idx1?,1,vec1?,idx1L1?,3,idx1C3?,
   idx2?,-1,vec2?,idx2L1?,-3,idx2C3?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC11 * (
      dcolor(idx1C3,idx2C3)*(NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*
      NCContainer(ProjMinus,MDLIndex1,idx1L1))
   );
Sum MDLIndex1;
*---#] (V_63) s~ -- c -- W- Vertex:
*---#[ (V_64) b~ -- t -- W- Vertex:
Identify Once vertex(iv?, V_64,
   idx1?,1,vec1?,idx1L1?,3,idx1C3?,
   idx2?,-1,vec2?,idx2L1?,-3,idx2C3?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC11 * (
      dcolor(idx1C3,idx2C3)*(NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*
      NCContainer(ProjMinus,MDLIndex1,idx1L1))
   );
Sum MDLIndex1;
*---#] (V_64) b~ -- t -- W- Vertex:
*---#[ (V_65) u~ -- d -- W+ Vertex:
Identify Once vertex(iv?, V_65,
   idx1?,1,vec1?,idx1L1?,3,idx1C3?,
   idx2?,-1,vec2?,idx2L1?,-3,idx2C3?,
   idx3?,-2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC11 * (
      dcolor(idx1C3,idx2C3)*(NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*
      NCContainer(ProjMinus,MDLIndex1,idx1L1))
   );
Sum MDLIndex1;
*---#] (V_65) u~ -- d -- W+ Vertex:
*---#[ (V_66) c~ -- s -- W+ Vertex:
Identify Once vertex(iv?, V_66,
   idx1?,1,vec1?,idx1L1?,3,idx1C3?,
   idx2?,-1,vec2?,idx2L1?,-3,idx2C3?,
   idx3?,-2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC11 * (
      dcolor(idx1C3,idx2C3)*(NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*
      NCContainer(ProjMinus,MDLIndex1,idx1L1))
   );
Sum MDLIndex1;
*---#] (V_66) c~ -- s -- W+ Vertex:
*---#[ (V_67) t~ -- b -- W+ Vertex:
Identify Once vertex(iv?, V_67,
   idx1?,1,vec1?,idx1L1?,3,idx1C3?,
   idx2?,-1,vec2?,idx2L1?,-3,idx2C3?,
   idx3?,-2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC11 * (
      dcolor(idx1C3,idx2C3)*(NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*
      NCContainer(ProjMinus,MDLIndex1,idx1L1))
   );
Sum MDLIndex1;
*---#] (V_67) t~ -- b -- W+ Vertex:
*---#[ (V_68) e+ -- ve -- W- Vertex:
Identify Once vertex(iv?, V_68,
   idx1?,1,vec1?,idx1L1?,1,idx1C1?,
   idx2?,-1,vec2?,idx2L1?,1,idx2C1?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC11 * (
      NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*NCContainer(ProjMinus,
      MDLIndex1,idx1L1)
   );
Sum MDLIndex1;
*---#] (V_68) e+ -- ve -- W- Vertex:
*---#[ (V_69) mu+ -- vm -- W- Vertex:
Identify Once vertex(iv?, V_69,
   idx1?,1,vec1?,idx1L1?,1,idx1C1?,
   idx2?,-1,vec2?,idx2L1?,1,idx2C1?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC11 * (
      NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*NCContainer(ProjMinus,
      MDLIndex1,idx1L1)
   );
Sum MDLIndex1;
*---#] (V_69) mu+ -- vm -- W- Vertex:
*---#[ (V_70) ta+ -- vt -- W- Vertex:
Identify Once vertex(iv?, V_70,
   idx1?,1,vec1?,idx1L1?,1,idx1C1?,
   idx2?,-1,vec2?,idx2L1?,1,idx2C1?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC11 * (
      NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*NCContainer(ProjMinus,
      MDLIndex1,idx1L1)
   );
Sum MDLIndex1;
*---#] (V_70) ta+ -- vt -- W- Vertex:
*---#[ (V_71) ve~ -- e- -- W+ Vertex:
Identify Once vertex(iv?, V_71,
   idx1?,1,vec1?,idx1L1?,1,idx1C1?,
   idx2?,-1,vec2?,idx2L1?,1,idx2C1?,
   idx3?,-2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC11 * (
      NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*NCContainer(ProjMinus,
      MDLIndex1,idx1L1)
   );
Sum MDLIndex1;
*---#] (V_71) ve~ -- e- -- W+ Vertex:
*---#[ (V_72) vm~ -- mu- -- W+ Vertex:
Identify Once vertex(iv?, V_72,
   idx1?,1,vec1?,idx1L1?,1,idx1C1?,
   idx2?,-1,vec2?,idx2L1?,1,idx2C1?,
   idx3?,-2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC11 * (
      NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*NCContainer(ProjMinus,
      MDLIndex1,idx1L1)
   );
Sum MDLIndex1;
*---#] (V_72) vm~ -- mu- -- W+ Vertex:
*---#[ (V_73) vt~ -- ta- -- W+ Vertex:
Identify Once vertex(iv?, V_73,
   idx1?,1,vec1?,idx1L1?,1,idx1C1?,
   idx2?,-1,vec2?,idx2L1?,1,idx2C1?,
   idx3?,-2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC11 * (
      NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*NCContainer(ProjMinus,
      MDLIndex1,idx1L1)
   );
Sum MDLIndex1;
*---#] (V_73) vt~ -- ta- -- W+ Vertex:
*---#[ (V_74) u~ -- u -- Z Vertex:
Identify Once vertex(iv?, V_74,
   idx1?,1,vec1?,idx1L1?,3,idx1C3?,
   idx2?,-1,vec2?,idx2L1?,-3,idx2C3?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC19 * (
      dcolor(idx1C3,idx2C3)*(NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*
      NCContainer(ProjMinus,MDLIndex1,idx1L1))
   )
   + mdlGC16 * (
      dcolor(idx1C3,idx2C3)*(NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*
      NCContainer(ProjPlus,MDLIndex1,idx1L1))
   );
Sum MDLIndex1;
*---#] (V_74) u~ -- u -- Z Vertex:
*---#[ (V_75) c~ -- c -- Z Vertex:
Identify Once vertex(iv?, V_75,
   idx1?,1,vec1?,idx1L1?,3,idx1C3?,
   idx2?,-1,vec2?,idx2L1?,-3,idx2C3?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC19 * (
      dcolor(idx1C3,idx2C3)*(NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*
      NCContainer(ProjMinus,MDLIndex1,idx1L1))
   )
   + mdlGC16 * (
      dcolor(idx1C3,idx2C3)*(NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*
      NCContainer(ProjPlus,MDLIndex1,idx1L1))
   );
Sum MDLIndex1;
*---#] (V_75) c~ -- c -- Z Vertex:
*---#[ (V_76) t~ -- t -- Z Vertex:
Identify Once vertex(iv?, V_76,
   idx1?,1,vec1?,idx1L1?,3,idx1C3?,
   idx2?,-1,vec2?,idx2L1?,-3,idx2C3?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC19 * (
      dcolor(idx1C3,idx2C3)*(NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*
      NCContainer(ProjMinus,MDLIndex1,idx1L1))
   )
   + mdlGC16 * (
      dcolor(idx1C3,idx2C3)*(NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*
      NCContainer(ProjPlus,MDLIndex1,idx1L1))
   );
Sum MDLIndex1;
*---#] (V_76) t~ -- t -- Z Vertex:
*---#[ (V_77) d~ -- d -- Z Vertex:
Identify Once vertex(iv?, V_77,
   idx1?,1,vec1?,idx1L1?,3,idx1C3?,
   idx2?,-1,vec2?,idx2L1?,-3,idx2C3?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC18 * (
      dcolor(idx1C3,idx2C3)*(NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*
      NCContainer(ProjMinus,MDLIndex1,idx1L1))
   )
   + mdlGC15 * (
      dcolor(idx1C3,idx2C3)*(NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*
      NCContainer(ProjPlus,MDLIndex1,idx1L1))
   );
Sum MDLIndex1;
*---#] (V_77) d~ -- d -- Z Vertex:
*---#[ (V_78) s~ -- s -- Z Vertex:
Identify Once vertex(iv?, V_78,
   idx1?,1,vec1?,idx1L1?,3,idx1C3?,
   idx2?,-1,vec2?,idx2L1?,-3,idx2C3?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC18 * (
      dcolor(idx1C3,idx2C3)*(NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*
      NCContainer(ProjMinus,MDLIndex1,idx1L1))
   )
   + mdlGC15 * (
      dcolor(idx1C3,idx2C3)*(NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*
      NCContainer(ProjPlus,MDLIndex1,idx1L1))
   );
Sum MDLIndex1;
*---#] (V_78) s~ -- s -- Z Vertex:
*---#[ (V_79) b~ -- b -- Z Vertex:
Identify Once vertex(iv?, V_79,
   idx1?,1,vec1?,idx1L1?,3,idx1C3?,
   idx2?,-1,vec2?,idx2L1?,-3,idx2C3?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC18 * (
      dcolor(idx1C3,idx2C3)*(NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*
      NCContainer(ProjMinus,MDLIndex1,idx1L1))
   )
   + mdlGC15 * (
      dcolor(idx1C3,idx2C3)*(NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*
      NCContainer(ProjPlus,MDLIndex1,idx1L1))
   );
Sum MDLIndex1;
*---#] (V_79) b~ -- b -- Z Vertex:
*---#[ (V_80) ve~ -- ve -- Z Vertex:
Identify Once vertex(iv?, V_80,
   idx1?,1,vec1?,idx1L1?,1,idx1C1?,
   idx2?,-1,vec2?,idx2L1?,1,idx2C1?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC21 * (
      NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*NCContainer(ProjMinus,
      MDLIndex1,idx1L1)
   );
Sum MDLIndex1;
*---#] (V_80) ve~ -- ve -- Z Vertex:
*---#[ (V_81) vm~ -- vm -- Z Vertex:
Identify Once vertex(iv?, V_81,
   idx1?,1,vec1?,idx1L1?,1,idx1C1?,
   idx2?,-1,vec2?,idx2L1?,1,idx2C1?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC21 * (
      NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*NCContainer(ProjMinus,
      MDLIndex1,idx1L1)
   );
Sum MDLIndex1;
*---#] (V_81) vm~ -- vm -- Z Vertex:
*---#[ (V_82) vt~ -- vt -- Z Vertex:
Identify Once vertex(iv?, V_82,
   idx1?,1,vec1?,idx1L1?,1,idx1C1?,
   idx2?,-1,vec2?,idx2L1?,1,idx2C1?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC21 * (
      NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*NCContainer(ProjMinus,
      MDLIndex1,idx1L1)
   );
Sum MDLIndex1;
*---#] (V_82) vt~ -- vt -- Z Vertex:
*---#[ (V_83) e+ -- e- -- Z Vertex:
Identify Once vertex(iv?, V_83,
   idx1?,1,vec1?,idx1L1?,1,idx1C1?,
   idx2?,-1,vec2?,idx2L1?,1,idx2C1?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC20 * (
      NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*NCContainer(ProjMinus,
      MDLIndex1,idx1L1)
   )
   + mdlGC17 * (
      NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*NCContainer(ProjPlus,
      MDLIndex1,idx1L1)
   );
Sum MDLIndex1;
*---#] (V_83) e+ -- e- -- Z Vertex:
*---#[ (V_84) mu+ -- mu- -- Z Vertex:
Identify Once vertex(iv?, V_84,
   idx1?,1,vec1?,idx1L1?,1,idx1C1?,
   idx2?,-1,vec2?,idx2L1?,1,idx2C1?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC20 * (
      NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*NCContainer(ProjMinus,
      MDLIndex1,idx1L1)
   )
   + mdlGC17 * (
      NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*NCContainer(ProjPlus,
      MDLIndex1,idx1L1)
   );
Sum MDLIndex1;
*---#] (V_84) mu+ -- mu- -- Z Vertex:
*---#[ (V_85) ta+ -- ta- -- Z Vertex:
Identify Once vertex(iv?, V_85,
   idx1?,1,vec1?,idx1L1?,1,idx1C1?,
   idx2?,-1,vec2?,idx2L1?,1,idx2C1?,
   idx3?,2,vec3?,idx3L2?,1,idx3C1?) =
   + mdlGC20 * (
      NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*NCContainer(ProjMinus,
      MDLIndex1,idx1L1)
   )
   + mdlGC17 * (
      NCContainer(Sm(idx3L2),idx2L1,MDLIndex1)*NCContainer(ProjPlus,
      MDLIndex1,idx1L1)
   );
Sum MDLIndex1;
*---#] (V_85) ta+ -- ta- -- Z Vertex:
#EndProcedure
*---#] Procedure ReplaceVertices :
*---#[ Dummy Indices:
*---#] Dummy Indices:
*---#[ Procedure VertexConstants :
#Procedure VertexConstants
* Just a dummy, all vertex constants are already
* replaced in ReplaceVertices.
*
* This procedure might disappear in any future version of Golem
* so don't rely on it.
*
#EndProcedure
*---#] Procedure VertexConstants :
