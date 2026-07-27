*--#[diagrams:

*--#[ diagram1:
Local diagram1 =
    1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv0r2L2,k2,0) *
        inpcolor(2, iv0r2C8) *
        out(k3) *
        outlorentz(0,iv0r3L0,k3,mdlMH) *
        outcolor(1, iv0r3C1) *
        out(k4) *
        outlorentz(0,iv0r4L0,k4,mdlMH) *
        outcolor(2, iv0r4C1) *
        out(k5) *
        outlorentz(0,iv0r5L0,k5,mdlMH) *
        outcolor(3, iv0r5C1) *
        vertex(iv0, V_3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8,
            idx0r2,2,k2+ZERO,iv0r2L2,8,iv0r2C8,
            idx0r3,0,-k3+ZERO,iv0r3L0,1,iv0r3C1,
            idx0r4,0,-k4+ZERO,iv0r4L0,1,iv0r4C1,
            idx0r5,0,-k5+ZERO,iv0r5L0,1,iv0r5C1)
;
*--#] diagram1:

*--#[ diagram2:
Local diagram2 =
    1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv0r2L2,k2,0) *
        inpcolor(2, iv0r2C8) *
        out(k3) *
        outlorentz(0,iv1r1L0,k3,mdlMH) *
        outcolor(1, iv1r1C1) *
        out(k4) *
        outlorentz(0,iv1r2L0,k4,mdlMH) *
        outcolor(2, iv1r2C1) *
        out(k5) *
        outlorentz(0,iv1r3L0,k5,mdlMH) *
        outcolor(3, iv1r3C1) *
        vertex(iv0, V_5,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8,
            idx0r2,2,k2+ZERO,iv0r2L2,8,iv0r2C8,
            idx0r3,0,-k1-k2+ZERO,iv0r3L0,1,iv0r3C1)*
        vertex(iv1, V_1,
            idx1r1,0,-k3+ZERO,iv1r1L0,1,iv1r1C1,
            idx1r2,0,-k4+ZERO,iv1r2L0,1,iv1r2C1,
            idx1r3,0,-k5+ZERO,iv1r3L0,1,iv1r3C1,
            idx1r4,0,k1+k2+ZERO,iv1r4L0,1,iv1r4C1)*
        propcolor(1,iv0r3C1,iv1r4C1) *
        proplorentz(0,k1+k2+ZERO,mdlMH,mdlWH,0,iv0r3L0,iv1r4L0)
;
*--#] diagram2:

*--#[ diagram3:
Local diagram3 =
    1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv1r1L2,k1,0) *
        inpcolor(1, iv1r1C8) *
        inp(k2) *
        inplorentz(2,iv1r2L2,k2,0) *
        inpcolor(2, iv1r2C8) *
        out(k3) *
        outlorentz(0,iv1r3L0,k3,mdlMH) *
        outcolor(1, iv1r3C1) *
        out(k4) *
        outlorentz(0,iv0r1L0,k4,mdlMH) *
        outcolor(2, iv0r1C1) *
        out(k5) *
        outlorentz(0,iv0r2L0,k5,mdlMH) *
        outcolor(3, iv0r2C1) *
        vertex(iv0, V_2,
            idx0r1,0,-k4+ZERO,iv0r1L0,1,iv0r1C1,
            idx0r2,0,-k5+ZERO,iv0r2L0,1,iv0r2C1,
            idx0r3,0,k1+k2-k3+ZERO,iv0r3L0,1,iv0r3C1)*
        vertex(iv1, V_4,
            idx1r1,2,k1+ZERO,iv1r1L2,8,iv1r1C8,
            idx1r2,2,k2+ZERO,iv1r2L2,8,iv1r2C8,
            idx1r3,0,-k3+ZERO,iv1r3L0,1,iv1r3C1,
            idx1r4,0,-k1-k2+k3+ZERO,iv1r4L0,1,iv1r4C1)*
        propcolor(1,iv0r3C1,iv1r4C1) *
        proplorentz(0,-k1-k2+k3+ZERO,mdlMH,mdlWH,0,iv0r3L0,iv1r4L0)
;
*--#] diagram3:

*--#[ diagram4:
Local diagram4 =
    1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv1r1L2,k1,0) *
        inpcolor(1, iv1r1C8) *
        inp(k2) *
        inplorentz(2,iv1r2L2,k2,0) *
        inpcolor(2, iv1r2C8) *
        out(k3) *
        outlorentz(0,iv0r1L0,k3,mdlMH) *
        outcolor(1, iv0r1C1) *
        out(k4) *
        outlorentz(0,iv1r3L0,k4,mdlMH) *
        outcolor(2, iv1r3C1) *
        out(k5) *
        outlorentz(0,iv0r2L0,k5,mdlMH) *
        outcolor(3, iv0r2C1) *
        vertex(iv0, V_2,
            idx0r1,0,-k3+ZERO,iv0r1L0,1,iv0r1C1,
            idx0r2,0,-k5+ZERO,iv0r2L0,1,iv0r2C1,
            idx0r3,0,k1+k2-k4+ZERO,iv0r3L0,1,iv0r3C1)*
        vertex(iv1, V_4,
            idx1r1,2,k1+ZERO,iv1r1L2,8,iv1r1C8,
            idx1r2,2,k2+ZERO,iv1r2L2,8,iv1r2C8,
            idx1r3,0,-k4+ZERO,iv1r3L0,1,iv1r3C1,
            idx1r4,0,-k1-k2+k4+ZERO,iv1r4L0,1,iv1r4C1)*
        propcolor(1,iv0r3C1,iv1r4C1) *
        proplorentz(0,-k1-k2+k4+ZERO,mdlMH,mdlWH,0,iv0r3L0,iv1r4L0)
;
*--#] diagram4:

*--#[ diagram5:
Local diagram5 =
    1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv1r1L2,k1,0) *
        inpcolor(1, iv1r1C8) *
        inp(k2) *
        inplorentz(2,iv1r2L2,k2,0) *
        inpcolor(2, iv1r2C8) *
        out(k3) *
        outlorentz(0,iv0r1L0,k3,mdlMH) *
        outcolor(1, iv0r1C1) *
        out(k4) *
        outlorentz(0,iv0r2L0,k4,mdlMH) *
        outcolor(2, iv0r2C1) *
        out(k5) *
        outlorentz(0,iv1r3L0,k5,mdlMH) *
        outcolor(3, iv1r3C1) *
        vertex(iv0, V_2,
            idx0r1,0,-k3+ZERO,iv0r1L0,1,iv0r1C1,
            idx0r2,0,-k4+ZERO,iv0r2L0,1,iv0r2C1,
            idx0r3,0,k3+k4+ZERO,iv0r3L0,1,iv0r3C1)*
        vertex(iv1, V_4,
            idx1r1,2,k1+ZERO,iv1r1L2,8,iv1r1C8,
            idx1r2,2,k2+ZERO,iv1r2L2,8,iv1r2C8,
            idx1r3,0,-k5+ZERO,iv1r3L0,1,iv1r3C1,
            idx1r4,0,-k3-k4+ZERO,iv1r4L0,1,iv1r4C1)*
        propcolor(1,iv0r3C1,iv1r4C1) *
        proplorentz(0,-k3-k4+ZERO,mdlMH,mdlWH,0,iv0r3L0,iv1r4L0)
;
*--#] diagram5:

*--#[ diagram6:
Local diagram6 =
    1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv0r2L2,k2,0) *
        inpcolor(2, iv0r2C8) *
        out(k3) *
        outlorentz(0,iv1r1L0,k3,mdlMH) *
        outcolor(1, iv1r1C1) *
        out(k4) *
        outlorentz(0,iv2r1L0,k4,mdlMH) *
        outcolor(2, iv2r1C1) *
        out(k5) *
        outlorentz(0,iv2r2L0,k5,mdlMH) *
        outcolor(3, iv2r2C1) *
        vertex(iv0, V_5,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8,
            idx0r2,2,k2+ZERO,iv0r2L2,8,iv0r2C8,
            idx0r3,0,-k1-k2+ZERO,iv0r3L0,1,iv0r3C1)*
        vertex(iv1, V_2,
            idx1r1,0,-k3+ZERO,iv1r1L0,1,iv1r1C1,
            idx1r2,0,k1+k2+ZERO,iv1r2L0,1,iv1r2C1,
            idx1r3,0,-k1-k2+k3+ZERO,iv1r3L0,1,iv1r3C1)*
        vertex(iv2, V_2,
            idx2r1,0,-k4+ZERO,iv2r1L0,1,iv2r1C1,
            idx2r2,0,-k5+ZERO,iv2r2L0,1,iv2r2C1,
            idx2r3,0,k1+k2-k3+ZERO,iv2r3L0,1,iv2r3C1)*
        propcolor(1,iv0r3C1,iv1r2C1) *
        proplorentz(0,k1+k2+ZERO,mdlMH,mdlWH,0,iv0r3L0,iv1r2L0)*
        propcolor(1,iv1r3C1,iv2r3C1) *
        proplorentz(0,k1+k2-k3+ZERO,mdlMH,mdlWH,0,iv1r3L0,iv2r3L0)
;
*--#] diagram6:

*--#[ diagram7:
Local diagram7 =
    1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv0r2L2,k2,0) *
        inpcolor(2, iv0r2C8) *
        out(k3) *
        outlorentz(0,iv2r1L0,k3,mdlMH) *
        outcolor(1, iv2r1C1) *
        out(k4) *
        outlorentz(0,iv1r1L0,k4,mdlMH) *
        outcolor(2, iv1r1C1) *
        out(k5) *
        outlorentz(0,iv2r2L0,k5,mdlMH) *
        outcolor(3, iv2r2C1) *
        vertex(iv0, V_5,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8,
            idx0r2,2,k2+ZERO,iv0r2L2,8,iv0r2C8,
            idx0r3,0,-k1-k2+ZERO,iv0r3L0,1,iv0r3C1)*
        vertex(iv1, V_2,
            idx1r1,0,-k4+ZERO,iv1r1L0,1,iv1r1C1,
            idx1r2,0,k1+k2+ZERO,iv1r2L0,1,iv1r2C1,
            idx1r3,0,-k1-k2+k4+ZERO,iv1r3L0,1,iv1r3C1)*
        vertex(iv2, V_2,
            idx2r1,0,-k3+ZERO,iv2r1L0,1,iv2r1C1,
            idx2r2,0,-k5+ZERO,iv2r2L0,1,iv2r2C1,
            idx2r3,0,k1+k2-k4+ZERO,iv2r3L0,1,iv2r3C1)*
        propcolor(1,iv0r3C1,iv1r2C1) *
        proplorentz(0,k1+k2+ZERO,mdlMH,mdlWH,0,iv0r3L0,iv1r2L0)*
        propcolor(1,iv1r3C1,iv2r3C1) *
        proplorentz(0,k1+k2-k4+ZERO,mdlMH,mdlWH,0,iv1r3L0,iv2r3L0)
;
*--#] diagram7:

*--#[ diagram8:
Local diagram8 =
    1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv0r2L2,k2,0) *
        inpcolor(2, iv0r2C8) *
        out(k3) *
        outlorentz(0,iv2r1L0,k3,mdlMH) *
        outcolor(1, iv2r1C1) *
        out(k4) *
        outlorentz(0,iv2r2L0,k4,mdlMH) *
        outcolor(2, iv2r2C1) *
        out(k5) *
        outlorentz(0,iv1r1L0,k5,mdlMH) *
        outcolor(3, iv1r1C1) *
        vertex(iv0, V_5,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8,
            idx0r2,2,k2+ZERO,iv0r2L2,8,iv0r2C8,
            idx0r3,0,-k1-k2+ZERO,iv0r3L0,1,iv0r3C1)*
        vertex(iv1, V_2,
            idx1r1,0,-k5+ZERO,iv1r1L0,1,iv1r1C1,
            idx1r2,0,k1+k2+ZERO,iv1r2L0,1,iv1r2C1,
            idx1r3,0,-k3-k4+ZERO,iv1r3L0,1,iv1r3C1)*
        vertex(iv2, V_2,
            idx2r1,0,-k3+ZERO,iv2r1L0,1,iv2r1C1,
            idx2r2,0,-k4+ZERO,iv2r2L0,1,iv2r2C1,
            idx2r3,0,k3+k4+ZERO,iv2r3L0,1,iv2r3C1)*
        propcolor(1,iv0r3C1,iv1r2C1) *
        proplorentz(0,k1+k2+ZERO,mdlMH,mdlWH,0,iv0r3L0,iv1r2L0)*
        propcolor(1,iv1r3C1,iv2r3C1) *
        proplorentz(0,k3+k4+ZERO,mdlMH,mdlWH,0,iv1r3L0,iv2r3L0)
;
*--#] diagram8:

*--#]diagrams:
*--#[global:
#define DIAGRAMCOUNT "8"
*--#]global:


