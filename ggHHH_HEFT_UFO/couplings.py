# This file was automatically created by FeynRules 2.3.49
# Mathematica version: 13.2.1 for Linux x86 (64-bit) (January 27, 2023)
# Date: Mon 23 Nov 2026 16:42:41


from .object_library import all_couplings, Coupling

from .function_library import complexconjugate, re, im, csc, sec, acsc, asec, cot



GC_1 = Coupling(name = 'GC_1',
                value = '-0.3333333333333333*(ee*complex(0,1))',
                order = {'QED':1})

GC_2 = Coupling(name = 'GC_2',
                value = '(2*ee*complex(0,1))/3.',
                order = {'QED':1})

GC_3 = Coupling(name = 'GC_3',
                value = '-(ee*complex(0,1))',
                order = {'QED':1})

GC_4 = Coupling(name = 'GC_4',
                value = 'ee*complex(0,1)',
                order = {'QED':1})

GC_5 = Coupling(name = 'GC_5',
                value = 'ee**2*complex(0,1)',
                order = {'QED':2})

GC_6 = Coupling(name = 'GC_6',
                value = '-G',
                order = {'QCD':1})

GC_7 = Coupling(name = 'GC_7',
                value = 'complex(0,1)*G',
                order = {'QCD':1})

GC_8 = Coupling(name = 'GC_8',
                value = 'complex(0,1)*G**2',
                order = {'QCD':2})

GC_9 = Coupling(name = 'GC_9',
                value = '-((ee**2*complex(0,1))/sw**2)',
                order = {'QED':2})

GC_10 = Coupling(name = 'GC_10',
                 value = '(cw**2*ee**2*complex(0,1))/sw**2',
                 order = {'QED':2})

GC_11 = Coupling(name = 'GC_11',
                 value = '(ee*complex(0,1))/(sw*cmath.sqrt(2))',
                 order = {'QED':1})

GC_12 = Coupling(name = 'GC_12',
                 value = '-0.5*(cw*ee*complex(0,1))/sw',
                 order = {'QED':1})

GC_13 = Coupling(name = 'GC_13',
                 value = '(cw*ee*complex(0,1))/(2.*sw)',
                 order = {'QED':1})

GC_14 = Coupling(name = 'GC_14',
                 value = '-((cw*ee*complex(0,1))/sw)',
                 order = {'QED':1})

GC_15 = Coupling(name = 'GC_15',
                 value = '(cw*ee*complex(0,1))/sw',
                 order = {'QED':1})

GC_16 = Coupling(name = 'GC_16',
                 value = '(-2*cw*ee**2*complex(0,1))/sw',
                 order = {'QED':2})

GC_17 = Coupling(name = 'GC_17',
                 value = '-0.16666666666666666*(ee*complex(0,1)*sw)/cw',
                 order = {'QED':1})

GC_18 = Coupling(name = 'GC_18',
                 value = '(ee*complex(0,1)*sw)/(2.*cw)',
                 order = {'QED':1})

GC_19 = Coupling(name = 'GC_19',
                 value = '(cw*ee*complex(0,1))/(2.*sw) + (ee*complex(0,1)*sw)/(2.*cw)',
                 order = {'QED':1})

GC_20 = Coupling(name = 'GC_20',
                 value = '(3*aS*cggHHH*complex(0,1))/(cmath.pi*vev**3)',
                 order = {'NP':1,'QCD':2,'QED':3,'QL':1})

GC_21 = Coupling(name = 'GC_21',
                 value = '(-3*aS*ctggHHH*complex(0,1))/(8.*cmath.pi*vev**3)',
                 order = {'NP':1,'QCD':2,'QED':3,'QL':1})

GC_22 = Coupling(name = 'GC_22',
                 value = '(3*aS*cggHHH*G)/(cmath.pi*vev**3)',
                 order = {'NP':1,'QCD':3,'QED':3,'QL':1})

GC_23 = Coupling(name = 'GC_23',
                 value = '(-3*aS*ctggHHH*G)/(4.*cmath.pi*vev**3)',
                 order = {'NP':1,'QCD':3,'QED':3,'QL':1})

GC_24 = Coupling(name = 'GC_24',
                 value = '(-9*cgggHHH*G**3)/(2.*cmath.pi*vev**3)',
                 order = {'NP':1,'QCD':3,'QED':3,'QL':1})

GC_25 = Coupling(name = 'GC_25',
                 value = '(3*ctgggHHH*G**3)/(8.*cmath.pi*vev**3)',
                 order = {'NP':1,'QCD':3,'QED':3,'QL':1})

GC_26 = Coupling(name = 'GC_26',
                 value = '(-3*cHHHH*complex(0,1)*MH**2)/vev**2',
                 order = {'QED':2})

GC_27 = Coupling(name = 'GC_27',
                 value = '(aS*cggHH*complex(0,1))/(cmath.pi*vev**2)',
                 order = {'NP':1,'QCD':2,'QED':2,'QL':1})

GC_28 = Coupling(name = 'GC_28',
                 value = '-0.125*(aS*ctggHH*complex(0,1))/(cmath.pi*vev**2)',
                 order = {'NP':1,'QCD':2,'QED':2,'QL':1})

GC_29 = Coupling(name = 'GC_29',
                 value = '(aS*cggHH*G)/(cmath.pi*vev**2)',
                 order = {'NP':1,'QCD':3,'QED':2,'QL':1})

GC_30 = Coupling(name = 'GC_30',
                 value = '-0.25*(aS*ctggHH*G)/(cmath.pi*vev**2)',
                 order = {'NP':1,'QCD':3,'QED':2,'QL':1})

GC_31 = Coupling(name = 'GC_31',
                 value = '(-3*cgggHH*G**3)/(2.*cmath.pi*vev**2)',
                 order = {'NP':1,'QCD':3,'QED':2,'QL':1})

GC_32 = Coupling(name = 'GC_32',
                 value = '(ctgggHH*G**3)/(8.*cmath.pi*vev**2)',
                 order = {'NP':1,'QCD':3,'QED':2,'QL':1})

GC_33 = Coupling(name = 'GC_33',
                 value = '(-3*cHHH*complex(0,1)*MH**2)/vev',
                 order = {'QED':1})

GC_34 = Coupling(name = 'GC_34',
                 value = '(aS*cggH*complex(0,1))/(2.*cmath.pi*vev)',
                 order = {'NP':1,'QCD':2,'QED':1,'QL':1})

GC_35 = Coupling(name = 'GC_35',
                 value = '-0.0625*(aS*ctggH*complex(0,1))/(cmath.pi*vev)',
                 order = {'NP':1,'QCD':2,'QED':1,'QL':1})

GC_36 = Coupling(name = 'GC_36',
                 value = '(aS*cggH*G)/(2.*cmath.pi*vev)',
                 order = {'NP':1,'QCD':3,'QED':1,'QL':1})

GC_37 = Coupling(name = 'GC_37',
                 value = '-0.125*(aS*ctggH*G)/(cmath.pi*vev)',
                 order = {'NP':1,'QCD':3,'QED':1,'QL':1})

GC_38 = Coupling(name = 'GC_38',
                 value = '(-3*cgggH*G**3)/(4.*cmath.pi*vev)',
                 order = {'NP':1,'QCD':3,'QED':1,'QL':1})

GC_39 = Coupling(name = 'GC_39',
                 value = '(ctgggH*G**3)/(16.*cmath.pi*vev)',
                 order = {'NP':1,'QCD':3,'QED':1,'QL':1})

GC_40 = Coupling(name = 'GC_40',
                 value = '-0.25*(ee**2*vev)/sw**2',
                 order = {'QED':1})

GC_41 = Coupling(name = 'GC_41',
                 value = '-0.25*(ee**2*complex(0,1)*vev)/sw**2',
                 order = {'QED':1})

GC_42 = Coupling(name = 'GC_42',
                 value = '(ee**2*vev)/(4.*sw**2)',
                 order = {'QED':1})

GC_43 = Coupling(name = 'GC_43',
                 value = '-0.5*(ee**2*vev)/sw',
                 order = {'QED':1})

GC_44 = Coupling(name = 'GC_44',
                 value = '(ee**2*vev)/(2.*sw)',
                 order = {'QED':1})

GC_45 = Coupling(name = 'GC_45',
                 value = '-0.25*(ee**2*vev)/cw - (cw*ee**2*vev)/(4.*sw**2)',
                 order = {'QED':1})

GC_46 = Coupling(name = 'GC_46',
                 value = '(ee**2*vev)/(4.*cw) - (cw*ee**2*vev)/(4.*sw**2)',
                 order = {'QED':1})

GC_47 = Coupling(name = 'GC_47',
                 value = '-0.25*(ee**2*vev)/cw + (cw*ee**2*vev)/(4.*sw**2)',
                 order = {'QED':1})

GC_48 = Coupling(name = 'GC_48',
                 value = '(ee**2*vev)/(4.*cw) + (cw*ee**2*vev)/(4.*sw**2)',
                 order = {'QED':1})

GC_49 = Coupling(name = 'GC_49',
                 value = '-0.5*(ee**2*complex(0,1)*vev) - (cw**2*ee**2*complex(0,1)*vev)/(4.*sw**2) - (ee**2*complex(0,1)*sw**2*vev)/(4.*cw**2)',
                 order = {'QED':1})

GC_50 = Coupling(name = 'GC_50',
                 value = '-((cttH*complex(0,1)*yt)/cmath.sqrt(2))',
                 order = {'QED':1})

GC_51 = Coupling(name = 'GC_51',
                 value = '(-3*cttHHH*complex(0,1)*yt*cmath.sqrt(2))/vev**2',
                 order = {'QED':3})

GC_52 = Coupling(name = 'GC_52',
                 value = '-((cttHH*complex(0,1)*yt*cmath.sqrt(2))/vev)',
                 order = {'QED':2})

