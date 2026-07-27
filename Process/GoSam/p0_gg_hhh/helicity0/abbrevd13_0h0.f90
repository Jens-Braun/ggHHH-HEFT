module     p0_gg_hhh_abbrevd13_0h0
   use config, only: ki
   use p0_gg_hhh_kinematics, only: epstensor
   use p0_gg_hhh_globalsh0
   implicit none
   private
   complex(ki), dimension(39), public :: abb13
   complex(ki), public :: R2d13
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
      abb13(1)=1.0_ki/(2.0_ki*mdlMH**2-es34-es45+es12+i_*mdlMH*mdlWH)
      abb13(2)=sqrt(mdlMT**2-i_*mdlMT*mdlWT)
      abb13(3)=1.0_ki/spak2l4
      abb13(4)=1.0_ki/spbl4k2
      abb13(5)=mdlGC43*i_*mdlGC45
      abb13(6)=mdlGC43**2*mdlGC29*abb13(1)
      abb13(5)=abb13(6)-abb13(5)
      abb13(5)=c1*abb13(5)
      abb13(6)=-abb13(5)*mdlGC7**2
      abb13(7)=abb13(6)*spae1e2*spbe2e1
      abb13(8)=-4.0_ki/3.0_ki*abb13(7)
      abb13(9)=spak2l4*spbk2e2
      abb13(10)=spak1l4*spbe2k1
      abb13(10)=abb13(10)-abb13(9)
      abb13(10)=spae1e2*abb13(10)
      abb13(11)=spae1k1*spbe2k1
      abb13(12)=-spae2l4*abb13(11)
      abb13(10)=abb13(12)+abb13(10)
      abb13(10)=spbl4e1*abb13(10)
      abb13(12)=-spbl4k2*spae2k2
      abb13(13)=spbl4k1*spak1e2
      abb13(12)=abb13(13)+abb13(12)
      abb13(12)=spbe2e1*abb13(12)
      abb13(13)=spbk1e1*spak1e2
      abb13(14)=-spbl4e2*abb13(13)
      abb13(12)=abb13(14)+abb13(12)
      abb13(12)=spae1l4*abb13(12)
      abb13(10)=abb13(12)+abb13(10)
      abb13(12)=abb13(2)*mdlGC7
      abb13(5)=-abb13(5)*abb13(12)**2
      abb13(10)=abb13(5)*abb13(10)
      abb13(12)=abb13(3)*abb13(4)*mdlMH**2
      abb13(14)=abb13(12)*abb13(5)
      abb13(15)=abb13(14)*spbe2k1
      abb13(16)=abb13(5)*spbe2k1
      abb13(17)=2.0_ki*abb13(16)-abb13(15)
      abb13(18)=spae1k1*spae2k2
      abb13(17)=spbk2e1*abb13(17)*abb13(18)
      abb13(19)=abb13(14)*spak1e2
      abb13(20)=abb13(5)*spak1e2
      abb13(21)=2.0_ki*abb13(20)-abb13(19)
      abb13(22)=spbk1e1*spbk2e2
      abb13(21)=spae1k2*abb13(21)*abb13(22)
      abb13(19)=-abb13(20)+abb13(19)
      abb13(20)=spae1k2*spbe2e1
      abb13(19)=abb13(19)*abb13(20)
      abb13(23)=abb13(5)*spbe2e1
      abb13(18)=-abb13(18)*abb13(23)
      abb13(18)=abb13(18)+abb13(19)
      abb13(18)=spbk2k1*abb13(18)
      abb13(15)=-abb13(16)+abb13(15)
      abb13(16)=spbk2e1*spae1e2
      abb13(15)=abb13(15)*abb13(16)
      abb13(19)=abb13(5)*spae1e2
      abb13(22)=-abb13(22)*abb13(19)
      abb13(15)=abb13(22)+abb13(15)
      abb13(15)=spak1k2*abb13(15)
      abb13(7)=-abb13(2)**4*abb13(7)
      abb13(7)=abb13(15)+abb13(18)+abb13(21)+2.0_ki*abb13(7)+abb13(17)+abb13(10)
      abb13(10)=spbe2e1*abb13(19)
      abb13(15)=abb13(6)*abb13(11)
      abb13(17)=spae2k2*abb13(15)
      abb13(18)=spbk2e1*abb13(17)
      abb13(21)=abb13(6)*abb13(13)
      abb13(22)=spbk2e2*abb13(21)
      abb13(24)=spae1k2*abb13(22)
      abb13(10)=abb13(24)-6.0_ki*abb13(10)+abb13(18)
      abb13(18)=spbl4e2*spae1l4
      abb13(11)=abb13(18)+5.0_ki*abb13(11)
      abb13(11)=abb13(5)*abb13(11)
      abb13(18)=-abb13(14)+2.0_ki*abb13(5)
      abb13(24)=-abb13(18)*spae1k2*spbk2e2
      abb13(11)=abb13(24)+abb13(11)
      abb13(24)=abb13(6)*spbk2e2
      abb13(25)=-spae1k2*abb13(24)
      abb13(25)=2.0_ki*abb13(15)+abb13(25)
      abb13(26)=spae2l4*spbl4e1
      abb13(13)=abb13(26)+5.0_ki*abb13(13)
      abb13(13)=abb13(5)*abb13(13)
      abb13(18)=-spbk2e1*spae2k2*abb13(18)
      abb13(13)=abb13(18)+abb13(13)
      abb13(18)=abb13(6)*spae2k2
      abb13(26)=-spbk2e1*abb13(18)
      abb13(26)=2.0_ki*abb13(21)+abb13(26)
      abb13(27)=-6.0_ki*abb13(5)
      abb13(28)=2.0_ki*abb13(6)
      abb13(29)=spae1l4*abb13(23)
      abb13(30)=spbl4e1*abb13(19)
      abb13(31)=-spae2l4*abb13(23)
      abb13(32)=spak2l4*abb13(22)
      abb13(31)=abb13(31)+abb13(32)
      abb13(9)=-abb13(6)*abb13(9)
      abb13(32)=abb13(6)*spbe2k1
      abb13(33)=spak1l4*abb13(32)
      abb13(9)=abb13(9)+abb13(33)
      abb13(33)=-spbl4e2*abb13(19)
      abb13(34)=spbl4k2*abb13(17)
      abb13(33)=abb13(33)+abb13(34)
      abb13(34)=-spbl4k2*abb13(18)
      abb13(35)=abb13(6)*spak1e2
      abb13(36)=spbl4k1*abb13(35)
      abb13(34)=abb13(34)+abb13(36)
      abb13(36)=abb13(14)-abb13(5)
      abb13(20)=abb13(36)*abb13(20)
      abb13(16)=abb13(36)*abb13(16)
      abb13(5)=-abb13(14)+3.0_ki*abb13(5)
      abb13(14)=spae2k2*spbe2e1*abb13(5)
      abb13(12)=abb13(12)*abb13(6)
      abb13(36)=abb13(12)*spbe2k1
      abb13(32)=abb13(36)-abb13(32)
      abb13(36)=spak1k2*abb13(32)
      abb13(37)=abb13(12)*spak1e2
      abb13(35)=abb13(37)-abb13(35)
      abb13(37)=-spbk1e1*abb13(35)
      abb13(12)=abb13(12)-abb13(6)
      abb13(5)=spbk2e2*spae1e2*abb13(5)
      abb13(35)=spbk2k1*abb13(35)
      abb13(32)=-spae1k1*abb13(32)
      abb13(38)=-spae1k1*abb13(23)
      abb13(39)=-spbk1e1*abb13(19)
      abb13(23)=spak1e2*abb13(23)
      abb13(22)=spak1k2*abb13(22)
      abb13(22)=-3.0_ki*abb13(23)+abb13(22)
      abb13(23)=-spak1k2*abb13(24)
      abb13(19)=spbe2k1*abb13(19)
      abb13(17)=spbk2k1*abb13(17)
      abb13(17)=-3.0_ki*abb13(19)+abb13(17)
      abb13(18)=-spbk2k1*abb13(18)
      R2d13=abb13(8)
      rat2 = rat2 + R2d13
      if (debug_nlo_diagrams) then
          write (logfile,*) "<result name='r2' index='13' value='", &
          & R2d13, "'/>"
      end if
   end subroutine
end module p0_gg_hhh_abbrevd13_0h0
