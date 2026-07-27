module     p0_gg_hhh_abbrevd7_0h0
   use config, only: ki
   use p0_gg_hhh_kinematics, only: epstensor
   use p0_gg_hhh_globalsh0
   implicit none
   private
   complex(ki), dimension(34), public :: abb7
   complex(ki), public :: R2d7
   public :: init_abbrev
   complex(ki), parameter :: i_ = (0.0_ki, 1.0_ki)
contains
   subroutine     init_abbrev()
      use config, only: deltaOS, &
     &    logfile, debug_nlo_diagrams
      use p0_gg_hhh_kinematics
      use model
      use p0_gg_hhh_color, only: TR
      use p0_gg_hhh_globalsl1, only: epspow
      implicit none
      abb7(1)=1.0_ki/(2.0_ki*mdlMH**2-es34-es45+es12+i_*mdlMH*mdlWH)
      abb7(2)=sqrt(mdlMT**2-i_*mdlMT*mdlWT)
      abb7(3)=1.0_ki/spak2l4
      abb7(4)=1.0_ki/spbl4k2
      abb7(5)=mdlGC43*i_*mdlGC45
      abb7(6)=mdlGC43**2*mdlGC29*abb7(1)
      abb7(5)=abb7(6)-abb7(5)
      abb7(5)=c1*abb7(5)
      abb7(6)=-abb7(5)*mdlGC7**2
      abb7(7)=abb7(6)*spbe2e1
      abb7(8)=-4.0_ki/3.0_ki*spae1e2*abb7(7)
      abb7(9)=spbl4k1*spak1e2
      abb7(10)=spbl4k2*spae2k2
      abb7(9)=abb7(9)-abb7(10)
      abb7(11)=spae1l4*spbe2e1
      abb7(12)=-abb7(11)*abb7(9)
      abb7(13)=spbl4e2*spae1l4
      abb7(14)=spbk1e1*spak1e2
      abb7(15)=abb7(14)*abb7(13)
      abb7(16)=spae2l4*spbl4e1
      abb7(17)=spae1k1*spbe2k1
      abb7(18)=abb7(17)*abb7(16)
      abb7(19)=abb7(3)*abb7(4)*mdlMH**2
      abb7(20)=abb7(19)*spae1k2
      abb7(21)=spbe2e1*spak1e2
      abb7(22)=-abb7(21)*spbk2k1*abb7(20)
      abb7(12)=abb7(22)+abb7(18)+abb7(15)+abb7(12)
      abb7(15)=abb7(2)*mdlGC7
      abb7(5)=-abb7(5)*abb7(15)**2
      abb7(12)=abb7(5)*abb7(12)
      abb7(15)=spae1k2*spbk2e2
      abb7(18)=abb7(15)*abb7(14)
      abb7(22)=spbk2e1*spae2k2
      abb7(23)=abb7(22)*abb7(17)
      abb7(18)=abb7(18)+abb7(23)
      abb7(23)=abb7(19)+1.0_ki
      abb7(23)=abb7(23)*abb7(5)
      abb7(24)=abb7(23)*abb7(18)
      abb7(25)=spak1l4*spbe2k1
      abb7(26)=spak2l4*spbk2e2
      abb7(25)=abb7(25)-abb7(26)
      abb7(27)=-spbl4e1*abb7(25)
      abb7(28)=spak1k2*spbe2k1
      abb7(29)=abb7(19)*spbk2e1
      abb7(30)=-abb7(29)*abb7(28)
      abb7(27)=abb7(30)+abb7(27)
      abb7(27)=abb7(5)*abb7(27)
      abb7(7)=-abb7(2)**4*abb7(7)
      abb7(7)=2.0_ki*abb7(7)+abb7(27)
      abb7(7)=spae1e2*abb7(7)
      abb7(7)=abb7(7)+abb7(12)+abb7(24)
      abb7(12)=abb7(6)*abb7(18)
      abb7(18)=abb7(5)*spae1e2
      abb7(24)=spbe2e1*abb7(18)
      abb7(12)=-6.0_ki*abb7(24)+abb7(12)
      abb7(13)=-abb7(13)+4.0_ki*abb7(17)
      abb7(13)=abb7(5)*abb7(13)
      abb7(24)=-abb7(23)*abb7(15)
      abb7(13)=abb7(24)+abb7(13)
      abb7(15)=2.0_ki*abb7(17)-abb7(15)
      abb7(15)=abb7(6)*abb7(15)
      abb7(16)=-abb7(16)+4.0_ki*abb7(14)
      abb7(16)=abb7(5)*abb7(16)
      abb7(23)=-abb7(23)*abb7(22)
      abb7(16)=abb7(23)+abb7(16)
      abb7(22)=2.0_ki*abb7(14)-abb7(22)
      abb7(22)=abb7(6)*abb7(22)
      abb7(23)=-6.0_ki*abb7(5)
      abb7(24)=-2.0_ki*abb7(6)
      abb7(11)=-abb7(5)*abb7(11)
      abb7(27)=-spbl4e1*abb7(18)
      abb7(30)=abb7(5)*spbe2e1
      abb7(31)=spae2l4*abb7(30)
      abb7(32)=abb7(6)*abb7(14)
      abb7(26)=-abb7(26)*abb7(32)
      abb7(26)=abb7(31)+abb7(26)
      abb7(25)=-abb7(6)*abb7(25)
      abb7(31)=spbl4e2*abb7(18)
      abb7(33)=abb7(6)*abb7(17)
      abb7(10)=-abb7(10)*abb7(33)
      abb7(10)=abb7(31)+abb7(10)
      abb7(9)=-abb7(6)*abb7(9)
      abb7(20)=-abb7(30)*abb7(20)
      abb7(29)=-abb7(18)*abb7(29)
      abb7(30)=abb7(19)+2.0_ki
      abb7(30)=abb7(30)*abb7(5)
      abb7(31)=spae2k2*spbe2e1*abb7(30)
      abb7(19)=abb7(19)*abb7(6)
      abb7(28)=-abb7(19)*abb7(28)
      abb7(14)=abb7(14)*abb7(19)
      abb7(30)=spbk2e2*spae1e2*abb7(30)
      abb7(34)=-spbk2k1*spak1e2*abb7(19)
      abb7(17)=abb7(17)*abb7(19)
      abb7(5)=-2.0_ki*abb7(5)*abb7(21)
      abb7(18)=-2.0_ki*spbe2k1*abb7(18)
      R2d7=abb7(8)
      rat2 = rat2 + R2d7
      if (debug_nlo_diagrams) then
          write (logfile,*) "<result name='r2' index='7' value='", &
          & R2d7, "'/>"
      end if
   end subroutine
end module p0_gg_hhh_abbrevd7_0h0
