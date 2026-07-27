* vim: syntax=form:expandtab:ts=3:sw=3

#Procedure InsertCounterterms
*---#[ identify Yukawa vertices:
* NOTE: This assumes that the structure of the vertex will always be
* quark-antiquark-Higgs or antiquark-quark-Higgs; i.e. the Higgs is
* always the third particle. If the order parameter 'NP' is present
* in an UFO model, qqH vertices with NP!=0 (i.e. new-physics vertices)
* will not be considered as Yukawa vertices. For those the user needs
* to supply the correct counterterms as part of the UFO model.
*

#include- ../../model/codegen/ufo_yukawa_counterterms.hh


*---#] identify Yukawa vertices:
*---#[ identify massive quark propagators:

id proplorentz(1, vDUMMY1?, mdlMT, mdlWT, 0, iv1L?, iv2L?) =
   proplorentz(1, vDUMMY1, mdlMT, mdlWT, 0, iv1L, iv2L) -
       i_*XCT*CMASS*DELTAMASSOSmdlMT *
	      proplorentz(1, vDUMMY1, mdlMT, mdlWT, 0, iv1L, iDUMMY1) *
		  proplorentz(1, vDUMMY1, mdlMT, mdlWT, 0, iDUMMY1, iv2L);
id proplorentz(1, ZERO, mdlMT, mdlWT, 0, iv1L?, iv2L?) =
   proplorentz(1, ZERO, mdlMT, mdlWT, 0, iv1L, iv2L) -
       i_*XCT*CMASS*DELTAMASSOSmdlMT *
	      proplorentz(1, ZERO, mdlMT, mdlWT, 0, iv1L, iDUMMY1) *
		  proplorentz(1, ZERO, mdlMT, mdlWT, 0, iDUMMY1, iv2L);

*---#] identify massive quark propagators:
*---#[ truncate at linear order in CT constant:

Multiply (1-XCT);
id XCT^2 = XCT2;
id XCT2 = 0;

*---#] truncate at linear order in CT constant:
#EndProcedure
