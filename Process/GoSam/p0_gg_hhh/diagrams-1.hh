*--#[diagrams:

*--#[ diagram1:
Id diag1 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv2r1L0,k3,mdlMH) *
        outcolor(1, iv2r1C1) *
        out(k4) *
        outlorentz(0,iv2r2L0,k4,mdlMH) *
        outcolor(2, iv2r2C1) *
        out(k5) *
        outlorentz(0,iv2r3L0,k5,mdlMH) *
        outcolor(3, iv2r3C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r3,1,-k1-k2-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_30,
            idx2r4,1,-p1+ZERO,iv2r4L1,3,iv2r4C3,
            idx2r5,-1,k1+k2+p1+ZERO,iv2r5L1,-3,iv2r5C3,
            idx2r1,0,-k3+ZERO,iv2r1L0,1,iv2r1C1,
            idx2r2,0,-k4+ZERO,iv2r2L0,1,iv2r2C1,
            idx2r3,0,-k5+ZERO,iv2r3L0,1,iv2r3C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv2r4C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv2r4L1)*
        propcolor(3,iv2r5C3,iv1r3C3) *
        proplorentz(1,-k1-k2-p1+ZERO,mdlMT,mdlWT,0,iv2r5L1,iv1r3L1)
;
*--#] diagram1:

*--#[ diagram2:
Id diag2 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv2r1L0,k3,mdlMH) *
        outcolor(1, iv2r1C1) *
        out(k4) *
        outlorentz(0,iv2r2L0,k4,mdlMH) *
        outcolor(2, iv2r2C1) *
        out(k5) *
        outlorentz(0,iv2r3L0,k5,mdlMH) *
        outcolor(3, iv2r3C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1-k2-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_30,
            idx2r5,1,k1+k2+p1+ZERO,iv2r5L1,3,iv2r5C3,
            idx2r4,-1,-p1+ZERO,iv2r4L1,-3,iv2r4C3,
            idx2r1,0,-k3+ZERO,iv2r1L0,1,iv2r1C1,
            idx2r2,0,-k4+ZERO,iv2r2L0,1,iv2r2C1,
            idx2r3,0,-k5+ZERO,iv2r3L0,1,iv2r3C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv2r4C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv2r4L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv2r5C3) *
        proplorentz(1,k1+k2+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv2r5L1)
;
*--#] diagram2:

*--#[ diagram3:
Id diag3 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv3r1L0,k3,mdlMH) *
        outcolor(1, iv3r1C1) *
        out(k4) *
        outlorentz(0,iv3r2L0,k4,mdlMH) *
        outcolor(2, iv3r2C1) *
        out(k5) *
        outlorentz(0,iv3r3L0,k5,mdlMH) *
        outcolor(3, iv3r3C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r3,1,-k1-k2-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r1,1,-p1+ZERO,iv2r1L1,3,iv2r1C3,
            idx2r2,-1,k1+k2+p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r3,0,-k1-k2+ZERO,iv2r3L0,1,iv2r3C1)*
        vertex(iv3, V_1,
            idx3r1,0,-k3+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r2,0,-k4+ZERO,iv3r2L0,1,iv3r2C1,
            idx3r3,0,-k5+ZERO,iv3r3L0,1,iv3r3C1,
            idx3r4,0,k1+k2+ZERO,iv3r4L0,1,iv3r4C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv2r1C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv2r1L1)*
        propcolor(3,iv2r2C3,iv1r3C3) *
        proplorentz(1,-k1-k2-p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv1r3L1)*
        propcolor(1,iv2r3C1,iv3r4C1) *
        proplorentz(0,k1+k2+ZERO,mdlMH,mdlWH,0,iv2r3L0,iv3r4L0)
;
*--#] diagram3:

*--#[ diagram4:
Id diag4 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv3r1L0,k3,mdlMH) *
        outcolor(1, iv3r1C1) *
        out(k4) *
        outlorentz(0,iv3r2L0,k4,mdlMH) *
        outcolor(2, iv3r2C1) *
        out(k5) *
        outlorentz(0,iv3r3L0,k5,mdlMH) *
        outcolor(3, iv3r3C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1-k2-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r2,1,k1+k2+p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r1,-1,-p1+ZERO,iv2r1L1,-3,iv2r1C3,
            idx2r3,0,-k1-k2+ZERO,iv2r3L0,1,iv2r3C1)*
        vertex(iv3, V_1,
            idx3r1,0,-k3+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r2,0,-k4+ZERO,iv3r2L0,1,iv3r2C1,
            idx3r3,0,-k5+ZERO,iv3r3L0,1,iv3r3C1,
            idx3r4,0,k1+k2+ZERO,iv3r4L0,1,iv3r4C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv2r1C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv2r1L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv2r2C3) *
        proplorentz(1,k1+k2+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv2r2L1)*
        propcolor(1,iv2r3C1,iv3r4C1) *
        proplorentz(0,k1+k2+ZERO,mdlMH,mdlWH,0,iv2r3L0,iv3r4L0)
;
*--#] diagram4:

*--#[ diagram5:
Id diag5 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv2r1L0,k3,mdlMH) *
        outcolor(1, iv2r1C1) *
        out(k4) *
        outlorentz(0,iv3r1L0,k4,mdlMH) *
        outcolor(2, iv3r1C1) *
        out(k5) *
        outlorentz(0,iv3r2L0,k5,mdlMH) *
        outcolor(3, iv3r2C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r3,1,-k1-k2-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r2,1,-p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r3,-1,k3+p1+ZERO,iv2r3L1,-3,iv2r3C3,
            idx2r1,0,-k3+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_31,
            idx3r4,1,-k3-p1+ZERO,iv3r4L1,3,iv3r4C3,
            idx3r3,-1,k1+k2+p1+ZERO,iv3r3L1,-3,iv3r3C3,
            idx3r1,0,-k4+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r2,0,-k5+ZERO,iv3r2L0,1,iv3r2C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv2r2C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv2r2L1)*
        propcolor(3,iv3r3C3,iv1r3C3) *
        proplorentz(1,-k1-k2-p1+ZERO,mdlMT,mdlWT,0,iv3r3L1,iv1r3L1)*
        propcolor(3,iv2r3C3,iv3r4C3) *
        proplorentz(1,-k3-p1+ZERO,mdlMT,mdlWT,0,iv2r3L1,iv3r4L1)
;
*--#] diagram5:

*--#[ diagram6:
Id diag6 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv2r1L0,k3,mdlMH) *
        outcolor(1, iv2r1C1) *
        out(k4) *
        outlorentz(0,iv3r1L0,k4,mdlMH) *
        outcolor(2, iv3r1C1) *
        out(k5) *
        outlorentz(0,iv3r2L0,k5,mdlMH) *
        outcolor(3, iv3r2C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1-k2-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r3,1,k3+p1+ZERO,iv2r3L1,3,iv2r3C3,
            idx2r2,-1,-p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r1,0,-k3+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_31,
            idx3r3,1,k1+k2+p1+ZERO,iv3r3L1,3,iv3r3C3,
            idx3r4,-1,-k3-p1+ZERO,iv3r4L1,-3,iv3r4C3,
            idx3r1,0,-k4+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r2,0,-k5+ZERO,iv3r2L0,1,iv3r2C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv2r2C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv3r3C3) *
        proplorentz(1,k1+k2+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv3r3L1)*
        propcolor(3,iv3r4C3,iv2r3C3) *
        proplorentz(1,k3+p1+ZERO,mdlMT,mdlWT,0,iv3r4L1,iv2r3L1)
;
*--#] diagram6:

*--#[ diagram7:
Id diag7 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv3r1L0,k3,mdlMH) *
        outcolor(1, iv3r1C1) *
        out(k4) *
        outlorentz(0,iv2r1L0,k4,mdlMH) *
        outcolor(2, iv2r1C1) *
        out(k5) *
        outlorentz(0,iv3r2L0,k5,mdlMH) *
        outcolor(3, iv3r2C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r3,1,-k1-k2-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r2,1,-p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r3,-1,k4+p1+ZERO,iv2r3L1,-3,iv2r3C3,
            idx2r1,0,-k4+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_31,
            idx3r4,1,-k4-p1+ZERO,iv3r4L1,3,iv3r4C3,
            idx3r3,-1,k1+k2+p1+ZERO,iv3r3L1,-3,iv3r3C3,
            idx3r1,0,-k3+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r2,0,-k5+ZERO,iv3r2L0,1,iv3r2C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv2r2C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv2r2L1)*
        propcolor(3,iv3r3C3,iv1r3C3) *
        proplorentz(1,-k1-k2-p1+ZERO,mdlMT,mdlWT,0,iv3r3L1,iv1r3L1)*
        propcolor(3,iv2r3C3,iv3r4C3) *
        proplorentz(1,-k4-p1+ZERO,mdlMT,mdlWT,0,iv2r3L1,iv3r4L1)
;
*--#] diagram7:

*--#[ diagram8:
Id diag8 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv3r1L0,k3,mdlMH) *
        outcolor(1, iv3r1C1) *
        out(k4) *
        outlorentz(0,iv2r1L0,k4,mdlMH) *
        outcolor(2, iv2r1C1) *
        out(k5) *
        outlorentz(0,iv3r2L0,k5,mdlMH) *
        outcolor(3, iv3r2C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1-k2-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r3,1,k4+p1+ZERO,iv2r3L1,3,iv2r3C3,
            idx2r2,-1,-p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r1,0,-k4+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_31,
            idx3r3,1,k1+k2+p1+ZERO,iv3r3L1,3,iv3r3C3,
            idx3r4,-1,-k4-p1+ZERO,iv3r4L1,-3,iv3r4C3,
            idx3r1,0,-k3+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r2,0,-k5+ZERO,iv3r2L0,1,iv3r2C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv2r2C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv3r3C3) *
        proplorentz(1,k1+k2+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv3r3L1)*
        propcolor(3,iv3r4C3,iv2r3C3) *
        proplorentz(1,k4+p1+ZERO,mdlMT,mdlWT,0,iv3r4L1,iv2r3L1)
;
*--#] diagram8:

*--#[ diagram9:
Id diag9 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv3r1L0,k3,mdlMH) *
        outcolor(1, iv3r1C1) *
        out(k4) *
        outlorentz(0,iv3r2L0,k4,mdlMH) *
        outcolor(2, iv3r2C1) *
        out(k5) *
        outlorentz(0,iv2r1L0,k5,mdlMH) *
        outcolor(3, iv2r1C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r3,1,-k1-k2-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r2,1,-p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r3,-1,k1+k2-k3-k4+p1+ZERO,iv2r3L1,-3,iv2r3C3,
            idx2r1,0,-k5+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_31,
            idx3r4,1,-k1-k2+k3+k4-p1+ZERO,iv3r4L1,3,iv3r4C3,
            idx3r3,-1,k1+k2+p1+ZERO,iv3r3L1,-3,iv3r3C3,
            idx3r1,0,-k3+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r2,0,-k4+ZERO,iv3r2L0,1,iv3r2C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv2r2C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv2r2L1)*
        propcolor(3,iv3r3C3,iv1r3C3) *
        proplorentz(1,-k1-k2-p1+ZERO,mdlMT,mdlWT,0,iv3r3L1,iv1r3L1)*
        propcolor(3,iv2r3C3,iv3r4C3) *
        proplorentz(1,-k1-k2+k3+k4-p1+ZERO,mdlMT,mdlWT,0,iv2r3L1,iv3r4L1)
;
*--#] diagram9:

*--#[ diagram10:
Id diag10 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv3r1L0,k3,mdlMH) *
        outcolor(1, iv3r1C1) *
        out(k4) *
        outlorentz(0,iv3r2L0,k4,mdlMH) *
        outcolor(2, iv3r2C1) *
        out(k5) *
        outlorentz(0,iv2r1L0,k5,mdlMH) *
        outcolor(3, iv2r1C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1-k2-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r3,1,k1+k2-k3-k4+p1+ZERO,iv2r3L1,3,iv2r3C3,
            idx2r2,-1,-p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r1,0,-k5+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_31,
            idx3r3,1,k1+k2+p1+ZERO,iv3r3L1,3,iv3r3C3,
            idx3r4,-1,-k1-k2+k3+k4-p1+ZERO,iv3r4L1,-3,iv3r4C3,
            idx3r1,0,-k3+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r2,0,-k4+ZERO,iv3r2L0,1,iv3r2C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv2r2C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv3r3C3) *
        proplorentz(1,k1+k2+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv3r3L1)*
        propcolor(3,iv3r4C3,iv2r3C3) *
        proplorentz(1,k1+k2-k3-k4+p1+ZERO,mdlMT,mdlWT,0,iv3r4L1,iv2r3L1)
;
*--#] diagram10:

*--#[ diagram11:
Id diag11 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv2r1L0,k3,mdlMH) *
        outcolor(1, iv2r1C1) *
        out(k4) *
        outlorentz(0,iv3r1L0,k4,mdlMH) *
        outcolor(2, iv3r1C1) *
        out(k5) *
        outlorentz(0,iv3r2L0,k5,mdlMH) *
        outcolor(3, iv3r2C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r3,1,-k1-k2-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r3,1,-k1-k2+k3-p1+ZERO,iv2r3L1,3,iv2r3C3,
            idx2r2,-1,k1+k2+p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r1,0,-k3+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_31,
            idx3r3,1,-p1+ZERO,iv3r3L1,3,iv3r3C3,
            idx3r4,-1,k1+k2-k3+p1+ZERO,iv3r4L1,-3,iv3r4C3,
            idx3r1,0,-k4+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r2,0,-k5+ZERO,iv3r2L0,1,iv3r2C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv3r3C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv3r3L1)*
        propcolor(3,iv2r2C3,iv1r3C3) *
        proplorentz(1,-k1-k2-p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv1r3L1)*
        propcolor(3,iv3r4C3,iv2r3C3) *
        proplorentz(1,-k1-k2+k3-p1+ZERO,mdlMT,mdlWT,0,iv3r4L1,iv2r3L1)
;
*--#] diagram11:

*--#[ diagram12:
Id diag12 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv2r1L0,k3,mdlMH) *
        outcolor(1, iv2r1C1) *
        out(k4) *
        outlorentz(0,iv3r1L0,k4,mdlMH) *
        outcolor(2, iv3r1C1) *
        out(k5) *
        outlorentz(0,iv3r2L0,k5,mdlMH) *
        outcolor(3, iv3r2C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1-k2-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r2,1,k1+k2+p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r3,-1,-k1-k2+k3-p1+ZERO,iv2r3L1,-3,iv2r3C3,
            idx2r1,0,-k3+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_31,
            idx3r4,1,k1+k2-k3+p1+ZERO,iv3r4L1,3,iv3r4C3,
            idx3r3,-1,-p1+ZERO,iv3r3L1,-3,iv3r3C3,
            idx3r1,0,-k4+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r2,0,-k5+ZERO,iv3r2L0,1,iv3r2C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv3r3C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv3r3L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv2r2C3) *
        proplorentz(1,k1+k2+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv2r2L1)*
        propcolor(3,iv2r3C3,iv3r4C3) *
        proplorentz(1,k1+k2-k3+p1+ZERO,mdlMT,mdlWT,0,iv2r3L1,iv3r4L1)
;
*--#] diagram12:

*--#[ diagram13:
Id diag13 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv3r1L0,k3,mdlMH) *
        outcolor(1, iv3r1C1) *
        out(k4) *
        outlorentz(0,iv2r1L0,k4,mdlMH) *
        outcolor(2, iv2r1C1) *
        out(k5) *
        outlorentz(0,iv3r2L0,k5,mdlMH) *
        outcolor(3, iv3r2C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r3,1,-k1-k2-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r3,1,-k1-k2+k4-p1+ZERO,iv2r3L1,3,iv2r3C3,
            idx2r2,-1,k1+k2+p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r1,0,-k4+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_31,
            idx3r3,1,-p1+ZERO,iv3r3L1,3,iv3r3C3,
            idx3r4,-1,k1+k2-k4+p1+ZERO,iv3r4L1,-3,iv3r4C3,
            idx3r1,0,-k3+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r2,0,-k5+ZERO,iv3r2L0,1,iv3r2C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv3r3C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv3r3L1)*
        propcolor(3,iv2r2C3,iv1r3C3) *
        proplorentz(1,-k1-k2-p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv1r3L1)*
        propcolor(3,iv3r4C3,iv2r3C3) *
        proplorentz(1,-k1-k2+k4-p1+ZERO,mdlMT,mdlWT,0,iv3r4L1,iv2r3L1)
;
*--#] diagram13:

*--#[ diagram14:
Id diag14 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv3r1L0,k3,mdlMH) *
        outcolor(1, iv3r1C1) *
        out(k4) *
        outlorentz(0,iv2r1L0,k4,mdlMH) *
        outcolor(2, iv2r1C1) *
        out(k5) *
        outlorentz(0,iv3r2L0,k5,mdlMH) *
        outcolor(3, iv3r2C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1-k2-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r2,1,k1+k2+p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r3,-1,-k1-k2+k4-p1+ZERO,iv2r3L1,-3,iv2r3C3,
            idx2r1,0,-k4+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_31,
            idx3r4,1,k1+k2-k4+p1+ZERO,iv3r4L1,3,iv3r4C3,
            idx3r3,-1,-p1+ZERO,iv3r3L1,-3,iv3r3C3,
            idx3r1,0,-k3+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r2,0,-k5+ZERO,iv3r2L0,1,iv3r2C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv3r3C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv3r3L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv2r2C3) *
        proplorentz(1,k1+k2+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv2r2L1)*
        propcolor(3,iv2r3C3,iv3r4C3) *
        proplorentz(1,k1+k2-k4+p1+ZERO,mdlMT,mdlWT,0,iv2r3L1,iv3r4L1)
;
*--#] diagram14:

*--#[ diagram15:
Id diag15 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv3r1L0,k3,mdlMH) *
        outcolor(1, iv3r1C1) *
        out(k4) *
        outlorentz(0,iv3r2L0,k4,mdlMH) *
        outcolor(2, iv3r2C1) *
        out(k5) *
        outlorentz(0,iv2r1L0,k5,mdlMH) *
        outcolor(3, iv2r1C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r3,1,-k1-k2-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r3,1,-k3-k4-p1+ZERO,iv2r3L1,3,iv2r3C3,
            idx2r2,-1,k1+k2+p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r1,0,-k5+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_31,
            idx3r3,1,-p1+ZERO,iv3r3L1,3,iv3r3C3,
            idx3r4,-1,k3+k4+p1+ZERO,iv3r4L1,-3,iv3r4C3,
            idx3r1,0,-k3+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r2,0,-k4+ZERO,iv3r2L0,1,iv3r2C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv3r3C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv3r3L1)*
        propcolor(3,iv2r2C3,iv1r3C3) *
        proplorentz(1,-k1-k2-p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv1r3L1)*
        propcolor(3,iv3r4C3,iv2r3C3) *
        proplorentz(1,-k3-k4-p1+ZERO,mdlMT,mdlWT,0,iv3r4L1,iv2r3L1)
;
*--#] diagram15:

*--#[ diagram16:
Id diag16 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv3r1L0,k3,mdlMH) *
        outcolor(1, iv3r1C1) *
        out(k4) *
        outlorentz(0,iv3r2L0,k4,mdlMH) *
        outcolor(2, iv3r2C1) *
        out(k5) *
        outlorentz(0,iv2r1L0,k5,mdlMH) *
        outcolor(3, iv2r1C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1-k2-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r2,1,k1+k2+p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r3,-1,-k3-k4-p1+ZERO,iv2r3L1,-3,iv2r3C3,
            idx2r1,0,-k5+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_31,
            idx3r4,1,k3+k4+p1+ZERO,iv3r4L1,3,iv3r4C3,
            idx3r3,-1,-p1+ZERO,iv3r3L1,-3,iv3r3C3,
            idx3r1,0,-k3+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r2,0,-k4+ZERO,iv3r2L0,1,iv3r2C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv3r3C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv3r3L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv2r2C3) *
        proplorentz(1,k1+k2+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv2r2L1)*
        propcolor(3,iv2r3C3,iv3r4C3) *
        proplorentz(1,k3+k4+p1+ZERO,mdlMT,mdlWT,0,iv2r3L1,iv3r4L1)
;
*--#] diagram16:

*--#[ diagram17:
Id diag17 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv3r1L0,k3,mdlMH) *
        outcolor(1, iv3r1C1) *
        out(k4) *
        outlorentz(0,iv2r1L0,k4,mdlMH) *
        outcolor(2, iv2r1C1) *
        out(k5) *
        outlorentz(0,iv2r2L0,k5,mdlMH) *
        outcolor(3, iv2r2C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r3,1,-k1-k2-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_2,
            idx2r1,0,-k4+ZERO,iv2r1L0,1,iv2r1C1,
            idx2r2,0,-k5+ZERO,iv2r2L0,1,iv2r2C1,
            idx2r3,0,k1+k2-k3+ZERO,iv2r3L0,1,iv2r3C1)*
        vertex(iv3, V_31,
            idx3r2,1,-p1+ZERO,iv3r2L1,3,iv3r2C3,
            idx3r3,-1,k1+k2+p1+ZERO,iv3r3L1,-3,iv3r3C3,
            idx3r1,0,-k3+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r4,0,-k1-k2+k3+ZERO,iv3r4L0,1,iv3r4C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv3r2C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv3r2L1)*
        propcolor(3,iv3r3C3,iv1r3C3) *
        proplorentz(1,-k1-k2-p1+ZERO,mdlMT,mdlWT,0,iv3r3L1,iv1r3L1)*
        propcolor(1,iv2r3C1,iv3r4C1) *
        proplorentz(0,-k1-k2+k3+ZERO,mdlMH,mdlWH,0,iv2r3L0,iv3r4L0)
;
*--#] diagram17:

*--#[ diagram18:
Id diag18 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv3r1L0,k3,mdlMH) *
        outcolor(1, iv3r1C1) *
        out(k4) *
        outlorentz(0,iv2r1L0,k4,mdlMH) *
        outcolor(2, iv2r1C1) *
        out(k5) *
        outlorentz(0,iv2r2L0,k5,mdlMH) *
        outcolor(3, iv2r2C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1-k2-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_2,
            idx2r1,0,-k4+ZERO,iv2r1L0,1,iv2r1C1,
            idx2r2,0,-k5+ZERO,iv2r2L0,1,iv2r2C1,
            idx2r3,0,k1+k2-k3+ZERO,iv2r3L0,1,iv2r3C1)*
        vertex(iv3, V_31,
            idx3r3,1,k1+k2+p1+ZERO,iv3r3L1,3,iv3r3C3,
            idx3r2,-1,-p1+ZERO,iv3r2L1,-3,iv3r2C3,
            idx3r1,0,-k3+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r4,0,-k1-k2+k3+ZERO,iv3r4L0,1,iv3r4C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv3r2C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv3r2L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv3r3C3) *
        proplorentz(1,k1+k2+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv3r3L1)*
        propcolor(1,iv2r3C1,iv3r4C1) *
        proplorentz(0,-k1-k2+k3+ZERO,mdlMH,mdlWH,0,iv2r3L0,iv3r4L0)
;
*--#] diagram18:

*--#[ diagram19:
Id diag19 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv2r1L0,k3,mdlMH) *
        outcolor(1, iv2r1C1) *
        out(k4) *
        outlorentz(0,iv3r1L0,k4,mdlMH) *
        outcolor(2, iv3r1C1) *
        out(k5) *
        outlorentz(0,iv2r2L0,k5,mdlMH) *
        outcolor(3, iv2r2C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r3,1,-k1-k2-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_2,
            idx2r1,0,-k3+ZERO,iv2r1L0,1,iv2r1C1,
            idx2r2,0,-k5+ZERO,iv2r2L0,1,iv2r2C1,
            idx2r3,0,k1+k2-k4+ZERO,iv2r3L0,1,iv2r3C1)*
        vertex(iv3, V_31,
            idx3r2,1,-p1+ZERO,iv3r2L1,3,iv3r2C3,
            idx3r3,-1,k1+k2+p1+ZERO,iv3r3L1,-3,iv3r3C3,
            idx3r1,0,-k4+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r4,0,-k1-k2+k4+ZERO,iv3r4L0,1,iv3r4C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv3r2C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv3r2L1)*
        propcolor(3,iv3r3C3,iv1r3C3) *
        proplorentz(1,-k1-k2-p1+ZERO,mdlMT,mdlWT,0,iv3r3L1,iv1r3L1)*
        propcolor(1,iv2r3C1,iv3r4C1) *
        proplorentz(0,-k1-k2+k4+ZERO,mdlMH,mdlWH,0,iv2r3L0,iv3r4L0)
;
*--#] diagram19:

*--#[ diagram20:
Id diag20 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv2r1L0,k3,mdlMH) *
        outcolor(1, iv2r1C1) *
        out(k4) *
        outlorentz(0,iv3r1L0,k4,mdlMH) *
        outcolor(2, iv3r1C1) *
        out(k5) *
        outlorentz(0,iv2r2L0,k5,mdlMH) *
        outcolor(3, iv2r2C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1-k2-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_2,
            idx2r1,0,-k3+ZERO,iv2r1L0,1,iv2r1C1,
            idx2r2,0,-k5+ZERO,iv2r2L0,1,iv2r2C1,
            idx2r3,0,k1+k2-k4+ZERO,iv2r3L0,1,iv2r3C1)*
        vertex(iv3, V_31,
            idx3r3,1,k1+k2+p1+ZERO,iv3r3L1,3,iv3r3C3,
            idx3r2,-1,-p1+ZERO,iv3r2L1,-3,iv3r2C3,
            idx3r1,0,-k4+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r4,0,-k1-k2+k4+ZERO,iv3r4L0,1,iv3r4C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv3r2C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv3r2L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv3r3C3) *
        proplorentz(1,k1+k2+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv3r3L1)*
        propcolor(1,iv2r3C1,iv3r4C1) *
        proplorentz(0,-k1-k2+k4+ZERO,mdlMH,mdlWH,0,iv2r3L0,iv3r4L0)
;
*--#] diagram20:

*--#[ diagram21:
Id diag21 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv2r1L0,k3,mdlMH) *
        outcolor(1, iv2r1C1) *
        out(k4) *
        outlorentz(0,iv2r2L0,k4,mdlMH) *
        outcolor(2, iv2r2C1) *
        out(k5) *
        outlorentz(0,iv3r1L0,k5,mdlMH) *
        outcolor(3, iv3r1C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r3,1,-k1-k2-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_2,
            idx2r1,0,-k3+ZERO,iv2r1L0,1,iv2r1C1,
            idx2r2,0,-k4+ZERO,iv2r2L0,1,iv2r2C1,
            idx2r3,0,k3+k4+ZERO,iv2r3L0,1,iv2r3C1)*
        vertex(iv3, V_31,
            idx3r2,1,-p1+ZERO,iv3r2L1,3,iv3r2C3,
            idx3r3,-1,k1+k2+p1+ZERO,iv3r3L1,-3,iv3r3C3,
            idx3r1,0,-k5+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r4,0,-k3-k4+ZERO,iv3r4L0,1,iv3r4C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv3r2C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv3r2L1)*
        propcolor(3,iv3r3C3,iv1r3C3) *
        proplorentz(1,-k1-k2-p1+ZERO,mdlMT,mdlWT,0,iv3r3L1,iv1r3L1)*
        propcolor(1,iv2r3C1,iv3r4C1) *
        proplorentz(0,-k3-k4+ZERO,mdlMH,mdlWH,0,iv2r3L0,iv3r4L0)
;
*--#] diagram21:

*--#[ diagram22:
Id diag22 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv2r1L0,k3,mdlMH) *
        outcolor(1, iv2r1C1) *
        out(k4) *
        outlorentz(0,iv2r2L0,k4,mdlMH) *
        outcolor(2, iv2r2C1) *
        out(k5) *
        outlorentz(0,iv3r1L0,k5,mdlMH) *
        outcolor(3, iv3r1C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1-k2-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_2,
            idx2r1,0,-k3+ZERO,iv2r1L0,1,iv2r1C1,
            idx2r2,0,-k4+ZERO,iv2r2L0,1,iv2r2C1,
            idx2r3,0,k3+k4+ZERO,iv2r3L0,1,iv2r3C1)*
        vertex(iv3, V_31,
            idx3r3,1,k1+k2+p1+ZERO,iv3r3L1,3,iv3r3C3,
            idx3r2,-1,-p1+ZERO,iv3r2L1,-3,iv3r2C3,
            idx3r1,0,-k5+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r4,0,-k3-k4+ZERO,iv3r4L0,1,iv3r4C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv3r2C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv3r2L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv3r3C3) *
        proplorentz(1,k1+k2+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv3r3L1)*
        propcolor(1,iv2r3C1,iv3r4C1) *
        proplorentz(0,-k3-k4+ZERO,mdlMH,mdlWH,0,iv2r3L0,iv3r4L0)
;
*--#] diagram22:

*--#[ diagram23:
Id diag23 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv2r1L2,k2,0) *
        inpcolor(2, iv2r1C8) *
        out(k3) *
        outlorentz(0,iv1r1L0,k3,mdlMH) *
        outcolor(1, iv1r1C1) *
        out(k4) *
        outlorentz(0,iv3r1L0,k4,mdlMH) *
        outcolor(2, iv3r1C1) *
        out(k5) *
        outlorentz(0,iv3r2L0,k5,mdlMH) *
        outcolor(3, iv3r2C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_29,
            idx1r3,1,-k1+k3-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,0,-k3+ZERO,iv1r1L0,1,iv1r1C1)*
        vertex(iv2, V_58,
            idx2r3,1,-k1-k2+k3-p1+ZERO,iv2r3L1,3,iv2r3C3,
            idx2r2,-1,k1-k3+p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r1,2,k2+ZERO,iv2r1L2,8,iv2r1C8)*
        vertex(iv3, V_31,
            idx3r3,1,-p1+ZERO,iv3r3L1,3,iv3r3C3,
            idx3r4,-1,k1+k2-k3+p1+ZERO,iv3r4L1,-3,iv3r4C3,
            idx3r1,0,-k4+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r2,0,-k5+ZERO,iv3r2L0,1,iv3r2C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv3r3C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv3r3L1)*
        propcolor(3,iv2r2C3,iv1r3C3) *
        proplorentz(1,-k1+k3-p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv1r3L1)*
        propcolor(3,iv3r4C3,iv2r3C3) *
        proplorentz(1,-k1-k2+k3-p1+ZERO,mdlMT,mdlWT,0,iv3r4L1,iv2r3L1)
;
*--#] diagram23:

*--#[ diagram24:
Id diag24 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv2r1L2,k2,0) *
        inpcolor(2, iv2r1C8) *
        out(k3) *
        outlorentz(0,iv1r1L0,k3,mdlMH) *
        outcolor(1, iv1r1C1) *
        out(k4) *
        outlorentz(0,iv3r1L0,k4,mdlMH) *
        outcolor(2, iv3r1C1) *
        out(k5) *
        outlorentz(0,iv3r2L0,k5,mdlMH) *
        outcolor(3, iv3r2C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_29,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1+k3-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,0,-k3+ZERO,iv1r1L0,1,iv1r1C1)*
        vertex(iv2, V_58,
            idx2r2,1,k1-k3+p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r3,-1,-k1-k2+k3-p1+ZERO,iv2r3L1,-3,iv2r3C3,
            idx2r1,2,k2+ZERO,iv2r1L2,8,iv2r1C8)*
        vertex(iv3, V_31,
            idx3r4,1,k1+k2-k3+p1+ZERO,iv3r4L1,3,iv3r4C3,
            idx3r3,-1,-p1+ZERO,iv3r3L1,-3,iv3r3C3,
            idx3r1,0,-k4+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r2,0,-k5+ZERO,iv3r2L0,1,iv3r2C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv3r3C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv3r3L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv2r2C3) *
        proplorentz(1,k1-k3+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv2r2L1)*
        propcolor(3,iv2r3C3,iv3r4C3) *
        proplorentz(1,k1+k2-k3+p1+ZERO,mdlMT,mdlWT,0,iv2r3L1,iv3r4L1)
;
*--#] diagram24:

*--#[ diagram25:
Id diag25 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv2r1L2,k2,0) *
        inpcolor(2, iv2r1C8) *
        out(k3) *
        outlorentz(0,iv3r1L0,k3,mdlMH) *
        outcolor(1, iv3r1C1) *
        out(k4) *
        outlorentz(0,iv1r1L0,k4,mdlMH) *
        outcolor(2, iv1r1C1) *
        out(k5) *
        outlorentz(0,iv3r2L0,k5,mdlMH) *
        outcolor(3, iv3r2C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_29,
            idx1r3,1,-k1+k4-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,0,-k4+ZERO,iv1r1L0,1,iv1r1C1)*
        vertex(iv2, V_58,
            idx2r3,1,-k1-k2+k4-p1+ZERO,iv2r3L1,3,iv2r3C3,
            idx2r2,-1,k1-k4+p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r1,2,k2+ZERO,iv2r1L2,8,iv2r1C8)*
        vertex(iv3, V_31,
            idx3r3,1,-p1+ZERO,iv3r3L1,3,iv3r3C3,
            idx3r4,-1,k1+k2-k4+p1+ZERO,iv3r4L1,-3,iv3r4C3,
            idx3r1,0,-k3+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r2,0,-k5+ZERO,iv3r2L0,1,iv3r2C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv3r3C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv3r3L1)*
        propcolor(3,iv2r2C3,iv1r3C3) *
        proplorentz(1,-k1+k4-p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv1r3L1)*
        propcolor(3,iv3r4C3,iv2r3C3) *
        proplorentz(1,-k1-k2+k4-p1+ZERO,mdlMT,mdlWT,0,iv3r4L1,iv2r3L1)
;
*--#] diagram25:

*--#[ diagram26:
Id diag26 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv2r1L2,k2,0) *
        inpcolor(2, iv2r1C8) *
        out(k3) *
        outlorentz(0,iv3r1L0,k3,mdlMH) *
        outcolor(1, iv3r1C1) *
        out(k4) *
        outlorentz(0,iv1r1L0,k4,mdlMH) *
        outcolor(2, iv1r1C1) *
        out(k5) *
        outlorentz(0,iv3r2L0,k5,mdlMH) *
        outcolor(3, iv3r2C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_29,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1+k4-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,0,-k4+ZERO,iv1r1L0,1,iv1r1C1)*
        vertex(iv2, V_58,
            idx2r2,1,k1-k4+p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r3,-1,-k1-k2+k4-p1+ZERO,iv2r3L1,-3,iv2r3C3,
            idx2r1,2,k2+ZERO,iv2r1L2,8,iv2r1C8)*
        vertex(iv3, V_31,
            idx3r4,1,k1+k2-k4+p1+ZERO,iv3r4L1,3,iv3r4C3,
            idx3r3,-1,-p1+ZERO,iv3r3L1,-3,iv3r3C3,
            idx3r1,0,-k3+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r2,0,-k5+ZERO,iv3r2L0,1,iv3r2C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv3r3C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv3r3L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv2r2C3) *
        proplorentz(1,k1-k4+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv2r2L1)*
        propcolor(3,iv2r3C3,iv3r4C3) *
        proplorentz(1,k1+k2-k4+p1+ZERO,mdlMT,mdlWT,0,iv2r3L1,iv3r4L1)
;
*--#] diagram26:

*--#[ diagram27:
Id diag27 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv2r1L2,k2,0) *
        inpcolor(2, iv2r1C8) *
        out(k3) *
        outlorentz(0,iv3r1L0,k3,mdlMH) *
        outcolor(1, iv3r1C1) *
        out(k4) *
        outlorentz(0,iv3r2L0,k4,mdlMH) *
        outcolor(2, iv3r2C1) *
        out(k5) *
        outlorentz(0,iv1r1L0,k5,mdlMH) *
        outcolor(3, iv1r1C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_29,
            idx1r3,1,k2-k3-k4-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,0,-k5+ZERO,iv1r1L0,1,iv1r1C1)*
        vertex(iv2, V_58,
            idx2r3,1,-k3-k4-p1+ZERO,iv2r3L1,3,iv2r3C3,
            idx2r2,-1,-k2+k3+k4+p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r1,2,k2+ZERO,iv2r1L2,8,iv2r1C8)*
        vertex(iv3, V_31,
            idx3r3,1,-p1+ZERO,iv3r3L1,3,iv3r3C3,
            idx3r4,-1,k3+k4+p1+ZERO,iv3r4L1,-3,iv3r4C3,
            idx3r1,0,-k3+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r2,0,-k4+ZERO,iv3r2L0,1,iv3r2C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv3r3C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv3r3L1)*
        propcolor(3,iv2r2C3,iv1r3C3) *
        proplorentz(1,k2-k3-k4-p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv1r3L1)*
        propcolor(3,iv3r4C3,iv2r3C3) *
        proplorentz(1,-k3-k4-p1+ZERO,mdlMT,mdlWT,0,iv3r4L1,iv2r3L1)
;
*--#] diagram27:

*--#[ diagram28:
Id diag28 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv2r1L2,k2,0) *
        inpcolor(2, iv2r1C8) *
        out(k3) *
        outlorentz(0,iv3r1L0,k3,mdlMH) *
        outcolor(1, iv3r1C1) *
        out(k4) *
        outlorentz(0,iv3r2L0,k4,mdlMH) *
        outcolor(2, iv3r2C1) *
        out(k5) *
        outlorentz(0,iv1r1L0,k5,mdlMH) *
        outcolor(3, iv1r1C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_29,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,k2-k3-k4-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,0,-k5+ZERO,iv1r1L0,1,iv1r1C1)*
        vertex(iv2, V_58,
            idx2r2,1,-k2+k3+k4+p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r3,-1,-k3-k4-p1+ZERO,iv2r3L1,-3,iv2r3C3,
            idx2r1,2,k2+ZERO,iv2r1L2,8,iv2r1C8)*
        vertex(iv3, V_31,
            idx3r4,1,k3+k4+p1+ZERO,iv3r4L1,3,iv3r4C3,
            idx3r3,-1,-p1+ZERO,iv3r3L1,-3,iv3r3C3,
            idx3r1,0,-k3+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r2,0,-k4+ZERO,iv3r2L0,1,iv3r2C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv3r3C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv3r3L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv2r2C3) *
        proplorentz(1,-k2+k3+k4+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv2r2L1)*
        propcolor(3,iv2r3C3,iv3r4C3) *
        proplorentz(1,k3+k4+p1+ZERO,mdlMT,mdlWT,0,iv2r3L1,iv3r4L1)
;
*--#] diagram28:

*--#[ diagram29:
Id diag29 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv3r1L0,k3,mdlMH) *
        outcolor(1, iv3r1C1) *
        out(k4) *
        outlorentz(0,iv4r1L0,k4,mdlMH) *
        outcolor(2, iv4r1C1) *
        out(k5) *
        outlorentz(0,iv4r2L0,k5,mdlMH) *
        outcolor(3, iv4r2C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r3,1,-k1-k2-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r1,1,-p1+ZERO,iv2r1L1,3,iv2r1C3,
            idx2r2,-1,k1+k2+p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r3,0,-k1-k2+ZERO,iv2r3L0,1,iv2r3C1)*
        vertex(iv3, V_2,
            idx3r1,0,-k3+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r2,0,k1+k2+ZERO,iv3r2L0,1,iv3r2C1,
            idx3r3,0,-k1-k2+k3+ZERO,iv3r3L0,1,iv3r3C1)*
        vertex(iv4, V_2,
            idx4r1,0,-k4+ZERO,iv4r1L0,1,iv4r1C1,
            idx4r2,0,-k5+ZERO,iv4r2L0,1,iv4r2C1,
            idx4r3,0,k1+k2-k3+ZERO,iv4r3L0,1,iv4r3C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv2r1C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv2r1L1)*
        propcolor(3,iv2r2C3,iv1r3C3) *
        proplorentz(1,-k1-k2-p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv1r3L1)*
        propcolor(1,iv2r3C1,iv3r2C1) *
        proplorentz(0,k1+k2+ZERO,mdlMH,mdlWH,0,iv2r3L0,iv3r2L0)*
        propcolor(1,iv3r3C1,iv4r3C1) *
        proplorentz(0,k1+k2-k3+ZERO,mdlMH,mdlWH,0,iv3r3L0,iv4r3L0)
;
*--#] diagram29:

*--#[ diagram30:
Id diag30 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv3r1L0,k3,mdlMH) *
        outcolor(1, iv3r1C1) *
        out(k4) *
        outlorentz(0,iv4r1L0,k4,mdlMH) *
        outcolor(2, iv4r1C1) *
        out(k5) *
        outlorentz(0,iv4r2L0,k5,mdlMH) *
        outcolor(3, iv4r2C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1-k2-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r2,1,k1+k2+p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r1,-1,-p1+ZERO,iv2r1L1,-3,iv2r1C3,
            idx2r3,0,-k1-k2+ZERO,iv2r3L0,1,iv2r3C1)*
        vertex(iv3, V_2,
            idx3r1,0,-k3+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r2,0,k1+k2+ZERO,iv3r2L0,1,iv3r2C1,
            idx3r3,0,-k1-k2+k3+ZERO,iv3r3L0,1,iv3r3C1)*
        vertex(iv4, V_2,
            idx4r1,0,-k4+ZERO,iv4r1L0,1,iv4r1C1,
            idx4r2,0,-k5+ZERO,iv4r2L0,1,iv4r2C1,
            idx4r3,0,k1+k2-k3+ZERO,iv4r3L0,1,iv4r3C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv2r1C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv2r1L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv2r2C3) *
        proplorentz(1,k1+k2+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv2r2L1)*
        propcolor(1,iv2r3C1,iv3r2C1) *
        proplorentz(0,k1+k2+ZERO,mdlMH,mdlWH,0,iv2r3L0,iv3r2L0)*
        propcolor(1,iv3r3C1,iv4r3C1) *
        proplorentz(0,k1+k2-k3+ZERO,mdlMH,mdlWH,0,iv3r3L0,iv4r3L0)
;
*--#] diagram30:

*--#[ diagram31:
Id diag31 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv4r1L0,k3,mdlMH) *
        outcolor(1, iv4r1C1) *
        out(k4) *
        outlorentz(0,iv3r1L0,k4,mdlMH) *
        outcolor(2, iv3r1C1) *
        out(k5) *
        outlorentz(0,iv4r2L0,k5,mdlMH) *
        outcolor(3, iv4r2C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r3,1,-k1-k2-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r1,1,-p1+ZERO,iv2r1L1,3,iv2r1C3,
            idx2r2,-1,k1+k2+p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r3,0,-k1-k2+ZERO,iv2r3L0,1,iv2r3C1)*
        vertex(iv3, V_2,
            idx3r1,0,-k4+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r2,0,k1+k2+ZERO,iv3r2L0,1,iv3r2C1,
            idx3r3,0,-k1-k2+k4+ZERO,iv3r3L0,1,iv3r3C1)*
        vertex(iv4, V_2,
            idx4r1,0,-k3+ZERO,iv4r1L0,1,iv4r1C1,
            idx4r2,0,-k5+ZERO,iv4r2L0,1,iv4r2C1,
            idx4r3,0,k1+k2-k4+ZERO,iv4r3L0,1,iv4r3C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv2r1C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv2r1L1)*
        propcolor(3,iv2r2C3,iv1r3C3) *
        proplorentz(1,-k1-k2-p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv1r3L1)*
        propcolor(1,iv2r3C1,iv3r2C1) *
        proplorentz(0,k1+k2+ZERO,mdlMH,mdlWH,0,iv2r3L0,iv3r2L0)*
        propcolor(1,iv3r3C1,iv4r3C1) *
        proplorentz(0,k1+k2-k4+ZERO,mdlMH,mdlWH,0,iv3r3L0,iv4r3L0)
;
*--#] diagram31:

*--#[ diagram32:
Id diag32 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv4r1L0,k3,mdlMH) *
        outcolor(1, iv4r1C1) *
        out(k4) *
        outlorentz(0,iv3r1L0,k4,mdlMH) *
        outcolor(2, iv3r1C1) *
        out(k5) *
        outlorentz(0,iv4r2L0,k5,mdlMH) *
        outcolor(3, iv4r2C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1-k2-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r2,1,k1+k2+p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r1,-1,-p1+ZERO,iv2r1L1,-3,iv2r1C3,
            idx2r3,0,-k1-k2+ZERO,iv2r3L0,1,iv2r3C1)*
        vertex(iv3, V_2,
            idx3r1,0,-k4+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r2,0,k1+k2+ZERO,iv3r2L0,1,iv3r2C1,
            idx3r3,0,-k1-k2+k4+ZERO,iv3r3L0,1,iv3r3C1)*
        vertex(iv4, V_2,
            idx4r1,0,-k3+ZERO,iv4r1L0,1,iv4r1C1,
            idx4r2,0,-k5+ZERO,iv4r2L0,1,iv4r2C1,
            idx4r3,0,k1+k2-k4+ZERO,iv4r3L0,1,iv4r3C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv2r1C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv2r1L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv2r2C3) *
        proplorentz(1,k1+k2+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv2r2L1)*
        propcolor(1,iv2r3C1,iv3r2C1) *
        proplorentz(0,k1+k2+ZERO,mdlMH,mdlWH,0,iv2r3L0,iv3r2L0)*
        propcolor(1,iv3r3C1,iv4r3C1) *
        proplorentz(0,k1+k2-k4+ZERO,mdlMH,mdlWH,0,iv3r3L0,iv4r3L0)
;
*--#] diagram32:

*--#[ diagram33:
Id diag33 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv4r1L0,k3,mdlMH) *
        outcolor(1, iv4r1C1) *
        out(k4) *
        outlorentz(0,iv4r2L0,k4,mdlMH) *
        outcolor(2, iv4r2C1) *
        out(k5) *
        outlorentz(0,iv3r1L0,k5,mdlMH) *
        outcolor(3, iv3r1C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r3,1,-k1-k2-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r1,1,-p1+ZERO,iv2r1L1,3,iv2r1C3,
            idx2r2,-1,k1+k2+p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r3,0,-k1-k2+ZERO,iv2r3L0,1,iv2r3C1)*
        vertex(iv3, V_2,
            idx3r1,0,-k5+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r2,0,k1+k2+ZERO,iv3r2L0,1,iv3r2C1,
            idx3r3,0,-k3-k4+ZERO,iv3r3L0,1,iv3r3C1)*
        vertex(iv4, V_2,
            idx4r1,0,-k3+ZERO,iv4r1L0,1,iv4r1C1,
            idx4r2,0,-k4+ZERO,iv4r2L0,1,iv4r2C1,
            idx4r3,0,k3+k4+ZERO,iv4r3L0,1,iv4r3C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv2r1C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv2r1L1)*
        propcolor(3,iv2r2C3,iv1r3C3) *
        proplorentz(1,-k1-k2-p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv1r3L1)*
        propcolor(1,iv2r3C1,iv3r2C1) *
        proplorentz(0,k1+k2+ZERO,mdlMH,mdlWH,0,iv2r3L0,iv3r2L0)*
        propcolor(1,iv3r3C1,iv4r3C1) *
        proplorentz(0,k3+k4+ZERO,mdlMH,mdlWH,0,iv3r3L0,iv4r3L0)
;
*--#] diagram33:

*--#[ diagram34:
Id diag34 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv4r1L0,k3,mdlMH) *
        outcolor(1, iv4r1C1) *
        out(k4) *
        outlorentz(0,iv4r2L0,k4,mdlMH) *
        outcolor(2, iv4r2C1) *
        out(k5) *
        outlorentz(0,iv3r1L0,k5,mdlMH) *
        outcolor(3, iv3r1C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1-k2-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r2,1,k1+k2+p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r1,-1,-p1+ZERO,iv2r1L1,-3,iv2r1C3,
            idx2r3,0,-k1-k2+ZERO,iv2r3L0,1,iv2r3C1)*
        vertex(iv3, V_2,
            idx3r1,0,-k5+ZERO,iv3r1L0,1,iv3r1C1,
            idx3r2,0,k1+k2+ZERO,iv3r2L0,1,iv3r2C1,
            idx3r3,0,-k3-k4+ZERO,iv3r3L0,1,iv3r3C1)*
        vertex(iv4, V_2,
            idx4r1,0,-k3+ZERO,iv4r1L0,1,iv4r1C1,
            idx4r2,0,-k4+ZERO,iv4r2L0,1,iv4r2C1,
            idx4r3,0,k3+k4+ZERO,iv4r3L0,1,iv4r3C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv2r1C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv2r1L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv2r2C3) *
        proplorentz(1,k1+k2+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv2r2L1)*
        propcolor(1,iv2r3C1,iv3r2C1) *
        proplorentz(0,k1+k2+ZERO,mdlMH,mdlWH,0,iv2r3L0,iv3r2L0)*
        propcolor(1,iv3r3C1,iv4r3C1) *
        proplorentz(0,k3+k4+ZERO,mdlMH,mdlWH,0,iv3r3L0,iv4r3L0)
;
*--#] diagram34:

*--#[ diagram35:
Id diag35 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv2r1L0,k3,mdlMH) *
        outcolor(1, iv2r1C1) *
        out(k4) *
        outlorentz(0,iv4r1L0,k4,mdlMH) *
        outcolor(2, iv4r1C1) *
        out(k5) *
        outlorentz(0,iv4r2L0,k5,mdlMH) *
        outcolor(3, iv4r2C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r3,1,-k1-k2-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r2,1,-p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r3,-1,k3+p1+ZERO,iv2r3L1,-3,iv2r3C3,
            idx2r1,0,-k3+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_29,
            idx3r2,1,-k3-p1+ZERO,iv3r2L1,3,iv3r2C3,
            idx3r1,-1,k1+k2+p1+ZERO,iv3r1L1,-3,iv3r1C3,
            idx3r3,0,-k1-k2+k3+ZERO,iv3r3L0,1,iv3r3C1)*
        vertex(iv4, V_2,
            idx4r1,0,-k4+ZERO,iv4r1L0,1,iv4r1C1,
            idx4r2,0,-k5+ZERO,iv4r2L0,1,iv4r2C1,
            idx4r3,0,k1+k2-k3+ZERO,iv4r3L0,1,iv4r3C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv2r2C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv2r2L1)*
        propcolor(3,iv3r1C3,iv1r3C3) *
        proplorentz(1,-k1-k2-p1+ZERO,mdlMT,mdlWT,0,iv3r1L1,iv1r3L1)*
        propcolor(3,iv2r3C3,iv3r2C3) *
        proplorentz(1,-k3-p1+ZERO,mdlMT,mdlWT,0,iv2r3L1,iv3r2L1)*
        propcolor(1,iv3r3C1,iv4r3C1) *
        proplorentz(0,k1+k2-k3+ZERO,mdlMH,mdlWH,0,iv3r3L0,iv4r3L0)
;
*--#] diagram35:

*--#[ diagram36:
Id diag36 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv2r1L0,k3,mdlMH) *
        outcolor(1, iv2r1C1) *
        out(k4) *
        outlorentz(0,iv4r1L0,k4,mdlMH) *
        outcolor(2, iv4r1C1) *
        out(k5) *
        outlorentz(0,iv4r2L0,k5,mdlMH) *
        outcolor(3, iv4r2C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1-k2-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r3,1,k3+p1+ZERO,iv2r3L1,3,iv2r3C3,
            idx2r2,-1,-p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r1,0,-k3+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_29,
            idx3r1,1,k1+k2+p1+ZERO,iv3r1L1,3,iv3r1C3,
            idx3r2,-1,-k3-p1+ZERO,iv3r2L1,-3,iv3r2C3,
            idx3r3,0,-k1-k2+k3+ZERO,iv3r3L0,1,iv3r3C1)*
        vertex(iv4, V_2,
            idx4r1,0,-k4+ZERO,iv4r1L0,1,iv4r1C1,
            idx4r2,0,-k5+ZERO,iv4r2L0,1,iv4r2C1,
            idx4r3,0,k1+k2-k3+ZERO,iv4r3L0,1,iv4r3C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv2r2C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv3r1C3) *
        proplorentz(1,k1+k2+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv3r1L1)*
        propcolor(3,iv3r2C3,iv2r3C3) *
        proplorentz(1,k3+p1+ZERO,mdlMT,mdlWT,0,iv3r2L1,iv2r3L1)*
        propcolor(1,iv3r3C1,iv4r3C1) *
        proplorentz(0,k1+k2-k3+ZERO,mdlMH,mdlWH,0,iv3r3L0,iv4r3L0)
;
*--#] diagram36:

*--#[ diagram37:
Id diag37 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv2r1L0,k3,mdlMH) *
        outcolor(1, iv2r1C1) *
        out(k4) *
        outlorentz(0,iv3r1L0,k4,mdlMH) *
        outcolor(2, iv3r1C1) *
        out(k5) *
        outlorentz(0,iv4r1L0,k5,mdlMH) *
        outcolor(3, iv4r1C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r3,1,-k1-k2-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r2,1,-p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r3,-1,k3+p1+ZERO,iv2r3L1,-3,iv2r3C3,
            idx2r1,0,-k3+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_29,
            idx3r3,1,-k1-k2+k4-p1+ZERO,iv3r3L1,3,iv3r3C3,
            idx3r2,-1,k1+k2+p1+ZERO,iv3r2L1,-3,iv3r2C3,
            idx3r1,0,-k4+ZERO,iv3r1L0,1,iv3r1C1)*
        vertex(iv4, V_29,
            idx4r2,1,-k3-p1+ZERO,iv4r2L1,3,iv4r2C3,
            idx4r3,-1,k1+k2-k4+p1+ZERO,iv4r3L1,-3,iv4r3C3,
            idx4r1,0,-k5+ZERO,iv4r1L0,1,iv4r1C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv2r2C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv2r2L1)*
        propcolor(3,iv3r2C3,iv1r3C3) *
        proplorentz(1,-k1-k2-p1+ZERO,mdlMT,mdlWT,0,iv3r2L1,iv1r3L1)*
        propcolor(3,iv2r3C3,iv4r2C3) *
        proplorentz(1,-k3-p1+ZERO,mdlMT,mdlWT,0,iv2r3L1,iv4r2L1)*
        propcolor(3,iv4r3C3,iv3r3C3) *
        proplorentz(1,-k1-k2+k4-p1+ZERO,mdlMT,mdlWT,0,iv4r3L1,iv3r3L1)
;
*--#] diagram37:

*--#[ diagram38:
Id diag38 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv2r1L0,k3,mdlMH) *
        outcolor(1, iv2r1C1) *
        out(k4) *
        outlorentz(0,iv3r1L0,k4,mdlMH) *
        outcolor(2, iv3r1C1) *
        out(k5) *
        outlorentz(0,iv4r1L0,k5,mdlMH) *
        outcolor(3, iv4r1C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1-k2-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r3,1,k3+p1+ZERO,iv2r3L1,3,iv2r3C3,
            idx2r2,-1,-p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r1,0,-k3+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_29,
            idx3r2,1,k1+k2+p1+ZERO,iv3r2L1,3,iv3r2C3,
            idx3r3,-1,-k1-k2+k4-p1+ZERO,iv3r3L1,-3,iv3r3C3,
            idx3r1,0,-k4+ZERO,iv3r1L0,1,iv3r1C1)*
        vertex(iv4, V_29,
            idx4r3,1,k1+k2-k4+p1+ZERO,iv4r3L1,3,iv4r3C3,
            idx4r2,-1,-k3-p1+ZERO,iv4r2L1,-3,iv4r2C3,
            idx4r1,0,-k5+ZERO,iv4r1L0,1,iv4r1C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv2r2C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv3r2C3) *
        proplorentz(1,k1+k2+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv3r2L1)*
        propcolor(3,iv4r2C3,iv2r3C3) *
        proplorentz(1,k3+p1+ZERO,mdlMT,mdlWT,0,iv4r2L1,iv2r3L1)*
        propcolor(3,iv3r3C3,iv4r3C3) *
        proplorentz(1,k1+k2-k4+p1+ZERO,mdlMT,mdlWT,0,iv3r3L1,iv4r3L1)
;
*--#] diagram38:

*--#[ diagram39:
Id diag39 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv2r1L0,k3,mdlMH) *
        outcolor(1, iv2r1C1) *
        out(k4) *
        outlorentz(0,iv4r1L0,k4,mdlMH) *
        outcolor(2, iv4r1C1) *
        out(k5) *
        outlorentz(0,iv3r1L0,k5,mdlMH) *
        outcolor(3, iv3r1C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r3,1,-k1-k2-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r2,1,-p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r3,-1,k3+p1+ZERO,iv2r3L1,-3,iv2r3C3,
            idx2r1,0,-k3+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_29,
            idx3r3,1,-k3-k4-p1+ZERO,iv3r3L1,3,iv3r3C3,
            idx3r2,-1,k1+k2+p1+ZERO,iv3r2L1,-3,iv3r2C3,
            idx3r1,0,-k5+ZERO,iv3r1L0,1,iv3r1C1)*
        vertex(iv4, V_29,
            idx4r2,1,-k3-p1+ZERO,iv4r2L1,3,iv4r2C3,
            idx4r3,-1,k3+k4+p1+ZERO,iv4r3L1,-3,iv4r3C3,
            idx4r1,0,-k4+ZERO,iv4r1L0,1,iv4r1C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv2r2C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv2r2L1)*
        propcolor(3,iv3r2C3,iv1r3C3) *
        proplorentz(1,-k1-k2-p1+ZERO,mdlMT,mdlWT,0,iv3r2L1,iv1r3L1)*
        propcolor(3,iv2r3C3,iv4r2C3) *
        proplorentz(1,-k3-p1+ZERO,mdlMT,mdlWT,0,iv2r3L1,iv4r2L1)*
        propcolor(3,iv4r3C3,iv3r3C3) *
        proplorentz(1,-k3-k4-p1+ZERO,mdlMT,mdlWT,0,iv4r3L1,iv3r3L1)
;
*--#] diagram39:

*--#[ diagram40:
Id diag40 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv2r1L0,k3,mdlMH) *
        outcolor(1, iv2r1C1) *
        out(k4) *
        outlorentz(0,iv4r1L0,k4,mdlMH) *
        outcolor(2, iv4r1C1) *
        out(k5) *
        outlorentz(0,iv3r1L0,k5,mdlMH) *
        outcolor(3, iv3r1C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1-k2-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r3,1,k3+p1+ZERO,iv2r3L1,3,iv2r3C3,
            idx2r2,-1,-p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r1,0,-k3+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_29,
            idx3r2,1,k1+k2+p1+ZERO,iv3r2L1,3,iv3r2C3,
            idx3r3,-1,-k3-k4-p1+ZERO,iv3r3L1,-3,iv3r3C3,
            idx3r1,0,-k5+ZERO,iv3r1L0,1,iv3r1C1)*
        vertex(iv4, V_29,
            idx4r3,1,k3+k4+p1+ZERO,iv4r3L1,3,iv4r3C3,
            idx4r2,-1,-k3-p1+ZERO,iv4r2L1,-3,iv4r2C3,
            idx4r1,0,-k4+ZERO,iv4r1L0,1,iv4r1C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv2r2C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv3r2C3) *
        proplorentz(1,k1+k2+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv3r2L1)*
        propcolor(3,iv4r2C3,iv2r3C3) *
        proplorentz(1,k3+p1+ZERO,mdlMT,mdlWT,0,iv4r2L1,iv2r3L1)*
        propcolor(3,iv3r3C3,iv4r3C3) *
        proplorentz(1,k3+k4+p1+ZERO,mdlMT,mdlWT,0,iv3r3L1,iv4r3L1)
;
*--#] diagram40:

*--#[ diagram41:
Id diag41 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv4r1L0,k3,mdlMH) *
        outcolor(1, iv4r1C1) *
        out(k4) *
        outlorentz(0,iv2r1L0,k4,mdlMH) *
        outcolor(2, iv2r1C1) *
        out(k5) *
        outlorentz(0,iv4r2L0,k5,mdlMH) *
        outcolor(3, iv4r2C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r3,1,-k1-k2-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r2,1,-p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r3,-1,k4+p1+ZERO,iv2r3L1,-3,iv2r3C3,
            idx2r1,0,-k4+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_29,
            idx3r2,1,-k4-p1+ZERO,iv3r2L1,3,iv3r2C3,
            idx3r1,-1,k1+k2+p1+ZERO,iv3r1L1,-3,iv3r1C3,
            idx3r3,0,-k1-k2+k4+ZERO,iv3r3L0,1,iv3r3C1)*
        vertex(iv4, V_2,
            idx4r1,0,-k3+ZERO,iv4r1L0,1,iv4r1C1,
            idx4r2,0,-k5+ZERO,iv4r2L0,1,iv4r2C1,
            idx4r3,0,k1+k2-k4+ZERO,iv4r3L0,1,iv4r3C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv2r2C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv2r2L1)*
        propcolor(3,iv3r1C3,iv1r3C3) *
        proplorentz(1,-k1-k2-p1+ZERO,mdlMT,mdlWT,0,iv3r1L1,iv1r3L1)*
        propcolor(3,iv2r3C3,iv3r2C3) *
        proplorentz(1,-k4-p1+ZERO,mdlMT,mdlWT,0,iv2r3L1,iv3r2L1)*
        propcolor(1,iv3r3C1,iv4r3C1) *
        proplorentz(0,k1+k2-k4+ZERO,mdlMH,mdlWH,0,iv3r3L0,iv4r3L0)
;
*--#] diagram41:

*--#[ diagram42:
Id diag42 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv4r1L0,k3,mdlMH) *
        outcolor(1, iv4r1C1) *
        out(k4) *
        outlorentz(0,iv2r1L0,k4,mdlMH) *
        outcolor(2, iv2r1C1) *
        out(k5) *
        outlorentz(0,iv4r2L0,k5,mdlMH) *
        outcolor(3, iv4r2C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1-k2-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r3,1,k4+p1+ZERO,iv2r3L1,3,iv2r3C3,
            idx2r2,-1,-p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r1,0,-k4+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_29,
            idx3r1,1,k1+k2+p1+ZERO,iv3r1L1,3,iv3r1C3,
            idx3r2,-1,-k4-p1+ZERO,iv3r2L1,-3,iv3r2C3,
            idx3r3,0,-k1-k2+k4+ZERO,iv3r3L0,1,iv3r3C1)*
        vertex(iv4, V_2,
            idx4r1,0,-k3+ZERO,iv4r1L0,1,iv4r1C1,
            idx4r2,0,-k5+ZERO,iv4r2L0,1,iv4r2C1,
            idx4r3,0,k1+k2-k4+ZERO,iv4r3L0,1,iv4r3C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv2r2C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv3r1C3) *
        proplorentz(1,k1+k2+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv3r1L1)*
        propcolor(3,iv3r2C3,iv2r3C3) *
        proplorentz(1,k4+p1+ZERO,mdlMT,mdlWT,0,iv3r2L1,iv2r3L1)*
        propcolor(1,iv3r3C1,iv4r3C1) *
        proplorentz(0,k1+k2-k4+ZERO,mdlMH,mdlWH,0,iv3r3L0,iv4r3L0)
;
*--#] diagram42:

*--#[ diagram43:
Id diag43 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv3r1L0,k3,mdlMH) *
        outcolor(1, iv3r1C1) *
        out(k4) *
        outlorentz(0,iv2r1L0,k4,mdlMH) *
        outcolor(2, iv2r1C1) *
        out(k5) *
        outlorentz(0,iv4r1L0,k5,mdlMH) *
        outcolor(3, iv4r1C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r3,1,-k1-k2-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r2,1,-p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r3,-1,k4+p1+ZERO,iv2r3L1,-3,iv2r3C3,
            idx2r1,0,-k4+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_29,
            idx3r3,1,-k1-k2+k3-p1+ZERO,iv3r3L1,3,iv3r3C3,
            idx3r2,-1,k1+k2+p1+ZERO,iv3r2L1,-3,iv3r2C3,
            idx3r1,0,-k3+ZERO,iv3r1L0,1,iv3r1C1)*
        vertex(iv4, V_29,
            idx4r2,1,-k4-p1+ZERO,iv4r2L1,3,iv4r2C3,
            idx4r3,-1,k1+k2-k3+p1+ZERO,iv4r3L1,-3,iv4r3C3,
            idx4r1,0,-k5+ZERO,iv4r1L0,1,iv4r1C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv2r2C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv2r2L1)*
        propcolor(3,iv3r2C3,iv1r3C3) *
        proplorentz(1,-k1-k2-p1+ZERO,mdlMT,mdlWT,0,iv3r2L1,iv1r3L1)*
        propcolor(3,iv2r3C3,iv4r2C3) *
        proplorentz(1,-k4-p1+ZERO,mdlMT,mdlWT,0,iv2r3L1,iv4r2L1)*
        propcolor(3,iv4r3C3,iv3r3C3) *
        proplorentz(1,-k1-k2+k3-p1+ZERO,mdlMT,mdlWT,0,iv4r3L1,iv3r3L1)
;
*--#] diagram43:

*--#[ diagram44:
Id diag44 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv3r1L0,k3,mdlMH) *
        outcolor(1, iv3r1C1) *
        out(k4) *
        outlorentz(0,iv2r1L0,k4,mdlMH) *
        outcolor(2, iv2r1C1) *
        out(k5) *
        outlorentz(0,iv4r1L0,k5,mdlMH) *
        outcolor(3, iv4r1C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1-k2-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r3,1,k4+p1+ZERO,iv2r3L1,3,iv2r3C3,
            idx2r2,-1,-p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r1,0,-k4+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_29,
            idx3r2,1,k1+k2+p1+ZERO,iv3r2L1,3,iv3r2C3,
            idx3r3,-1,-k1-k2+k3-p1+ZERO,iv3r3L1,-3,iv3r3C3,
            idx3r1,0,-k3+ZERO,iv3r1L0,1,iv3r1C1)*
        vertex(iv4, V_29,
            idx4r3,1,k1+k2-k3+p1+ZERO,iv4r3L1,3,iv4r3C3,
            idx4r2,-1,-k4-p1+ZERO,iv4r2L1,-3,iv4r2C3,
            idx4r1,0,-k5+ZERO,iv4r1L0,1,iv4r1C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv2r2C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv3r2C3) *
        proplorentz(1,k1+k2+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv3r2L1)*
        propcolor(3,iv4r2C3,iv2r3C3) *
        proplorentz(1,k4+p1+ZERO,mdlMT,mdlWT,0,iv4r2L1,iv2r3L1)*
        propcolor(3,iv3r3C3,iv4r3C3) *
        proplorentz(1,k1+k2-k3+p1+ZERO,mdlMT,mdlWT,0,iv3r3L1,iv4r3L1)
;
*--#] diagram44:

*--#[ diagram45:
Id diag45 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv4r1L0,k3,mdlMH) *
        outcolor(1, iv4r1C1) *
        out(k4) *
        outlorentz(0,iv2r1L0,k4,mdlMH) *
        outcolor(2, iv2r1C1) *
        out(k5) *
        outlorentz(0,iv3r1L0,k5,mdlMH) *
        outcolor(3, iv3r1C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r3,1,-k1-k2-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r2,1,-p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r3,-1,k4+p1+ZERO,iv2r3L1,-3,iv2r3C3,
            idx2r1,0,-k4+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_29,
            idx3r3,1,-k3-k4-p1+ZERO,iv3r3L1,3,iv3r3C3,
            idx3r2,-1,k1+k2+p1+ZERO,iv3r2L1,-3,iv3r2C3,
            idx3r1,0,-k5+ZERO,iv3r1L0,1,iv3r1C1)*
        vertex(iv4, V_29,
            idx4r2,1,-k4-p1+ZERO,iv4r2L1,3,iv4r2C3,
            idx4r3,-1,k3+k4+p1+ZERO,iv4r3L1,-3,iv4r3C3,
            idx4r1,0,-k3+ZERO,iv4r1L0,1,iv4r1C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv2r2C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv2r2L1)*
        propcolor(3,iv3r2C3,iv1r3C3) *
        proplorentz(1,-k1-k2-p1+ZERO,mdlMT,mdlWT,0,iv3r2L1,iv1r3L1)*
        propcolor(3,iv2r3C3,iv4r2C3) *
        proplorentz(1,-k4-p1+ZERO,mdlMT,mdlWT,0,iv2r3L1,iv4r2L1)*
        propcolor(3,iv4r3C3,iv3r3C3) *
        proplorentz(1,-k3-k4-p1+ZERO,mdlMT,mdlWT,0,iv4r3L1,iv3r3L1)
;
*--#] diagram45:

*--#[ diagram46:
Id diag46 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv4r1L0,k3,mdlMH) *
        outcolor(1, iv4r1C1) *
        out(k4) *
        outlorentz(0,iv2r1L0,k4,mdlMH) *
        outcolor(2, iv2r1C1) *
        out(k5) *
        outlorentz(0,iv3r1L0,k5,mdlMH) *
        outcolor(3, iv3r1C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1-k2-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r3,1,k4+p1+ZERO,iv2r3L1,3,iv2r3C3,
            idx2r2,-1,-p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r1,0,-k4+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_29,
            idx3r2,1,k1+k2+p1+ZERO,iv3r2L1,3,iv3r2C3,
            idx3r3,-1,-k3-k4-p1+ZERO,iv3r3L1,-3,iv3r3C3,
            idx3r1,0,-k5+ZERO,iv3r1L0,1,iv3r1C1)*
        vertex(iv4, V_29,
            idx4r3,1,k3+k4+p1+ZERO,iv4r3L1,3,iv4r3C3,
            idx4r2,-1,-k4-p1+ZERO,iv4r2L1,-3,iv4r2C3,
            idx4r1,0,-k3+ZERO,iv4r1L0,1,iv4r1C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv2r2C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv3r2C3) *
        proplorentz(1,k1+k2+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv3r2L1)*
        propcolor(3,iv4r2C3,iv2r3C3) *
        proplorentz(1,k4+p1+ZERO,mdlMT,mdlWT,0,iv4r2L1,iv2r3L1)*
        propcolor(3,iv3r3C3,iv4r3C3) *
        proplorentz(1,k3+k4+p1+ZERO,mdlMT,mdlWT,0,iv3r3L1,iv4r3L1)
;
*--#] diagram46:

*--#[ diagram47:
Id diag47 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv4r1L0,k3,mdlMH) *
        outcolor(1, iv4r1C1) *
        out(k4) *
        outlorentz(0,iv4r2L0,k4,mdlMH) *
        outcolor(2, iv4r2C1) *
        out(k5) *
        outlorentz(0,iv2r1L0,k5,mdlMH) *
        outcolor(3, iv2r1C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r3,1,-k1-k2-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r2,1,-p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r3,-1,k1+k2-k3-k4+p1+ZERO,iv2r3L1,-3,iv2r3C3,
            idx2r1,0,-k5+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_29,
            idx3r2,1,-k1-k2+k3+k4-p1+ZERO,iv3r2L1,3,iv3r2C3,
            idx3r1,-1,k1+k2+p1+ZERO,iv3r1L1,-3,iv3r1C3,
            idx3r3,0,-k3-k4+ZERO,iv3r3L0,1,iv3r3C1)*
        vertex(iv4, V_2,
            idx4r1,0,-k3+ZERO,iv4r1L0,1,iv4r1C1,
            idx4r2,0,-k4+ZERO,iv4r2L0,1,iv4r2C1,
            idx4r3,0,k3+k4+ZERO,iv4r3L0,1,iv4r3C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv2r2C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv2r2L1)*
        propcolor(3,iv3r1C3,iv1r3C3) *
        proplorentz(1,-k1-k2-p1+ZERO,mdlMT,mdlWT,0,iv3r1L1,iv1r3L1)*
        propcolor(3,iv2r3C3,iv3r2C3) *
        proplorentz(1,-k1-k2+k3+k4-p1+ZERO,mdlMT,mdlWT,0,iv2r3L1,iv3r2L1)*
        propcolor(1,iv3r3C1,iv4r3C1) *
        proplorentz(0,k3+k4+ZERO,mdlMH,mdlWH,0,iv3r3L0,iv4r3L0)
;
*--#] diagram47:

*--#[ diagram48:
Id diag48 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv4r1L0,k3,mdlMH) *
        outcolor(1, iv4r1C1) *
        out(k4) *
        outlorentz(0,iv4r2L0,k4,mdlMH) *
        outcolor(2, iv4r2C1) *
        out(k5) *
        outlorentz(0,iv2r1L0,k5,mdlMH) *
        outcolor(3, iv2r1C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1-k2-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r3,1,k1+k2-k3-k4+p1+ZERO,iv2r3L1,3,iv2r3C3,
            idx2r2,-1,-p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r1,0,-k5+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_29,
            idx3r1,1,k1+k2+p1+ZERO,iv3r1L1,3,iv3r1C3,
            idx3r2,-1,-k1-k2+k3+k4-p1+ZERO,iv3r2L1,-3,iv3r2C3,
            idx3r3,0,-k3-k4+ZERO,iv3r3L0,1,iv3r3C1)*
        vertex(iv4, V_2,
            idx4r1,0,-k3+ZERO,iv4r1L0,1,iv4r1C1,
            idx4r2,0,-k4+ZERO,iv4r2L0,1,iv4r2C1,
            idx4r3,0,k3+k4+ZERO,iv4r3L0,1,iv4r3C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv2r2C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv3r1C3) *
        proplorentz(1,k1+k2+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv3r1L1)*
        propcolor(3,iv3r2C3,iv2r3C3) *
        proplorentz(1,k1+k2-k3-k4+p1+ZERO,mdlMT,mdlWT,0,iv3r2L1,iv2r3L1)*
        propcolor(1,iv3r3C1,iv4r3C1) *
        proplorentz(0,k3+k4+ZERO,mdlMH,mdlWH,0,iv3r3L0,iv4r3L0)
;
*--#] diagram48:

*--#[ diagram49:
Id diag49 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv3r1L0,k3,mdlMH) *
        outcolor(1, iv3r1C1) *
        out(k4) *
        outlorentz(0,iv4r1L0,k4,mdlMH) *
        outcolor(2, iv4r1C1) *
        out(k5) *
        outlorentz(0,iv2r1L0,k5,mdlMH) *
        outcolor(3, iv2r1C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r3,1,-k1-k2-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r2,1,-p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r3,-1,k1+k2-k3-k4+p1+ZERO,iv2r3L1,-3,iv2r3C3,
            idx2r1,0,-k5+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_29,
            idx3r3,1,-k1-k2+k3-p1+ZERO,iv3r3L1,3,iv3r3C3,
            idx3r2,-1,k1+k2+p1+ZERO,iv3r2L1,-3,iv3r2C3,
            idx3r1,0,-k3+ZERO,iv3r1L0,1,iv3r1C1)*
        vertex(iv4, V_29,
            idx4r2,1,-k1-k2+k3+k4-p1+ZERO,iv4r2L1,3,iv4r2C3,
            idx4r3,-1,k1+k2-k3+p1+ZERO,iv4r3L1,-3,iv4r3C3,
            idx4r1,0,-k4+ZERO,iv4r1L0,1,iv4r1C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv2r2C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv2r2L1)*
        propcolor(3,iv3r2C3,iv1r3C3) *
        proplorentz(1,-k1-k2-p1+ZERO,mdlMT,mdlWT,0,iv3r2L1,iv1r3L1)*
        propcolor(3,iv2r3C3,iv4r2C3) *
        proplorentz(1,-k1-k2+k3+k4-p1+ZERO,mdlMT,mdlWT,0,iv2r3L1,iv4r2L1)*
        propcolor(3,iv4r3C3,iv3r3C3) *
        proplorentz(1,-k1-k2+k3-p1+ZERO,mdlMT,mdlWT,0,iv4r3L1,iv3r3L1)
;
*--#] diagram49:

*--#[ diagram50:
Id diag50 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv3r1L0,k3,mdlMH) *
        outcolor(1, iv3r1C1) *
        out(k4) *
        outlorentz(0,iv4r1L0,k4,mdlMH) *
        outcolor(2, iv4r1C1) *
        out(k5) *
        outlorentz(0,iv2r1L0,k5,mdlMH) *
        outcolor(3, iv2r1C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1-k2-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r3,1,k1+k2-k3-k4+p1+ZERO,iv2r3L1,3,iv2r3C3,
            idx2r2,-1,-p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r1,0,-k5+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_29,
            idx3r2,1,k1+k2+p1+ZERO,iv3r2L1,3,iv3r2C3,
            idx3r3,-1,-k1-k2+k3-p1+ZERO,iv3r3L1,-3,iv3r3C3,
            idx3r1,0,-k3+ZERO,iv3r1L0,1,iv3r1C1)*
        vertex(iv4, V_29,
            idx4r3,1,k1+k2-k3+p1+ZERO,iv4r3L1,3,iv4r3C3,
            idx4r2,-1,-k1-k2+k3+k4-p1+ZERO,iv4r2L1,-3,iv4r2C3,
            idx4r1,0,-k4+ZERO,iv4r1L0,1,iv4r1C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv2r2C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv3r2C3) *
        proplorentz(1,k1+k2+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv3r2L1)*
        propcolor(3,iv4r2C3,iv2r3C3) *
        proplorentz(1,k1+k2-k3-k4+p1+ZERO,mdlMT,mdlWT,0,iv4r2L1,iv2r3L1)*
        propcolor(3,iv3r3C3,iv4r3C3) *
        proplorentz(1,k1+k2-k3+p1+ZERO,mdlMT,mdlWT,0,iv3r3L1,iv4r3L1)
;
*--#] diagram50:

*--#[ diagram51:
Id diag51 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv4r1L0,k3,mdlMH) *
        outcolor(1, iv4r1C1) *
        out(k4) *
        outlorentz(0,iv3r1L0,k4,mdlMH) *
        outcolor(2, iv3r1C1) *
        out(k5) *
        outlorentz(0,iv2r1L0,k5,mdlMH) *
        outcolor(3, iv2r1C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r3,1,-k1-k2-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r2,1,-p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r3,-1,k1+k2-k3-k4+p1+ZERO,iv2r3L1,-3,iv2r3C3,
            idx2r1,0,-k5+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_29,
            idx3r3,1,-k1-k2+k4-p1+ZERO,iv3r3L1,3,iv3r3C3,
            idx3r2,-1,k1+k2+p1+ZERO,iv3r2L1,-3,iv3r2C3,
            idx3r1,0,-k4+ZERO,iv3r1L0,1,iv3r1C1)*
        vertex(iv4, V_29,
            idx4r2,1,-k1-k2+k3+k4-p1+ZERO,iv4r2L1,3,iv4r2C3,
            idx4r3,-1,k1+k2-k4+p1+ZERO,iv4r3L1,-3,iv4r3C3,
            idx4r1,0,-k3+ZERO,iv4r1L0,1,iv4r1C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv2r2C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv2r2L1)*
        propcolor(3,iv3r2C3,iv1r3C3) *
        proplorentz(1,-k1-k2-p1+ZERO,mdlMT,mdlWT,0,iv3r2L1,iv1r3L1)*
        propcolor(3,iv2r3C3,iv4r2C3) *
        proplorentz(1,-k1-k2+k3+k4-p1+ZERO,mdlMT,mdlWT,0,iv2r3L1,iv4r2L1)*
        propcolor(3,iv4r3C3,iv3r3C3) *
        proplorentz(1,-k1-k2+k4-p1+ZERO,mdlMT,mdlWT,0,iv4r3L1,iv3r3L1)
;
*--#] diagram51:

*--#[ diagram52:
Id diag52 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv4r1L0,k3,mdlMH) *
        outcolor(1, iv4r1C1) *
        out(k4) *
        outlorentz(0,iv3r1L0,k4,mdlMH) *
        outcolor(2, iv3r1C1) *
        out(k5) *
        outlorentz(0,iv2r1L0,k5,mdlMH) *
        outcolor(3, iv2r1C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1-k2-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r3,1,k1+k2-k3-k4+p1+ZERO,iv2r3L1,3,iv2r3C3,
            idx2r2,-1,-p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r1,0,-k5+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_29,
            idx3r2,1,k1+k2+p1+ZERO,iv3r2L1,3,iv3r2C3,
            idx3r3,-1,-k1-k2+k4-p1+ZERO,iv3r3L1,-3,iv3r3C3,
            idx3r1,0,-k4+ZERO,iv3r1L0,1,iv3r1C1)*
        vertex(iv4, V_29,
            idx4r3,1,k1+k2-k4+p1+ZERO,iv4r3L1,3,iv4r3C3,
            idx4r2,-1,-k1-k2+k3+k4-p1+ZERO,iv4r2L1,-3,iv4r2C3,
            idx4r1,0,-k3+ZERO,iv4r1L0,1,iv4r1C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv2r2C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv3r2C3) *
        proplorentz(1,k1+k2+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv3r2L1)*
        propcolor(3,iv4r2C3,iv2r3C3) *
        proplorentz(1,k1+k2-k3-k4+p1+ZERO,mdlMT,mdlWT,0,iv4r2L1,iv2r3L1)*
        propcolor(3,iv3r3C3,iv4r3C3) *
        proplorentz(1,k1+k2-k4+p1+ZERO,mdlMT,mdlWT,0,iv3r3L1,iv4r3L1)
;
*--#] diagram52:

*--#[ diagram53:
Id diag53 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv3r1L0,k3,mdlMH) *
        outcolor(1, iv3r1C1) *
        out(k4) *
        outlorentz(0,iv4r1L0,k4,mdlMH) *
        outcolor(2, iv4r1C1) *
        out(k5) *
        outlorentz(0,iv4r2L0,k5,mdlMH) *
        outcolor(3, iv4r2C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r3,1,-k1-k2-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r1,1,-p1+ZERO,iv2r1L1,3,iv2r1C3,
            idx2r2,-1,k1+k2-k3+p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r3,0,-k1-k2+k3+ZERO,iv2r3L0,1,iv2r3C1)*
        vertex(iv3, V_29,
            idx3r3,1,-k1-k2+k3-p1+ZERO,iv3r3L1,3,iv3r3C3,
            idx3r2,-1,k1+k2+p1+ZERO,iv3r2L1,-3,iv3r2C3,
            idx3r1,0,-k3+ZERO,iv3r1L0,1,iv3r1C1)*
        vertex(iv4, V_2,
            idx4r1,0,-k4+ZERO,iv4r1L0,1,iv4r1C1,
            idx4r2,0,-k5+ZERO,iv4r2L0,1,iv4r2C1,
            idx4r3,0,k1+k2-k3+ZERO,iv4r3L0,1,iv4r3C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv2r1C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv2r1L1)*
        propcolor(3,iv3r2C3,iv1r3C3) *
        proplorentz(1,-k1-k2-p1+ZERO,mdlMT,mdlWT,0,iv3r2L1,iv1r3L1)*
        propcolor(3,iv2r2C3,iv3r3C3) *
        proplorentz(1,-k1-k2+k3-p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv3r3L1)*
        propcolor(1,iv2r3C1,iv4r3C1) *
        proplorentz(0,k1+k2-k3+ZERO,mdlMH,mdlWH,0,iv2r3L0,iv4r3L0)
;
*--#] diagram53:

*--#[ diagram54:
Id diag54 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv3r1L0,k3,mdlMH) *
        outcolor(1, iv3r1C1) *
        out(k4) *
        outlorentz(0,iv4r1L0,k4,mdlMH) *
        outcolor(2, iv4r1C1) *
        out(k5) *
        outlorentz(0,iv4r2L0,k5,mdlMH) *
        outcolor(3, iv4r2C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1-k2-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r2,1,k1+k2-k3+p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r1,-1,-p1+ZERO,iv2r1L1,-3,iv2r1C3,
            idx2r3,0,-k1-k2+k3+ZERO,iv2r3L0,1,iv2r3C1)*
        vertex(iv3, V_29,
            idx3r2,1,k1+k2+p1+ZERO,iv3r2L1,3,iv3r2C3,
            idx3r3,-1,-k1-k2+k3-p1+ZERO,iv3r3L1,-3,iv3r3C3,
            idx3r1,0,-k3+ZERO,iv3r1L0,1,iv3r1C1)*
        vertex(iv4, V_2,
            idx4r1,0,-k4+ZERO,iv4r1L0,1,iv4r1C1,
            idx4r2,0,-k5+ZERO,iv4r2L0,1,iv4r2C1,
            idx4r3,0,k1+k2-k3+ZERO,iv4r3L0,1,iv4r3C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv2r1C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv2r1L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv3r2C3) *
        proplorentz(1,k1+k2+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv3r2L1)*
        propcolor(3,iv3r3C3,iv2r2C3) *
        proplorentz(1,k1+k2-k3+p1+ZERO,mdlMT,mdlWT,0,iv3r3L1,iv2r2L1)*
        propcolor(1,iv2r3C1,iv4r3C1) *
        proplorentz(0,k1+k2-k3+ZERO,mdlMH,mdlWH,0,iv2r3L0,iv4r3L0)
;
*--#] diagram54:

*--#[ diagram55:
Id diag55 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv4r1L0,k3,mdlMH) *
        outcolor(1, iv4r1C1) *
        out(k4) *
        outlorentz(0,iv3r1L0,k4,mdlMH) *
        outcolor(2, iv3r1C1) *
        out(k5) *
        outlorentz(0,iv4r2L0,k5,mdlMH) *
        outcolor(3, iv4r2C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r3,1,-k1-k2-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r1,1,-p1+ZERO,iv2r1L1,3,iv2r1C3,
            idx2r2,-1,k1+k2-k4+p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r3,0,-k1-k2+k4+ZERO,iv2r3L0,1,iv2r3C1)*
        vertex(iv3, V_29,
            idx3r3,1,-k1-k2+k4-p1+ZERO,iv3r3L1,3,iv3r3C3,
            idx3r2,-1,k1+k2+p1+ZERO,iv3r2L1,-3,iv3r2C3,
            idx3r1,0,-k4+ZERO,iv3r1L0,1,iv3r1C1)*
        vertex(iv4, V_2,
            idx4r1,0,-k3+ZERO,iv4r1L0,1,iv4r1C1,
            idx4r2,0,-k5+ZERO,iv4r2L0,1,iv4r2C1,
            idx4r3,0,k1+k2-k4+ZERO,iv4r3L0,1,iv4r3C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv2r1C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv2r1L1)*
        propcolor(3,iv3r2C3,iv1r3C3) *
        proplorentz(1,-k1-k2-p1+ZERO,mdlMT,mdlWT,0,iv3r2L1,iv1r3L1)*
        propcolor(3,iv2r2C3,iv3r3C3) *
        proplorentz(1,-k1-k2+k4-p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv3r3L1)*
        propcolor(1,iv2r3C1,iv4r3C1) *
        proplorentz(0,k1+k2-k4+ZERO,mdlMH,mdlWH,0,iv2r3L0,iv4r3L0)
;
*--#] diagram55:

*--#[ diagram56:
Id diag56 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv4r1L0,k3,mdlMH) *
        outcolor(1, iv4r1C1) *
        out(k4) *
        outlorentz(0,iv3r1L0,k4,mdlMH) *
        outcolor(2, iv3r1C1) *
        out(k5) *
        outlorentz(0,iv4r2L0,k5,mdlMH) *
        outcolor(3, iv4r2C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1-k2-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r2,1,k1+k2-k4+p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r1,-1,-p1+ZERO,iv2r1L1,-3,iv2r1C3,
            idx2r3,0,-k1-k2+k4+ZERO,iv2r3L0,1,iv2r3C1)*
        vertex(iv3, V_29,
            idx3r2,1,k1+k2+p1+ZERO,iv3r2L1,3,iv3r2C3,
            idx3r3,-1,-k1-k2+k4-p1+ZERO,iv3r3L1,-3,iv3r3C3,
            idx3r1,0,-k4+ZERO,iv3r1L0,1,iv3r1C1)*
        vertex(iv4, V_2,
            idx4r1,0,-k3+ZERO,iv4r1L0,1,iv4r1C1,
            idx4r2,0,-k5+ZERO,iv4r2L0,1,iv4r2C1,
            idx4r3,0,k1+k2-k4+ZERO,iv4r3L0,1,iv4r3C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv2r1C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv2r1L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv3r2C3) *
        proplorentz(1,k1+k2+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv3r2L1)*
        propcolor(3,iv3r3C3,iv2r2C3) *
        proplorentz(1,k1+k2-k4+p1+ZERO,mdlMT,mdlWT,0,iv3r3L1,iv2r2L1)*
        propcolor(1,iv2r3C1,iv4r3C1) *
        proplorentz(0,k1+k2-k4+ZERO,mdlMH,mdlWH,0,iv2r3L0,iv4r3L0)
;
*--#] diagram56:

*--#[ diagram57:
Id diag57 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv4r1L0,k3,mdlMH) *
        outcolor(1, iv4r1C1) *
        out(k4) *
        outlorentz(0,iv4r2L0,k4,mdlMH) *
        outcolor(2, iv4r2C1) *
        out(k5) *
        outlorentz(0,iv3r1L0,k5,mdlMH) *
        outcolor(3, iv3r1C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r3,1,-k1-k2-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r1,1,-p1+ZERO,iv2r1L1,3,iv2r1C3,
            idx2r2,-1,k3+k4+p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r3,0,-k3-k4+ZERO,iv2r3L0,1,iv2r3C1)*
        vertex(iv3, V_29,
            idx3r3,1,-k3-k4-p1+ZERO,iv3r3L1,3,iv3r3C3,
            idx3r2,-1,k1+k2+p1+ZERO,iv3r2L1,-3,iv3r2C3,
            idx3r1,0,-k5+ZERO,iv3r1L0,1,iv3r1C1)*
        vertex(iv4, V_2,
            idx4r1,0,-k3+ZERO,iv4r1L0,1,iv4r1C1,
            idx4r2,0,-k4+ZERO,iv4r2L0,1,iv4r2C1,
            idx4r3,0,k3+k4+ZERO,iv4r3L0,1,iv4r3C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv2r1C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv2r1L1)*
        propcolor(3,iv3r2C3,iv1r3C3) *
        proplorentz(1,-k1-k2-p1+ZERO,mdlMT,mdlWT,0,iv3r2L1,iv1r3L1)*
        propcolor(3,iv2r2C3,iv3r3C3) *
        proplorentz(1,-k3-k4-p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv3r3L1)*
        propcolor(1,iv2r3C1,iv4r3C1) *
        proplorentz(0,k3+k4+ZERO,mdlMH,mdlWH,0,iv2r3L0,iv4r3L0)
;
*--#] diagram57:

*--#[ diagram58:
Id diag58 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv1r1L2,k2,0) *
        inpcolor(2, iv1r1C8) *
        out(k3) *
        outlorentz(0,iv4r1L0,k3,mdlMH) *
        outcolor(1, iv4r1C1) *
        out(k4) *
        outlorentz(0,iv4r2L0,k4,mdlMH) *
        outcolor(2, iv4r2C1) *
        out(k5) *
        outlorentz(0,iv3r1L0,k5,mdlMH) *
        outcolor(3, iv3r1C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_58,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1-k2-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,2,k2+ZERO,iv1r1L2,8,iv1r1C8)*
        vertex(iv2, V_29,
            idx2r2,1,k3+k4+p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r1,-1,-p1+ZERO,iv2r1L1,-3,iv2r1C3,
            idx2r3,0,-k3-k4+ZERO,iv2r3L0,1,iv2r3C1)*
        vertex(iv3, V_29,
            idx3r2,1,k1+k2+p1+ZERO,iv3r2L1,3,iv3r2C3,
            idx3r3,-1,-k3-k4-p1+ZERO,iv3r3L1,-3,iv3r3C3,
            idx3r1,0,-k5+ZERO,iv3r1L0,1,iv3r1C1)*
        vertex(iv4, V_2,
            idx4r1,0,-k3+ZERO,iv4r1L0,1,iv4r1C1,
            idx4r2,0,-k4+ZERO,iv4r2L0,1,iv4r2C1,
            idx4r3,0,k3+k4+ZERO,iv4r3L0,1,iv4r3C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv2r1C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv2r1L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv3r2C3) *
        proplorentz(1,k1+k2+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv3r2L1)*
        propcolor(3,iv3r3C3,iv2r2C3) *
        proplorentz(1,k3+k4+p1+ZERO,mdlMT,mdlWT,0,iv3r3L1,iv2r2L1)*
        propcolor(1,iv2r3C1,iv4r3C1) *
        proplorentz(0,k3+k4+ZERO,mdlMH,mdlWH,0,iv2r3L0,iv4r3L0)
;
*--#] diagram58:

*--#[ diagram59:
Id diag59 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv3r1L2,k2,0) *
        inpcolor(2, iv3r1C8) *
        out(k3) *
        outlorentz(0,iv1r1L0,k3,mdlMH) *
        outcolor(1, iv1r1C1) *
        out(k4) *
        outlorentz(0,iv2r1L0,k4,mdlMH) *
        outcolor(2, iv2r1C1) *
        out(k5) *
        outlorentz(0,iv4r1L0,k5,mdlMH) *
        outcolor(3, iv4r1C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_29,
            idx1r3,1,-k1+k3-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,0,-k3+ZERO,iv1r1L0,1,iv1r1C1)*
        vertex(iv2, V_29,
            idx2r2,1,-p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r3,-1,k4+p1+ZERO,iv2r3L1,-3,iv2r3C3,
            idx2r1,0,-k4+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_58,
            idx3r3,1,-k1-k2+k3-p1+ZERO,iv3r3L1,3,iv3r3C3,
            idx3r2,-1,k1-k3+p1+ZERO,iv3r2L1,-3,iv3r2C3,
            idx3r1,2,k2+ZERO,iv3r1L2,8,iv3r1C8)*
        vertex(iv4, V_29,
            idx4r2,1,-k4-p1+ZERO,iv4r2L1,3,iv4r2C3,
            idx4r3,-1,k1+k2-k3+p1+ZERO,iv4r3L1,-3,iv4r3C3,
            idx4r1,0,-k5+ZERO,iv4r1L0,1,iv4r1C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv2r2C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv2r2L1)*
        propcolor(3,iv3r2C3,iv1r3C3) *
        proplorentz(1,-k1+k3-p1+ZERO,mdlMT,mdlWT,0,iv3r2L1,iv1r3L1)*
        propcolor(3,iv2r3C3,iv4r2C3) *
        proplorentz(1,-k4-p1+ZERO,mdlMT,mdlWT,0,iv2r3L1,iv4r2L1)*
        propcolor(3,iv4r3C3,iv3r3C3) *
        proplorentz(1,-k1-k2+k3-p1+ZERO,mdlMT,mdlWT,0,iv4r3L1,iv3r3L1)
;
*--#] diagram59:

*--#[ diagram60:
Id diag60 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv3r1L2,k2,0) *
        inpcolor(2, iv3r1C8) *
        out(k3) *
        outlorentz(0,iv1r1L0,k3,mdlMH) *
        outcolor(1, iv1r1C1) *
        out(k4) *
        outlorentz(0,iv2r1L0,k4,mdlMH) *
        outcolor(2, iv2r1C1) *
        out(k5) *
        outlorentz(0,iv4r1L0,k5,mdlMH) *
        outcolor(3, iv4r1C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_29,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1+k3-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,0,-k3+ZERO,iv1r1L0,1,iv1r1C1)*
        vertex(iv2, V_29,
            idx2r3,1,k4+p1+ZERO,iv2r3L1,3,iv2r3C3,
            idx2r2,-1,-p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r1,0,-k4+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_58,
            idx3r2,1,k1-k3+p1+ZERO,iv3r2L1,3,iv3r2C3,
            idx3r3,-1,-k1-k2+k3-p1+ZERO,iv3r3L1,-3,iv3r3C3,
            idx3r1,2,k2+ZERO,iv3r1L2,8,iv3r1C8)*
        vertex(iv4, V_29,
            idx4r3,1,k1+k2-k3+p1+ZERO,iv4r3L1,3,iv4r3C3,
            idx4r2,-1,-k4-p1+ZERO,iv4r2L1,-3,iv4r2C3,
            idx4r1,0,-k5+ZERO,iv4r1L0,1,iv4r1C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv2r2C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv3r2C3) *
        proplorentz(1,k1-k3+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv3r2L1)*
        propcolor(3,iv4r2C3,iv2r3C3) *
        proplorentz(1,k4+p1+ZERO,mdlMT,mdlWT,0,iv4r2L1,iv2r3L1)*
        propcolor(3,iv3r3C3,iv4r3C3) *
        proplorentz(1,k1+k2-k3+p1+ZERO,mdlMT,mdlWT,0,iv3r3L1,iv4r3L1)
;
*--#] diagram60:

*--#[ diagram61:
Id diag61 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv4r1L2,k2,0) *
        inpcolor(2, iv4r1C8) *
        out(k3) *
        outlorentz(0,iv1r1L0,k3,mdlMH) *
        outcolor(1, iv1r1C1) *
        out(k4) *
        outlorentz(0,iv2r1L0,k4,mdlMH) *
        outcolor(2, iv2r1C1) *
        out(k5) *
        outlorentz(0,iv3r1L0,k5,mdlMH) *
        outcolor(3, iv3r1C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_29,
            idx1r3,1,-k1+k3-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,0,-k3+ZERO,iv1r1L0,1,iv1r1C1)*
        vertex(iv2, V_29,
            idx2r2,1,-p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r3,-1,k4+p1+ZERO,iv2r3L1,-3,iv2r3C3,
            idx2r1,0,-k4+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_29,
            idx3r3,1,k2-k4-p1+ZERO,iv3r3L1,3,iv3r3C3,
            idx3r2,-1,k1-k3+p1+ZERO,iv3r2L1,-3,iv3r2C3,
            idx3r1,0,-k5+ZERO,iv3r1L0,1,iv3r1C1)*
        vertex(iv4, V_58,
            idx4r2,1,-k4-p1+ZERO,iv4r2L1,3,iv4r2C3,
            idx4r3,-1,-k2+k4+p1+ZERO,iv4r3L1,-3,iv4r3C3,
            idx4r1,2,k2+ZERO,iv4r1L2,8,iv4r1C8)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv2r2C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv2r2L1)*
        propcolor(3,iv3r2C3,iv1r3C3) *
        proplorentz(1,-k1+k3-p1+ZERO,mdlMT,mdlWT,0,iv3r2L1,iv1r3L1)*
        propcolor(3,iv2r3C3,iv4r2C3) *
        proplorentz(1,-k4-p1+ZERO,mdlMT,mdlWT,0,iv2r3L1,iv4r2L1)*
        propcolor(3,iv4r3C3,iv3r3C3) *
        proplorentz(1,k2-k4-p1+ZERO,mdlMT,mdlWT,0,iv4r3L1,iv3r3L1)
;
*--#] diagram61:

*--#[ diagram62:
Id diag62 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv4r1L2,k2,0) *
        inpcolor(2, iv4r1C8) *
        out(k3) *
        outlorentz(0,iv1r1L0,k3,mdlMH) *
        outcolor(1, iv1r1C1) *
        out(k4) *
        outlorentz(0,iv2r1L0,k4,mdlMH) *
        outcolor(2, iv2r1C1) *
        out(k5) *
        outlorentz(0,iv3r1L0,k5,mdlMH) *
        outcolor(3, iv3r1C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_29,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1+k3-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,0,-k3+ZERO,iv1r1L0,1,iv1r1C1)*
        vertex(iv2, V_29,
            idx2r3,1,k4+p1+ZERO,iv2r3L1,3,iv2r3C3,
            idx2r2,-1,-p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r1,0,-k4+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_29,
            idx3r2,1,k1-k3+p1+ZERO,iv3r2L1,3,iv3r2C3,
            idx3r3,-1,k2-k4-p1+ZERO,iv3r3L1,-3,iv3r3C3,
            idx3r1,0,-k5+ZERO,iv3r1L0,1,iv3r1C1)*
        vertex(iv4, V_58,
            idx4r3,1,-k2+k4+p1+ZERO,iv4r3L1,3,iv4r3C3,
            idx4r2,-1,-k4-p1+ZERO,iv4r2L1,-3,iv4r2C3,
            idx4r1,2,k2+ZERO,iv4r1L2,8,iv4r1C8)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv2r2C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv3r2C3) *
        proplorentz(1,k1-k3+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv3r2L1)*
        propcolor(3,iv4r2C3,iv2r3C3) *
        proplorentz(1,k4+p1+ZERO,mdlMT,mdlWT,0,iv4r2L1,iv2r3L1)*
        propcolor(3,iv3r3C3,iv4r3C3) *
        proplorentz(1,-k2+k4+p1+ZERO,mdlMT,mdlWT,0,iv3r3L1,iv4r3L1)
;
*--#] diagram62:

*--#[ diagram63:
Id diag63 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv3r1L2,k2,0) *
        inpcolor(2, iv3r1C8) *
        out(k3) *
        outlorentz(0,iv1r1L0,k3,mdlMH) *
        outcolor(1, iv1r1C1) *
        out(k4) *
        outlorentz(0,iv4r1L0,k4,mdlMH) *
        outcolor(2, iv4r1C1) *
        out(k5) *
        outlorentz(0,iv2r1L0,k5,mdlMH) *
        outcolor(3, iv2r1C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_29,
            idx1r3,1,-k1+k3-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,0,-k3+ZERO,iv1r1L0,1,iv1r1C1)*
        vertex(iv2, V_29,
            idx2r2,1,-p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r3,-1,k1+k2-k3-k4+p1+ZERO,iv2r3L1,-3,iv2r3C3,
            idx2r1,0,-k5+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_58,
            idx3r3,1,-k1-k2+k3-p1+ZERO,iv3r3L1,3,iv3r3C3,
            idx3r2,-1,k1-k3+p1+ZERO,iv3r2L1,-3,iv3r2C3,
            idx3r1,2,k2+ZERO,iv3r1L2,8,iv3r1C8)*
        vertex(iv4, V_29,
            idx4r2,1,-k1-k2+k3+k4-p1+ZERO,iv4r2L1,3,iv4r2C3,
            idx4r3,-1,k1+k2-k3+p1+ZERO,iv4r3L1,-3,iv4r3C3,
            idx4r1,0,-k4+ZERO,iv4r1L0,1,iv4r1C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv2r2C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv2r2L1)*
        propcolor(3,iv3r2C3,iv1r3C3) *
        proplorentz(1,-k1+k3-p1+ZERO,mdlMT,mdlWT,0,iv3r2L1,iv1r3L1)*
        propcolor(3,iv2r3C3,iv4r2C3) *
        proplorentz(1,-k1-k2+k3+k4-p1+ZERO,mdlMT,mdlWT,0,iv2r3L1,iv4r2L1)*
        propcolor(3,iv4r3C3,iv3r3C3) *
        proplorentz(1,-k1-k2+k3-p1+ZERO,mdlMT,mdlWT,0,iv4r3L1,iv3r3L1)
;
*--#] diagram63:

*--#[ diagram64:
Id diag64 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv3r1L2,k2,0) *
        inpcolor(2, iv3r1C8) *
        out(k3) *
        outlorentz(0,iv1r1L0,k3,mdlMH) *
        outcolor(1, iv1r1C1) *
        out(k4) *
        outlorentz(0,iv4r1L0,k4,mdlMH) *
        outcolor(2, iv4r1C1) *
        out(k5) *
        outlorentz(0,iv2r1L0,k5,mdlMH) *
        outcolor(3, iv2r1C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_29,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1+k3-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,0,-k3+ZERO,iv1r1L0,1,iv1r1C1)*
        vertex(iv2, V_29,
            idx2r3,1,k1+k2-k3-k4+p1+ZERO,iv2r3L1,3,iv2r3C3,
            idx2r2,-1,-p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r1,0,-k5+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_58,
            idx3r2,1,k1-k3+p1+ZERO,iv3r2L1,3,iv3r2C3,
            idx3r3,-1,-k1-k2+k3-p1+ZERO,iv3r3L1,-3,iv3r3C3,
            idx3r1,2,k2+ZERO,iv3r1L2,8,iv3r1C8)*
        vertex(iv4, V_29,
            idx4r3,1,k1+k2-k3+p1+ZERO,iv4r3L1,3,iv4r3C3,
            idx4r2,-1,-k1-k2+k3+k4-p1+ZERO,iv4r2L1,-3,iv4r2C3,
            idx4r1,0,-k4+ZERO,iv4r1L0,1,iv4r1C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv2r2C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv3r2C3) *
        proplorentz(1,k1-k3+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv3r2L1)*
        propcolor(3,iv4r2C3,iv2r3C3) *
        proplorentz(1,k1+k2-k3-k4+p1+ZERO,mdlMT,mdlWT,0,iv4r2L1,iv2r3L1)*
        propcolor(3,iv3r3C3,iv4r3C3) *
        proplorentz(1,k1+k2-k3+p1+ZERO,mdlMT,mdlWT,0,iv3r3L1,iv4r3L1)
;
*--#] diagram64:

*--#[ diagram65:
Id diag65 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv4r1L2,k2,0) *
        inpcolor(2, iv4r1C8) *
        out(k3) *
        outlorentz(0,iv1r1L0,k3,mdlMH) *
        outcolor(1, iv1r1C1) *
        out(k4) *
        outlorentz(0,iv3r1L0,k4,mdlMH) *
        outcolor(2, iv3r1C1) *
        out(k5) *
        outlorentz(0,iv2r1L0,k5,mdlMH) *
        outcolor(3, iv2r1C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_29,
            idx1r3,1,-k1+k3-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,0,-k3+ZERO,iv1r1L0,1,iv1r1C1)*
        vertex(iv2, V_29,
            idx2r2,1,-p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r3,-1,k1+k2-k3-k4+p1+ZERO,iv2r3L1,-3,iv2r3C3,
            idx2r1,0,-k5+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_29,
            idx3r3,1,-k1+k3+k4-p1+ZERO,iv3r3L1,3,iv3r3C3,
            idx3r2,-1,k1-k3+p1+ZERO,iv3r2L1,-3,iv3r2C3,
            idx3r1,0,-k4+ZERO,iv3r1L0,1,iv3r1C1)*
        vertex(iv4, V_58,
            idx4r2,1,-k1-k2+k3+k4-p1+ZERO,iv4r2L1,3,iv4r2C3,
            idx4r3,-1,k1-k3-k4+p1+ZERO,iv4r3L1,-3,iv4r3C3,
            idx4r1,2,k2+ZERO,iv4r1L2,8,iv4r1C8)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv2r2C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv2r2L1)*
        propcolor(3,iv3r2C3,iv1r3C3) *
        proplorentz(1,-k1+k3-p1+ZERO,mdlMT,mdlWT,0,iv3r2L1,iv1r3L1)*
        propcolor(3,iv2r3C3,iv4r2C3) *
        proplorentz(1,-k1-k2+k3+k4-p1+ZERO,mdlMT,mdlWT,0,iv2r3L1,iv4r2L1)*
        propcolor(3,iv4r3C3,iv3r3C3) *
        proplorentz(1,-k1+k3+k4-p1+ZERO,mdlMT,mdlWT,0,iv4r3L1,iv3r3L1)
;
*--#] diagram65:

*--#[ diagram66:
Id diag66 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv4r1L2,k2,0) *
        inpcolor(2, iv4r1C8) *
        out(k3) *
        outlorentz(0,iv1r1L0,k3,mdlMH) *
        outcolor(1, iv1r1C1) *
        out(k4) *
        outlorentz(0,iv3r1L0,k4,mdlMH) *
        outcolor(2, iv3r1C1) *
        out(k5) *
        outlorentz(0,iv2r1L0,k5,mdlMH) *
        outcolor(3, iv2r1C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_29,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1+k3-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,0,-k3+ZERO,iv1r1L0,1,iv1r1C1)*
        vertex(iv2, V_29,
            idx2r3,1,k1+k2-k3-k4+p1+ZERO,iv2r3L1,3,iv2r3C3,
            idx2r2,-1,-p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r1,0,-k5+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_29,
            idx3r2,1,k1-k3+p1+ZERO,iv3r2L1,3,iv3r2C3,
            idx3r3,-1,-k1+k3+k4-p1+ZERO,iv3r3L1,-3,iv3r3C3,
            idx3r1,0,-k4+ZERO,iv3r1L0,1,iv3r1C1)*
        vertex(iv4, V_58,
            idx4r3,1,k1-k3-k4+p1+ZERO,iv4r3L1,3,iv4r3C3,
            idx4r2,-1,-k1-k2+k3+k4-p1+ZERO,iv4r2L1,-3,iv4r2C3,
            idx4r1,2,k2+ZERO,iv4r1L2,8,iv4r1C8)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv2r2C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv3r2C3) *
        proplorentz(1,k1-k3+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv3r2L1)*
        propcolor(3,iv4r2C3,iv2r3C3) *
        proplorentz(1,k1+k2-k3-k4+p1+ZERO,mdlMT,mdlWT,0,iv4r2L1,iv2r3L1)*
        propcolor(3,iv3r3C3,iv4r3C3) *
        proplorentz(1,k1-k3-k4+p1+ZERO,mdlMT,mdlWT,0,iv3r3L1,iv4r3L1)
;
*--#] diagram66:

*--#[ diagram67:
Id diag67 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv3r1L2,k2,0) *
        inpcolor(2, iv3r1C8) *
        out(k3) *
        outlorentz(0,iv1r1L0,k3,mdlMH) *
        outcolor(1, iv1r1C1) *
        out(k4) *
        outlorentz(0,iv4r1L0,k4,mdlMH) *
        outcolor(2, iv4r1C1) *
        out(k5) *
        outlorentz(0,iv4r2L0,k5,mdlMH) *
        outcolor(3, iv4r2C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_29,
            idx1r3,1,-k1+k3-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,0,-k3+ZERO,iv1r1L0,1,iv1r1C1)*
        vertex(iv2, V_29,
            idx2r1,1,-p1+ZERO,iv2r1L1,3,iv2r1C3,
            idx2r2,-1,k1+k2-k3+p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r3,0,-k1-k2+k3+ZERO,iv2r3L0,1,iv2r3C1)*
        vertex(iv3, V_58,
            idx3r3,1,-k1-k2+k3-p1+ZERO,iv3r3L1,3,iv3r3C3,
            idx3r2,-1,k1-k3+p1+ZERO,iv3r2L1,-3,iv3r2C3,
            idx3r1,2,k2+ZERO,iv3r1L2,8,iv3r1C8)*
        vertex(iv4, V_2,
            idx4r1,0,-k4+ZERO,iv4r1L0,1,iv4r1C1,
            idx4r2,0,-k5+ZERO,iv4r2L0,1,iv4r2C1,
            idx4r3,0,k1+k2-k3+ZERO,iv4r3L0,1,iv4r3C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv2r1C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv2r1L1)*
        propcolor(3,iv3r2C3,iv1r3C3) *
        proplorentz(1,-k1+k3-p1+ZERO,mdlMT,mdlWT,0,iv3r2L1,iv1r3L1)*
        propcolor(3,iv2r2C3,iv3r3C3) *
        proplorentz(1,-k1-k2+k3-p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv3r3L1)*
        propcolor(1,iv2r3C1,iv4r3C1) *
        proplorentz(0,k1+k2-k3+ZERO,mdlMH,mdlWH,0,iv2r3L0,iv4r3L0)
;
*--#] diagram67:

*--#[ diagram68:
Id diag68 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv3r1L2,k2,0) *
        inpcolor(2, iv3r1C8) *
        out(k3) *
        outlorentz(0,iv1r1L0,k3,mdlMH) *
        outcolor(1, iv1r1C1) *
        out(k4) *
        outlorentz(0,iv4r1L0,k4,mdlMH) *
        outcolor(2, iv4r1C1) *
        out(k5) *
        outlorentz(0,iv4r2L0,k5,mdlMH) *
        outcolor(3, iv4r2C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_29,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1+k3-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,0,-k3+ZERO,iv1r1L0,1,iv1r1C1)*
        vertex(iv2, V_29,
            idx2r2,1,k1+k2-k3+p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r1,-1,-p1+ZERO,iv2r1L1,-3,iv2r1C3,
            idx2r3,0,-k1-k2+k3+ZERO,iv2r3L0,1,iv2r3C1)*
        vertex(iv3, V_58,
            idx3r2,1,k1-k3+p1+ZERO,iv3r2L1,3,iv3r2C3,
            idx3r3,-1,-k1-k2+k3-p1+ZERO,iv3r3L1,-3,iv3r3C3,
            idx3r1,2,k2+ZERO,iv3r1L2,8,iv3r1C8)*
        vertex(iv4, V_2,
            idx4r1,0,-k4+ZERO,iv4r1L0,1,iv4r1C1,
            idx4r2,0,-k5+ZERO,iv4r2L0,1,iv4r2C1,
            idx4r3,0,k1+k2-k3+ZERO,iv4r3L0,1,iv4r3C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv2r1C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv2r1L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv3r2C3) *
        proplorentz(1,k1-k3+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv3r2L1)*
        propcolor(3,iv3r3C3,iv2r2C3) *
        proplorentz(1,k1+k2-k3+p1+ZERO,mdlMT,mdlWT,0,iv3r3L1,iv2r2L1)*
        propcolor(1,iv2r3C1,iv4r3C1) *
        proplorentz(0,k1+k2-k3+ZERO,mdlMH,mdlWH,0,iv2r3L0,iv4r3L0)
;
*--#] diagram68:

*--#[ diagram69:
Id diag69 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv3r1L2,k2,0) *
        inpcolor(2, iv3r1C8) *
        out(k3) *
        outlorentz(0,iv4r1L0,k3,mdlMH) *
        outcolor(1, iv4r1C1) *
        out(k4) *
        outlorentz(0,iv1r1L0,k4,mdlMH) *
        outcolor(2, iv1r1C1) *
        out(k5) *
        outlorentz(0,iv2r1L0,k5,mdlMH) *
        outcolor(3, iv2r1C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_29,
            idx1r3,1,-k1+k4-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,0,-k4+ZERO,iv1r1L0,1,iv1r1C1)*
        vertex(iv2, V_29,
            idx2r2,1,-p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r3,-1,k1+k2-k3-k4+p1+ZERO,iv2r3L1,-3,iv2r3C3,
            idx2r1,0,-k5+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_58,
            idx3r3,1,-k1-k2+k4-p1+ZERO,iv3r3L1,3,iv3r3C3,
            idx3r2,-1,k1-k4+p1+ZERO,iv3r2L1,-3,iv3r2C3,
            idx3r1,2,k2+ZERO,iv3r1L2,8,iv3r1C8)*
        vertex(iv4, V_29,
            idx4r2,1,-k1-k2+k3+k4-p1+ZERO,iv4r2L1,3,iv4r2C3,
            idx4r3,-1,k1+k2-k4+p1+ZERO,iv4r3L1,-3,iv4r3C3,
            idx4r1,0,-k3+ZERO,iv4r1L0,1,iv4r1C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv2r2C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv2r2L1)*
        propcolor(3,iv3r2C3,iv1r3C3) *
        proplorentz(1,-k1+k4-p1+ZERO,mdlMT,mdlWT,0,iv3r2L1,iv1r3L1)*
        propcolor(3,iv2r3C3,iv4r2C3) *
        proplorentz(1,-k1-k2+k3+k4-p1+ZERO,mdlMT,mdlWT,0,iv2r3L1,iv4r2L1)*
        propcolor(3,iv4r3C3,iv3r3C3) *
        proplorentz(1,-k1-k2+k4-p1+ZERO,mdlMT,mdlWT,0,iv4r3L1,iv3r3L1)
;
*--#] diagram69:

*--#[ diagram70:
Id diag70 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv3r1L2,k2,0) *
        inpcolor(2, iv3r1C8) *
        out(k3) *
        outlorentz(0,iv4r1L0,k3,mdlMH) *
        outcolor(1, iv4r1C1) *
        out(k4) *
        outlorentz(0,iv1r1L0,k4,mdlMH) *
        outcolor(2, iv1r1C1) *
        out(k5) *
        outlorentz(0,iv2r1L0,k5,mdlMH) *
        outcolor(3, iv2r1C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_29,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1+k4-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,0,-k4+ZERO,iv1r1L0,1,iv1r1C1)*
        vertex(iv2, V_29,
            idx2r3,1,k1+k2-k3-k4+p1+ZERO,iv2r3L1,3,iv2r3C3,
            idx2r2,-1,-p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r1,0,-k5+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_58,
            idx3r2,1,k1-k4+p1+ZERO,iv3r2L1,3,iv3r2C3,
            idx3r3,-1,-k1-k2+k4-p1+ZERO,iv3r3L1,-3,iv3r3C3,
            idx3r1,2,k2+ZERO,iv3r1L2,8,iv3r1C8)*
        vertex(iv4, V_29,
            idx4r3,1,k1+k2-k4+p1+ZERO,iv4r3L1,3,iv4r3C3,
            idx4r2,-1,-k1-k2+k3+k4-p1+ZERO,iv4r2L1,-3,iv4r2C3,
            idx4r1,0,-k3+ZERO,iv4r1L0,1,iv4r1C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv2r2C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv3r2C3) *
        proplorentz(1,k1-k4+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv3r2L1)*
        propcolor(3,iv4r2C3,iv2r3C3) *
        proplorentz(1,k1+k2-k3-k4+p1+ZERO,mdlMT,mdlWT,0,iv4r2L1,iv2r3L1)*
        propcolor(3,iv3r3C3,iv4r3C3) *
        proplorentz(1,k1+k2-k4+p1+ZERO,mdlMT,mdlWT,0,iv3r3L1,iv4r3L1)
;
*--#] diagram70:

*--#[ diagram71:
Id diag71 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv4r1L2,k2,0) *
        inpcolor(2, iv4r1C8) *
        out(k3) *
        outlorentz(0,iv3r1L0,k3,mdlMH) *
        outcolor(1, iv3r1C1) *
        out(k4) *
        outlorentz(0,iv1r1L0,k4,mdlMH) *
        outcolor(2, iv1r1C1) *
        out(k5) *
        outlorentz(0,iv2r1L0,k5,mdlMH) *
        outcolor(3, iv2r1C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_29,
            idx1r3,1,-k1+k4-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,0,-k4+ZERO,iv1r1L0,1,iv1r1C1)*
        vertex(iv2, V_29,
            idx2r2,1,-p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r3,-1,k1+k2-k3-k4+p1+ZERO,iv2r3L1,-3,iv2r3C3,
            idx2r1,0,-k5+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_29,
            idx3r3,1,-k1+k3+k4-p1+ZERO,iv3r3L1,3,iv3r3C3,
            idx3r2,-1,k1-k4+p1+ZERO,iv3r2L1,-3,iv3r2C3,
            idx3r1,0,-k3+ZERO,iv3r1L0,1,iv3r1C1)*
        vertex(iv4, V_58,
            idx4r2,1,-k1-k2+k3+k4-p1+ZERO,iv4r2L1,3,iv4r2C3,
            idx4r3,-1,k1-k3-k4+p1+ZERO,iv4r3L1,-3,iv4r3C3,
            idx4r1,2,k2+ZERO,iv4r1L2,8,iv4r1C8)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv2r2C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv2r2L1)*
        propcolor(3,iv3r2C3,iv1r3C3) *
        proplorentz(1,-k1+k4-p1+ZERO,mdlMT,mdlWT,0,iv3r2L1,iv1r3L1)*
        propcolor(3,iv2r3C3,iv4r2C3) *
        proplorentz(1,-k1-k2+k3+k4-p1+ZERO,mdlMT,mdlWT,0,iv2r3L1,iv4r2L1)*
        propcolor(3,iv4r3C3,iv3r3C3) *
        proplorentz(1,-k1+k3+k4-p1+ZERO,mdlMT,mdlWT,0,iv4r3L1,iv3r3L1)
;
*--#] diagram71:

*--#[ diagram72:
Id diag72 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv4r1L2,k2,0) *
        inpcolor(2, iv4r1C8) *
        out(k3) *
        outlorentz(0,iv3r1L0,k3,mdlMH) *
        outcolor(1, iv3r1C1) *
        out(k4) *
        outlorentz(0,iv1r1L0,k4,mdlMH) *
        outcolor(2, iv1r1C1) *
        out(k5) *
        outlorentz(0,iv2r1L0,k5,mdlMH) *
        outcolor(3, iv2r1C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_29,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1+k4-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,0,-k4+ZERO,iv1r1L0,1,iv1r1C1)*
        vertex(iv2, V_29,
            idx2r3,1,k1+k2-k3-k4+p1+ZERO,iv2r3L1,3,iv2r3C3,
            idx2r2,-1,-p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r1,0,-k5+ZERO,iv2r1L0,1,iv2r1C1)*
        vertex(iv3, V_29,
            idx3r2,1,k1-k4+p1+ZERO,iv3r2L1,3,iv3r2C3,
            idx3r3,-1,-k1+k3+k4-p1+ZERO,iv3r3L1,-3,iv3r3C3,
            idx3r1,0,-k3+ZERO,iv3r1L0,1,iv3r1C1)*
        vertex(iv4, V_58,
            idx4r3,1,k1-k3-k4+p1+ZERO,iv4r3L1,3,iv4r3C3,
            idx4r2,-1,-k1-k2+k3+k4-p1+ZERO,iv4r2L1,-3,iv4r2C3,
            idx4r1,2,k2+ZERO,iv4r1L2,8,iv4r1C8)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv2r2C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv3r2C3) *
        proplorentz(1,k1-k4+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv3r2L1)*
        propcolor(3,iv4r2C3,iv2r3C3) *
        proplorentz(1,k1+k2-k3-k4+p1+ZERO,mdlMT,mdlWT,0,iv4r2L1,iv2r3L1)*
        propcolor(3,iv3r3C3,iv4r3C3) *
        proplorentz(1,k1-k3-k4+p1+ZERO,mdlMT,mdlWT,0,iv3r3L1,iv4r3L1)
;
*--#] diagram72:

*--#[ diagram73:
Id diag73 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv3r1L2,k2,0) *
        inpcolor(2, iv3r1C8) *
        out(k3) *
        outlorentz(0,iv4r1L0,k3,mdlMH) *
        outcolor(1, iv4r1C1) *
        out(k4) *
        outlorentz(0,iv1r1L0,k4,mdlMH) *
        outcolor(2, iv1r1C1) *
        out(k5) *
        outlorentz(0,iv4r2L0,k5,mdlMH) *
        outcolor(3, iv4r2C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_29,
            idx1r3,1,-k1+k4-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,0,-k4+ZERO,iv1r1L0,1,iv1r1C1)*
        vertex(iv2, V_29,
            idx2r1,1,-p1+ZERO,iv2r1L1,3,iv2r1C3,
            idx2r2,-1,k1+k2-k4+p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r3,0,-k1-k2+k4+ZERO,iv2r3L0,1,iv2r3C1)*
        vertex(iv3, V_58,
            idx3r3,1,-k1-k2+k4-p1+ZERO,iv3r3L1,3,iv3r3C3,
            idx3r2,-1,k1-k4+p1+ZERO,iv3r2L1,-3,iv3r2C3,
            idx3r1,2,k2+ZERO,iv3r1L2,8,iv3r1C8)*
        vertex(iv4, V_2,
            idx4r1,0,-k3+ZERO,iv4r1L0,1,iv4r1C1,
            idx4r2,0,-k5+ZERO,iv4r2L0,1,iv4r2C1,
            idx4r3,0,k1+k2-k4+ZERO,iv4r3L0,1,iv4r3C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv2r1C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv2r1L1)*
        propcolor(3,iv3r2C3,iv1r3C3) *
        proplorentz(1,-k1+k4-p1+ZERO,mdlMT,mdlWT,0,iv3r2L1,iv1r3L1)*
        propcolor(3,iv2r2C3,iv3r3C3) *
        proplorentz(1,-k1-k2+k4-p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv3r3L1)*
        propcolor(1,iv2r3C1,iv4r3C1) *
        proplorentz(0,k1+k2-k4+ZERO,mdlMH,mdlWH,0,iv2r3L0,iv4r3L0)
;
*--#] diagram73:

*--#[ diagram74:
Id diag74 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv3r1L2,k2,0) *
        inpcolor(2, iv3r1C8) *
        out(k3) *
        outlorentz(0,iv4r1L0,k3,mdlMH) *
        outcolor(1, iv4r1C1) *
        out(k4) *
        outlorentz(0,iv1r1L0,k4,mdlMH) *
        outcolor(2, iv1r1C1) *
        out(k5) *
        outlorentz(0,iv4r2L0,k5,mdlMH) *
        outcolor(3, iv4r2C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_29,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,-k1+k4-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,0,-k4+ZERO,iv1r1L0,1,iv1r1C1)*
        vertex(iv2, V_29,
            idx2r2,1,k1+k2-k4+p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r1,-1,-p1+ZERO,iv2r1L1,-3,iv2r1C3,
            idx2r3,0,-k1-k2+k4+ZERO,iv2r3L0,1,iv2r3C1)*
        vertex(iv3, V_58,
            idx3r2,1,k1-k4+p1+ZERO,iv3r2L1,3,iv3r2C3,
            idx3r3,-1,-k1-k2+k4-p1+ZERO,iv3r3L1,-3,iv3r3C3,
            idx3r1,2,k2+ZERO,iv3r1L2,8,iv3r1C8)*
        vertex(iv4, V_2,
            idx4r1,0,-k3+ZERO,iv4r1L0,1,iv4r1C1,
            idx4r2,0,-k5+ZERO,iv4r2L0,1,iv4r2C1,
            idx4r3,0,k1+k2-k4+ZERO,iv4r3L0,1,iv4r3C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv2r1C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv2r1L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv3r2C3) *
        proplorentz(1,k1-k4+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv3r2L1)*
        propcolor(3,iv3r3C3,iv2r2C3) *
        proplorentz(1,k1+k2-k4+p1+ZERO,mdlMT,mdlWT,0,iv3r3L1,iv2r2L1)*
        propcolor(1,iv2r3C1,iv4r3C1) *
        proplorentz(0,k1+k2-k4+ZERO,mdlMH,mdlWH,0,iv2r3L0,iv4r3L0)
;
*--#] diagram74:

*--#[ diagram75:
Id diag75 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv3r1L2,k2,0) *
        inpcolor(2, iv3r1C8) *
        out(k3) *
        outlorentz(0,iv4r1L0,k3,mdlMH) *
        outcolor(1, iv4r1C1) *
        out(k4) *
        outlorentz(0,iv4r2L0,k4,mdlMH) *
        outcolor(2, iv4r2C1) *
        out(k5) *
        outlorentz(0,iv1r1L0,k5,mdlMH) *
        outcolor(3, iv1r1C1) *
        vertex(iv0, V_58,
            idx0r2,1,-k1-p1+ZERO,iv0r2L1,3,iv0r2C3,
            idx0r3,-1,p1+ZERO,iv0r3L1,-3,iv0r3C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_29,
            idx1r3,1,k2-k3-k4-p1+ZERO,iv1r3L1,3,iv1r3C3,
            idx1r2,-1,k1+p1+ZERO,iv1r2L1,-3,iv1r2C3,
            idx1r1,0,-k5+ZERO,iv1r1L0,1,iv1r1C1)*
        vertex(iv2, V_29,
            idx2r1,1,-p1+ZERO,iv2r1L1,3,iv2r1C3,
            idx2r2,-1,k3+k4+p1+ZERO,iv2r2L1,-3,iv2r2C3,
            idx2r3,0,-k3-k4+ZERO,iv2r3L0,1,iv2r3C1)*
        vertex(iv3, V_58,
            idx3r3,1,-k3-k4-p1+ZERO,iv3r3L1,3,iv3r3C3,
            idx3r2,-1,-k2+k3+k4+p1+ZERO,iv3r2L1,-3,iv3r2C3,
            idx3r1,2,k2+ZERO,iv3r1L2,8,iv3r1C8)*
        vertex(iv4, V_2,
            idx4r1,0,-k3+ZERO,iv4r1L0,1,iv4r1C1,
            idx4r2,0,-k4+ZERO,iv4r2L0,1,iv4r2C1,
            idx4r3,0,k3+k4+ZERO,iv4r3L0,1,iv4r3C1)*
        propcolor(3,iv1r2C3,iv0r2C3) *
        proplorentz(1,-k1-p1+ZERO,mdlMT,mdlWT,0,iv1r2L1,iv0r2L1)*
        propcolor(3,iv0r3C3,iv2r1C3) *
        proplorentz(1,-p1+ZERO,mdlMT,mdlWT,0,iv0r3L1,iv2r1L1)*
        propcolor(3,iv3r2C3,iv1r3C3) *
        proplorentz(1,k2-k3-k4-p1+ZERO,mdlMT,mdlWT,0,iv3r2L1,iv1r3L1)*
        propcolor(3,iv2r2C3,iv3r3C3) *
        proplorentz(1,-k3-k4-p1+ZERO,mdlMT,mdlWT,0,iv2r2L1,iv3r3L1)*
        propcolor(1,iv2r3C1,iv4r3C1) *
        proplorentz(0,k3+k4+ZERO,mdlMH,mdlWH,0,iv2r3L0,iv4r3L0)
;
*--#] diagram75:

*--#[ diagram76:
Id diag76 =
    -1 * PREFACTOR(1/1) *
        inp(k1) *
        inplorentz(2,iv0r1L2,k1,0) *
        inpcolor(1, iv0r1C8) *
        inp(k2) *
        inplorentz(2,iv3r1L2,k2,0) *
        inpcolor(2, iv3r1C8) *
        out(k3) *
        outlorentz(0,iv4r1L0,k3,mdlMH) *
        outcolor(1, iv4r1C1) *
        out(k4) *
        outlorentz(0,iv4r2L0,k4,mdlMH) *
        outcolor(2, iv4r2C1) *
        out(k5) *
        outlorentz(0,iv1r1L0,k5,mdlMH) *
        outcolor(3, iv1r1C1) *
        vertex(iv0, V_58,
            idx0r3,1,p1+ZERO,iv0r3L1,3,iv0r3C3,
            idx0r2,-1,-k1-p1+ZERO,iv0r2L1,-3,iv0r2C3,
            idx0r1,2,k1+ZERO,iv0r1L2,8,iv0r1C8)*
        vertex(iv1, V_29,
            idx1r2,1,k1+p1+ZERO,iv1r2L1,3,iv1r2C3,
            idx1r3,-1,k2-k3-k4-p1+ZERO,iv1r3L1,-3,iv1r3C3,
            idx1r1,0,-k5+ZERO,iv1r1L0,1,iv1r1C1)*
        vertex(iv2, V_29,
            idx2r2,1,k3+k4+p1+ZERO,iv2r2L1,3,iv2r2C3,
            idx2r1,-1,-p1+ZERO,iv2r1L1,-3,iv2r1C3,
            idx2r3,0,-k3-k4+ZERO,iv2r3L0,1,iv2r3C1)*
        vertex(iv3, V_58,
            idx3r2,1,-k2+k3+k4+p1+ZERO,iv3r2L1,3,iv3r2C3,
            idx3r3,-1,-k3-k4-p1+ZERO,iv3r3L1,-3,iv3r3C3,
            idx3r1,2,k2+ZERO,iv3r1L2,8,iv3r1C8)*
        vertex(iv4, V_2,
            idx4r1,0,-k3+ZERO,iv4r1L0,1,iv4r1C1,
            idx4r2,0,-k4+ZERO,iv4r2L0,1,iv4r2C1,
            idx4r3,0,k3+k4+ZERO,iv4r3L0,1,iv4r3C1)*
        propcolor(3,iv0r2C3,iv1r2C3) *
        proplorentz(1,k1+p1+ZERO,mdlMT,mdlWT,0,iv0r2L1,iv1r2L1)*
        propcolor(3,iv2r1C3,iv0r3C3) *
        proplorentz(1,p1+ZERO,mdlMT,mdlWT,0,iv2r1L1,iv0r3L1)*
        propcolor(3,iv1r3C3,iv3r2C3) *
        proplorentz(1,-k2+k3+k4+p1+ZERO,mdlMT,mdlWT,0,iv1r3L1,iv3r2L1)*
        propcolor(3,iv3r3C3,iv2r2C3) *
        proplorentz(1,k3+k4+p1+ZERO,mdlMT,mdlWT,0,iv3r3L1,iv2r2L1)*
        propcolor(1,iv2r3C1,iv4r3C1) *
        proplorentz(0,k3+k4+ZERO,mdlMH,mdlWH,0,iv2r3L0,iv4r3L0)
;
*--#] diagram76:

*--#]diagrams:
*--#[global:
#define DIAGRAMCOUNT "76"
*--#]global:


