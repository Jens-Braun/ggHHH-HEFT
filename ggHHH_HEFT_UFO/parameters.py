# This file was automatically created by FeynRules 2.3.49
# Mathematica version: 13.2.1 for Linux x86 (64-bit) (January 27, 2023)
# Date: Wed 19 Aug 2026 18:25:24



from .object_library import all_parameters, Parameter


from .function_library import complexconjugate, re, im, csc, sec, acsc, asec, cot

# This is a default parameter object representing 0.
ZERO = Parameter(name = 'ZERO',
                 nature = 'internal',
                 type = 'real',
                 value = '0.0',
                 texname = '0')

# User-defined parameters.
cHHH = Parameter(name = 'cHHH',
                 nature = 'external',
                 type = 'real',
                 value = 1,
                 texname = 'c_{\\text{HHH}}',
                 lhablock = 'HEFT',
                 lhacode = [ 1 ])

cHHHH = Parameter(name = 'cHHHH',
                  nature = 'external',
                  type = 'real',
                  value = 1,
                  texname = 'c_{\\text{HHHH}}',
                  lhablock = 'HEFT',
                  lhacode = [ 2 ])

cttH = Parameter(name = 'cttH',
                 nature = 'external',
                 type = 'real',
                 value = 1,
                 texname = 'c_{\\text{ttH}}',
                 lhablock = 'HEFT',
                 lhacode = [ 3 ])

cttHH = Parameter(name = 'cttHH',
                  nature = 'external',
                  type = 'real',
                  value = 0,
                  texname = 'c_{\\text{ttHH}}',
                  lhablock = 'HEFT',
                  lhacode = [ 4 ])

cttHHH = Parameter(name = 'cttHHH',
                   nature = 'external',
                   type = 'real',
                   value = 0,
                   texname = 'c_{\\text{ttHHH}}',
                   lhablock = 'HEFT',
                   lhacode = [ 5 ])

cggH = Parameter(name = 'cggH',
                 nature = 'external',
                 type = 'real',
                 value = 0,
                 texname = 'c_{\\text{ggH}}',
                 lhablock = 'HEFT',
                 lhacode = [ 6 ])

cggHH = Parameter(name = 'cggHH',
                  nature = 'external',
                  type = 'real',
                  value = 0,
                  texname = 'c_{\\text{ggHH}}',
                  lhablock = 'HEFT',
                  lhacode = [ 7 ])

cggHHH = Parameter(name = 'cggHHH',
                   nature = 'external',
                   type = 'real',
                   value = 0,
                   texname = 'c_{\\text{ggHHH}}',
                   lhablock = 'HEFT',
                   lhacode = [ 8 ])

cgggH = Parameter(name = 'cgggH',
                  nature = 'external',
                  type = 'real',
                  value = 0,
                  texname = 'c_{\\text{gggH}}',
                  lhablock = 'HEFT',
                  lhacode = [ 9 ])

cgggHH = Parameter(name = 'cgggHH',
                   nature = 'external',
                   type = 'real',
                   value = 0,
                   texname = 'c_{\\text{gggHH}}',
                   lhablock = 'HEFT',
                   lhacode = [ 10 ])

cgggHHH = Parameter(name = 'cgggHHH',
                    nature = 'external',
                    type = 'real',
                    value = 0,
                    texname = 'c_{\\text{gggHHH}}',
                    lhablock = 'HEFT',
                    lhacode = [ 11 ])

ctggH = Parameter(name = 'ctggH',
                  nature = 'external',
                  type = 'real',
                  value = 0,
                  texname = '\\tilde{c}_{\\text{ggH}}',
                  lhablock = 'HEFT',
                  lhacode = [ 12 ])

ctggHH = Parameter(name = 'ctggHH',
                   nature = 'external',
                   type = 'real',
                   value = 0,
                   texname = '\\tilde{c}_{\\text{ggHH}}',
                   lhablock = 'HEFT',
                   lhacode = [ 13 ])

ctggHHH = Parameter(name = 'ctggHHH',
                    nature = 'external',
                    type = 'real',
                    value = 0,
                    texname = '\\tilde{c}_{\\text{ggHHH}}',
                    lhablock = 'HEFT',
                    lhacode = [ 14 ])

ctgggH = Parameter(name = 'ctgggH',
                   nature = 'external',
                   type = 'real',
                   value = 0,
                   texname = '\\tilde{c}_{\\text{gggH}}',
                   lhablock = 'HEFT',
                   lhacode = [ 15 ])

ctgggHH = Parameter(name = 'ctgggHH',
                    nature = 'external',
                    type = 'real',
                    value = 0,
                    texname = '\\tilde{c}_{\\text{gggHH}}',
                    lhablock = 'HEFT',
                    lhacode = [ 16 ])

ctgggHHH = Parameter(name = 'ctgggHHH',
                     nature = 'external',
                     type = 'real',
                     value = 0,
                     texname = '\\tilde{c}_{\\text{gggHHH}}',
                     lhablock = 'HEFT',
                     lhacode = [ 17 ])

aEWM1 = Parameter(name = 'aEWM1',
                  nature = 'external',
                  type = 'real',
                  value = 127.9,
                  texname = '\\text{aEWM1}',
                  lhablock = 'SMINPUTS',
                  lhacode = [ 1 ])

aS = Parameter(name = 'aS',
               nature = 'external',
               type = 'real',
               value = 0.1184,
               texname = '\\alpha _s',
               lhablock = 'SMINPUTS',
               lhacode = [ 3 ])

ymt = Parameter(name = 'ymt',
                nature = 'external',
                type = 'real',
                value = 172,
                texname = '\\text{ymt}',
                lhablock = 'YUKAWA',
                lhacode = [ 6 ])

MZ = Parameter(name = 'MZ',
               nature = 'external',
               type = 'real',
               value = 91.1876,
               texname = '\\text{MZ}',
               lhablock = 'MASS',
               lhacode = [ 23 ])

MW = Parameter(name = 'MW',
               nature = 'external',
               type = 'real',
               value = 80.3625,
               texname = '\\text{MW}',
               lhablock = 'MASS',
               lhacode = [ 24 ])

MT = Parameter(name = 'MT',
               nature = 'external',
               type = 'real',
               value = 172,
               texname = '\\text{MT}',
               lhablock = 'MASS',
               lhacode = [ 6 ])

MH = Parameter(name = 'MH',
               nature = 'external',
               type = 'real',
               value = 125,
               texname = '\\text{MH}',
               lhablock = 'MASS',
               lhacode = [ 25 ])

WZ = Parameter(name = 'WZ',
               nature = 'external',
               type = 'real',
               value = 2.4952,
               texname = '\\text{WZ}',
               lhablock = 'DECAY',
               lhacode = [ 23 ])

WW = Parameter(name = 'WW',
               nature = 'external',
               type = 'real',
               value = 2.085,
               texname = '\\text{WW}',
               lhablock = 'DECAY',
               lhacode = [ 24 ])

WT = Parameter(name = 'WT',
               nature = 'external',
               type = 'real',
               value = 1.50833649,
               texname = '\\text{WT}',
               lhablock = 'DECAY',
               lhacode = [ 6 ])

WH = Parameter(name = 'WH',
               nature = 'external',
               type = 'real',
               value = 0.00407,
               texname = '\\text{WH}',
               lhablock = 'DECAY',
               lhacode = [ 25 ])

aEW = Parameter(name = 'aEW',
                nature = 'internal',
                type = 'real',
                value = '1/aEWM1',
                texname = '\\alpha _{\\text{EW}}')

sw2 = Parameter(name = 'sw2',
                nature = 'internal',
                type = 'real',
                value = '1 - MW**2/MZ**2',
                texname = '\\text{sw2}')

G = Parameter(name = 'G',
              nature = 'internal',
              type = 'real',
              value = '2*cmath.sqrt(aS)*cmath.sqrt(cmath.pi)',
              texname = 'G')

ye = Parameter(name = 'ye',
               nature = 'internal',
               type = 'real',
               value = '0',
               texname = '\\text{ye}')

ym = Parameter(name = 'ym',
               nature = 'internal',
               type = 'real',
               value = '0',
               texname = '\\text{ym}')

ytau = Parameter(name = 'ytau',
                 nature = 'internal',
                 type = 'real',
                 value = '0',
                 texname = '\\text{ytau}')

yup = Parameter(name = 'yup',
                nature = 'internal',
                type = 'real',
                value = '0',
                texname = '\\text{yup}')

yc = Parameter(name = 'yc',
               nature = 'internal',
               type = 'real',
               value = '0',
               texname = '\\text{yc}')

ydo = Parameter(name = 'ydo',
                nature = 'internal',
                type = 'real',
                value = '0',
                texname = '\\text{ydo}')

ys = Parameter(name = 'ys',
               nature = 'internal',
               type = 'real',
               value = '0',
               texname = '\\text{ys}')

yb = Parameter(name = 'yb',
               nature = 'internal',
               type = 'real',
               value = '0',
               texname = '\\text{yb}')

cw = Parameter(name = 'cw',
               nature = 'internal',
               type = 'real',
               value = 'cmath.sqrt(1 - sw2)',
               texname = 'c_w')

sw = Parameter(name = 'sw',
               nature = 'internal',
               type = 'real',
               value = 'cmath.sqrt(sw2)',
               texname = 's_w')

ee = Parameter(name = 'ee',
               nature = 'internal',
               type = 'real',
               value = '2*cmath.sqrt(aEW)*cmath.sqrt(cmath.pi)',
               texname = 'e')

g1 = Parameter(name = 'g1',
               nature = 'internal',
               type = 'real',
               value = 'ee/cw',
               texname = 'g_1')

gw = Parameter(name = 'gw',
               nature = 'internal',
               type = 'real',
               value = 'ee/sw',
               texname = 'g_w')

vev = Parameter(name = 'vev',
                nature = 'internal',
                type = 'real',
                value = '(2*MW*sw)/ee',
                texname = '\\text{vev}')

lam = Parameter(name = 'lam',
                nature = 'internal',
                type = 'real',
                value = 'MH**2/(2.*vev**2)',
                texname = '\\text{lam}')

yt = Parameter(name = 'yt',
               nature = 'internal',
               type = 'real',
               value = '(ymt*cmath.sqrt(2))/vev',
               texname = '\\text{yt}')

muH = Parameter(name = 'muH',
                nature = 'internal',
                type = 'real',
                value = 'cmath.sqrt(lam*vev**2)',
                texname = '\\mu')

