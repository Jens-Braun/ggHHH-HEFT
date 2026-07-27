module     p0_gg_hhh_abbrevd25_0h0
   use config, only: ki
   use p0_gg_hhh_kinematics, only: epstensor
   use p0_gg_hhh_globalsh0
   implicit none
   private
   complex(ki), dimension(44), public :: abb25
   complex(ki), public :: R2d25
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
      abb25(1)=1.0_ki/(2.0_ki*mdlMH**2-es34-es45+es12+i_*mdlMH*mdlWH)
      abb25(2)=sqrt(mdlMT**2-i_*mdlMT*mdlWT)
      abb25(3)=1.0_ki/spak2l4
      abb25(4)=1.0_ki/spbl4k2
      abb25(5)=mdlGC43*i_*mdlGC45
      abb25(6)=mdlGC43**2*mdlGC29*abb25(1)
      abb25(5)=abb25(6)-abb25(5)
      abb25(5)=abb25(5)*c1*mdlGC7**2
      abb25(6)=abb25(5)*spbe2e1
      abb25(7)=-5.0_ki/3.0_ki*spae1e2*abb25(6)
      abb25(8)=abb25(5)*spae2l4
      abb25(9)=abb25(2)**2
      abb25(10)=3.0_ki*abb25(9)
      abb25(11)=spbe2k1*spae1k1
      abb25(12)=abb25(11)*abb25(8)*abb25(10)
      abb25(13)=abb25(5)*mdlMH**2*abb25(4)*abb25(3)
      abb25(14)=2.0_ki*abb25(9)
      abb25(15)=abb25(13)*abb25(14)
      abb25(16)=abb25(5)*abb25(9)
      abb25(15)=abb25(15)-abb25(16)
      abb25(17)=abb25(15)*spae1k2
      abb25(18)=spae2l4*spbk2e2
      abb25(19)=abb25(18)*abb25(17)
      abb25(12)=abb25(12)+abb25(19)
      abb25(12)=spbl4e1*abb25(12)
      abb25(19)=abb25(5)*spbl4e2
      abb25(20)=spak1e2*spbk1e1
      abb25(21)=abb25(20)*abb25(19)*abb25(10)
      abb25(22)=abb25(15)*spbk2e1
      abb25(23)=spbl4e2*spae2k2
      abb25(24)=abb25(23)*abb25(22)
      abb25(14)=abb25(14)*abb25(5)
      abb25(25)=abb25(14)*spae2l4
      abb25(26)=abb25(25)*spbl4e1
      abb25(27)=spbl4e2*abb25(26)
      abb25(21)=abb25(27)+abb25(21)+abb25(24)
      abb25(21)=spae1l4*abb25(21)
      abb25(10)=abb25(10)*abb25(13)
      abb25(10)=abb25(10)-abb25(14)
      abb25(24)=spbk2e1*spae2k2*abb25(11)
      abb25(27)=spae1k2*spbk2e2*abb25(20)
      abb25(24)=abb25(27)+abb25(24)
      abb25(10)=abb25(10)*abb25(24)
      abb25(24)=spae2k2*abb25(13)*spbk2k1
      abb25(27)=abb25(8)*spbl4k1
      abb25(24)=abb25(24)+abb25(27)
      abb25(27)=spae1k1*abb25(24)
      abb25(28)=abb25(9)*spbe2e1
      abb25(29)=-abb25(28)*abb25(27)
      abb25(30)=abb25(19)*spak1l4
      abb25(31)=spbk2e2*abb25(13)*spak1k2
      abb25(30)=abb25(30)+abb25(31)
      abb25(9)=abb25(9)*spae1e2
      abb25(32)=abb25(9)*spbk1e1
      abb25(33)=-abb25(32)*abb25(30)
      abb25(34)=2.0_ki*abb25(5)
      abb25(35)=abb25(34)*spae1e2
      abb25(36)=abb25(35)*spbe2e1
      abb25(37)=abb25(2)**4*abb25(36)
      abb25(10)=abb25(21)+abb25(12)+abb25(37)+abb25(33)+abb25(29)+abb25(10)
      abb25(12)=-spbe2e1*abb25(27)
      abb25(21)=spae1e2*spbk1e1
      abb25(29)=-abb25(21)*abb25(30)
      abb25(9)=abb25(9)*abb25(6)
      abb25(9)=4.0_ki*abb25(9)+abb25(29)+abb25(12)
      abb25(12)=-spbk2e2*abb25(17)
      abb25(17)=3.0_ki*abb25(16)
      abb25(29)=-abb25(11)*abb25(17)
      abb25(33)=-spae1l4*spbl4e2*abb25(14)
      abb25(12)=abb25(33)+abb25(29)+abb25(12)
      abb25(12)=2.0_ki*abb25(12)
      abb25(22)=-spae2k2*abb25(22)
      abb25(17)=-abb25(20)*abb25(17)
      abb25(17)=-abb25(26)+abb25(17)+abb25(22)
      abb25(17)=2.0_ki*abb25(17)
      abb25(16)=8.0_ki*abb25(16)
      abb25(22)=spbe2e1*abb25(25)
      abb25(25)=spak1l4*spbk1e1
      abb25(26)=-spbl4e2*abb25(8)*abb25(25)
      abb25(29)=-spae2l4*abb25(31)*spbk1e1
      abb25(22)=abb25(29)+abb25(22)+abb25(26)
      abb25(26)=abb25(34)*spbe2e1
      abb25(29)=spae2l4*abb25(26)
      abb25(31)=abb25(14)*spae1e2
      abb25(27)=abb25(31)-abb25(27)
      abb25(27)=spbl4e2*abb25(27)
      abb25(33)=spbl4e2*abb25(35)
      abb25(37)=abb25(34)*spae2l4
      abb25(38)=spbl4e2*abb25(37)
      abb25(39)=spbe2e1*abb25(15)*spae2k2
      abb25(40)=abb25(13)-abb25(5)
      abb25(25)=-abb25(40)*abb25(23)*abb25(25)
      abb25(25)=abb25(39)+abb25(25)
      abb25(13)=-abb25(5)+2.0_ki*abb25(13)
      abb25(39)=abb25(13)*spae2k2
      abb25(41)=spbe2e1*abb25(39)
      abb25(23)=abb25(13)*abb25(23)
      abb25(15)=spae1e2*spbk2e2*abb25(15)
      abb25(42)=abb25(40)*spae1k1
      abb25(43)=-spbl4k1*abb25(18)*abb25(42)
      abb25(15)=abb25(15)+abb25(43)
      abb25(43)=abb25(13)*spbk2e2
      abb25(44)=spae1e2*abb25(43)
      abb25(13)=abb25(13)*abb25(18)
      abb25(18)=abb25(28)*abb25(5)*spae1k1
      abb25(6)=spae1k1*abb25(6)
      abb25(19)=spae1k1*abb25(19)
      abb25(28)=spbk2e2*abb25(42)
      abb25(32)=abb25(5)*abb25(32)
      abb25(21)=abb25(5)*abb25(21)
      abb25(8)=spbk1e1*abb25(8)
      abb25(40)=spae2k2*abb25(40)*spbk1e1
      abb25(30)=-abb25(20)*abb25(30)
      abb25(14)=spak1e2*spbe2e1*abb25(14)
      abb25(14)=abb25(14)+abb25(30)
      abb25(26)=spak1e2*abb25(26)
      abb25(30)=spak1e2*abb25(34)*spbl4e2
      abb25(34)=spak1e2*abb25(43)
      abb25(20)=abb25(5)*abb25(20)
      abb25(24)=-abb25(11)*abb25(24)
      abb25(31)=spbe2k1*abb25(31)
      abb25(24)=abb25(31)+abb25(24)
      abb25(31)=spbe2k1*abb25(35)
      abb25(35)=spbe2k1*abb25(37)
      abb25(37)=spbe2k1*abb25(39)
      abb25(5)=abb25(5)*abb25(11)
      R2d25=abb25(7)
      rat2 = rat2 + R2d25
      if (debug_nlo_diagrams) then
          write (logfile,*) "<result name='r2' index='25' value='", &
          & R2d25, "'/>"
      end if
   end subroutine
end module p0_gg_hhh_abbrevd25_0h0
