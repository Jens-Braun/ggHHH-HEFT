#! /usr/bin/env python3
# vim: ts=3:sw=3:expandtab

import sys
import os
import re
from optparse import OptionParser
from t2f import translatefile, getdata, postformat
from pythonin import parameters, kinematics, symbols, lambdafunc, dotproducts
import tempfile, shutil

config={'parameters' : parameters,
        'kinematics' : kinematics,
        'symbols' : symbols,
        'lambdafunc' : lambdafunc,
        'dotproducts' : dotproducts}

parser = OptionParser()

parser.add_option("-i", "--input", dest="input",
                  action="store", type="string",
                  help="input file", metavar="INPUT")

parser.add_option("-H", "--HELICITY", dest="helicity",
                  action="store", type="int",
                  help="helicity number", metavar="HELICITY")

(options, args) = parser.parse_args()

if not options.input:
    sys.exit("Error: no input file was found! Please specify one with the -i options.")

file_name= options.input.split('.')[0]
heli=options.helicity

print('----------------------------------')
print('Input file is:      %s' % file_name+'.txt')
print('Diagram written in: %s' % 'diagramsl0_2.f90')
print('----------------------------------')

txtfile = open(file_name+'.txt','r')
tmp_handle , tmpname = tempfile.mkstemp(suffix=".f90",prefix="gosam_tmp")
f90file = os.fdopen(tmp_handle,"w")

datfilename = file_name + '.dat'

# import txt file
txt_lines=[]
abb_max=getdata(datfilename)['abbrev_terms']

outdict=translatefile(file_name+'.txt',config)
f90file.write('module     p0_gg_hhh_diagramsh'+str(heli)+'l0_2\n')
f90file.write('   ! file: '+str(os.getcwd())+'diagramsl0_2.f90 \n')
f90file.write('   ! generator: buildfortranborn_2.py \n')
f90file.write('   use p0_gg_hhh_color, only: numcs\n')
f90file.write('   use config, only: ki\n')
f90file.write('\n')
f90file.write('   implicit none\n')
f90file.write('   private :: bornamplitude\n')
f90file.write('\n')
f90file.write('   complex(ki), parameter :: i_ = (0.0_ki, 1.0_ki)\n')
f90file.write('   complex(ki), dimension(numcs), parameter :: zero_col = 0.0_ki\n')
f90file.write('   public :: amplitude, amplitude_Dym\n')
f90file.write('\n')
f90file.write('contains\n')
f90file.write('!---#[ function amplitude:\n')
f90file.write('   function amplitude()\n')
f90file.write('      implicit none\n')
f90file.write('      complex(ki), dimension(numcs) :: amplitude\n')
f90file.write('\n')
f90file.write('      amplitude = bornamplitude(.false., -1.0_ki, 0)\n')
f90file.write('\n')
f90file.write('   end function     amplitude\n')
f90file.write('!---#] function amplitude:\n')
f90file.write('!---#[ function amplitude_Dym:\n')
f90file.write('   function amplitude_Dym(scale2, eps)\n')
f90file.write('      implicit none\n')
f90file.write('      complex(ki), dimension(numcs) :: amplitude_Dym\n')
f90file.write('      real(ki) :: scale2\n')
f90file.write('      integer :: eps\n')
f90file.write('\n')
f90file.write('      amplitude_Dym = bornamplitude(.true., scale2, eps)\n')
f90file.write('\n')
f90file.write('   end function     amplitude_Dym\n')
f90file.write('!---#] function amplitude_Dym:\n')
f90file.write('!---#[ function bornamplitude:\n')
f90file.write('   function bornamplitude(renorm, scale2, eps) result(amplitude)\n')
f90file.write('      use model\n')
f90file.write('      use p0_gg_hhh_kinematics\n')
f90file.write('      use p0_gg_hhh_color\n')
f90file.write('      use p0_gg_hhh_counterterms\n')
f90file.write('      use config, only: renormalisation, renorm_logs, &\n')
f90file.write('        & renorm_qmass, renorm_yukawa, renorm_gamma5\n')
f90file.write('      use p0_gg_hhh_util, only: inspect_lo_diagram\n')
f90file.write('      implicit none\n')
f90file.write('      complex(ki), dimension(numcs) :: amplitude\n')
f90file.write('      complex(ki), dimension('+str(abb_max)+') :: abb\n')
f90file.write('      integer :: i, eps\n')
f90file.write('      real(ki) :: CYUKAWA, CMASS, CFR5, XCT, scale2\n')
f90file.write('      logical :: renorm\n')
f90file.write('\n')
f90file.write('      amplitude(:) = 0.0_ki\n')
f90file.write('\n')
f90file.write('      if (renorm) then\n')
f90file.write('         XCT = 1.0_ki\n')
f90file.write('         select case (renormalisation)\n')
f90file.write('            case (0)\n')
f90file.write('               ! No renormalistion. This case is only here for completeness and never actually used.\n')
f90file.write('               return\n')
f90file.write('            case (1)\n')
f90file.write('               if (renorm_yukawa) then\n')
f90file.write('                  CYUKAWA = 1.0_ki\n')
f90file.write('               else\n')
f90file.write('                  CYUKAWA = 0.0_ki\n')
f90file.write('               end if\n')
f90file.write('               if (renorm_qmass) then\n')
f90file.write('                  CMASS = 1.0_ki\n')
f90file.write('               else\n')
f90file.write('                  CMASS = 0.0_ki\n')
f90file.write('               end if\n')
f90file.write('               if (renorm_gamma5) then\n')
f90file.write('                  CFR5 = 1.0_ki\n')
f90file.write('               else\n')
f90file.write('                  CFR5 = 0.0_ki\n')
f90file.write('               end if\n')
f90file.write('            case (2)\n')
f90file.write('               CYUKAWA = 0.0_ki\n')
f90file.write('               CMASS = 0.0_ki\n')
f90file.write('               CFR5 = 1.0_ki\n')
f90file.write('            case (3)\n')
f90file.write('               CYUKAWA = 0.0_ki\n')
f90file.write('               CMASS = 1.0_ki\n')
f90file.write('               CFR5 = 0.0_ki\n')
f90file.write('            case (4)\n')
f90file.write('               ! Quark mass renormalisation the old way. This case is only here for completeness and never actually used.\n')
f90file.write('               return\n')
f90file.write('            case default\n')
f90file.write('               print *, \"ERROR: In function bornamplitude: unkown case for renormalisation.\"\n')
f90file.write('               stop\n')
f90file.write('         end select\n')
f90file.write('      else\n')
f90file.write('         XCT = 0.0_ki\n')
f90file.write('         CYUKAWA = 0.0_ki\n')
f90file.write('         CMASS = 0.0_ki\n')
f90file.write('         CFR5 = 0.0_ki\n')
f90file.write('      end if\n')
f90file.write('\n')
f90file.write('\n')
newabbr = re.sub(r"DELTAYUKOS([a-zA-Z0-9]*)",r"counterterm_yukawa_OS(renorm,eps,scale2,\1)",outdict['Abbreviations'])
newabbr = re.sub(r"DELTAYUKMSbar([a-zA-Z0-9]*)",r"counterterm_yukawa_MSbar(renorm,eps)",newabbr)
newabbr = re.sub(r"DELTAMASSOS([a-zA-Z0-9]*)",r"counterterm_mass_OS(renorm,eps,scale2,\1)",newabbr)
newabbr = re.sub(r"deltaaxial",r"counterterm_fr5(renorm,eps)",newabbr)
f90file.write(newabbr)
f90file.write('\n')
f90file.write(outdict['Diagrams'])
f90file.write('\n')
f90file.write('   end function     bornamplitude\n')
f90file.write('!---#] function bornamplitude:\n')
f90file.write('end module p0_gg_hhh_diagramsh'+str(heli)+'l0_2\n')
f90file.close()

txtfile.close()

### additional formatting for output files

postformat(tmpname)

shutil.move(tmpname,'diagramsl0_2.f90')

