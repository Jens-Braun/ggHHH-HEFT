module     p0_gg_hhh_abbrevd23_0h0
   use config, only: ki
   use p0_gg_hhh_kinematics, only: epstensor
   use p0_gg_hhh_globalsh0
   implicit none
   private
   complex(ki), dimension(44), public :: abb23
   complex(ki), public :: R2d23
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
      abb23(1)=1.0_ki/(-mdlMH**2+es45+i_*mdlMH*mdlWH)
      abb23(2)=sqrt(mdlMT**2-i_*mdlMT*mdlWT)
      abb23(3)=1.0_ki/spak2l3
      abb23(4)=1.0_ki/spbl3k2
      abb23(5)=mdlGC43*i_*mdlGC45
      abb23(6)=mdlGC43**2*mdlGC29*abb23(1)
      abb23(5)=abb23(6)-abb23(5)
      abb23(5)=abb23(5)*c1*mdlGC7**2
      abb23(6)=abb23(5)*spbe2e1
      abb23(7)=-5.0_ki/3.0_ki*spae1e2*abb23(6)
      abb23(8)=abb23(5)*spae2l3
      abb23(9)=abb23(2)**2
      abb23(10)=3.0_ki*abb23(9)
      abb23(11)=spbe2k1*spae1k1
      abb23(12)=abb23(11)*abb23(8)*abb23(10)
      abb23(13)=abb23(5)*mdlMH**2*abb23(4)*abb23(3)
      abb23(14)=2.0_ki*abb23(9)
      abb23(15)=abb23(13)*abb23(14)
      abb23(16)=abb23(5)*abb23(9)
      abb23(15)=abb23(15)-abb23(16)
      abb23(17)=abb23(15)*spae1k2
      abb23(18)=spae2l3*spbk2e2
      abb23(19)=abb23(18)*abb23(17)
      abb23(12)=abb23(12)+abb23(19)
      abb23(12)=spbl3e1*abb23(12)
      abb23(19)=abb23(5)*spbl3e2
      abb23(20)=spak1e2*spbk1e1
      abb23(21)=abb23(20)*abb23(19)*abb23(10)
      abb23(22)=abb23(15)*spbk2e1
      abb23(23)=spbl3e2*spae2k2
      abb23(24)=abb23(23)*abb23(22)
      abb23(14)=abb23(14)*abb23(5)
      abb23(25)=abb23(14)*spae2l3
      abb23(26)=abb23(25)*spbl3e1
      abb23(27)=spbl3e2*abb23(26)
      abb23(21)=abb23(27)+abb23(21)+abb23(24)
      abb23(21)=spae1l3*abb23(21)
      abb23(10)=abb23(10)*abb23(13)
      abb23(10)=abb23(10)-abb23(14)
      abb23(24)=spbk2e1*spae2k2*abb23(11)
      abb23(27)=spae1k2*spbk2e2*abb23(20)
      abb23(24)=abb23(27)+abb23(24)
      abb23(10)=abb23(10)*abb23(24)
      abb23(24)=spae2k2*abb23(13)*spbk2k1
      abb23(27)=abb23(8)*spbl3k1
      abb23(24)=abb23(24)+abb23(27)
      abb23(27)=spae1k1*abb23(24)
      abb23(28)=abb23(9)*spbe2e1
      abb23(29)=-abb23(28)*abb23(27)
      abb23(30)=abb23(19)*spak1l3
      abb23(31)=spbk2e2*abb23(13)*spak1k2
      abb23(30)=abb23(30)+abb23(31)
      abb23(9)=abb23(9)*spae1e2
      abb23(32)=abb23(9)*spbk1e1
      abb23(33)=-abb23(32)*abb23(30)
      abb23(34)=2.0_ki*abb23(5)
      abb23(35)=abb23(34)*spae1e2
      abb23(36)=abb23(35)*spbe2e1
      abb23(37)=abb23(2)**4*abb23(36)
      abb23(10)=abb23(21)+abb23(12)+abb23(37)+abb23(33)+abb23(29)+abb23(10)
      abb23(12)=-spbe2e1*abb23(27)
      abb23(21)=spae1e2*spbk1e1
      abb23(29)=-abb23(21)*abb23(30)
      abb23(9)=abb23(9)*abb23(6)
      abb23(9)=4.0_ki*abb23(9)+abb23(29)+abb23(12)
      abb23(12)=-spbk2e2*abb23(17)
      abb23(17)=3.0_ki*abb23(16)
      abb23(29)=-abb23(11)*abb23(17)
      abb23(33)=-spae1l3*spbl3e2*abb23(14)
      abb23(12)=abb23(33)+abb23(29)+abb23(12)
      abb23(12)=2.0_ki*abb23(12)
      abb23(22)=-spae2k2*abb23(22)
      abb23(17)=-abb23(20)*abb23(17)
      abb23(17)=-abb23(26)+abb23(17)+abb23(22)
      abb23(17)=2.0_ki*abb23(17)
      abb23(16)=8.0_ki*abb23(16)
      abb23(22)=spbe2e1*abb23(25)
      abb23(25)=spak1l3*spbk1e1
      abb23(26)=-spbl3e2*abb23(8)*abb23(25)
      abb23(29)=-spae2l3*abb23(31)*spbk1e1
      abb23(22)=abb23(29)+abb23(22)+abb23(26)
      abb23(26)=abb23(34)*spbe2e1
      abb23(29)=spae2l3*abb23(26)
      abb23(31)=abb23(14)*spae1e2
      abb23(27)=abb23(31)-abb23(27)
      abb23(27)=spbl3e2*abb23(27)
      abb23(33)=spbl3e2*abb23(35)
      abb23(37)=abb23(34)*spae2l3
      abb23(38)=spbl3e2*abb23(37)
      abb23(39)=spbe2e1*abb23(15)*spae2k2
      abb23(40)=abb23(13)-abb23(5)
      abb23(25)=-abb23(40)*abb23(23)*abb23(25)
      abb23(25)=abb23(39)+abb23(25)
      abb23(13)=-abb23(5)+2.0_ki*abb23(13)
      abb23(39)=abb23(13)*spae2k2
      abb23(41)=spbe2e1*abb23(39)
      abb23(23)=abb23(13)*abb23(23)
      abb23(15)=spae1e2*spbk2e2*abb23(15)
      abb23(42)=abb23(40)*spae1k1
      abb23(43)=-spbl3k1*abb23(18)*abb23(42)
      abb23(15)=abb23(15)+abb23(43)
      abb23(43)=abb23(13)*spbk2e2
      abb23(44)=spae1e2*abb23(43)
      abb23(13)=abb23(13)*abb23(18)
      abb23(18)=abb23(28)*abb23(5)*spae1k1
      abb23(6)=spae1k1*abb23(6)
      abb23(19)=spae1k1*abb23(19)
      abb23(28)=spbk2e2*abb23(42)
      abb23(32)=abb23(5)*abb23(32)
      abb23(21)=abb23(5)*abb23(21)
      abb23(8)=spbk1e1*abb23(8)
      abb23(40)=spae2k2*abb23(40)*spbk1e1
      abb23(30)=-abb23(20)*abb23(30)
      abb23(14)=spak1e2*spbe2e1*abb23(14)
      abb23(14)=abb23(14)+abb23(30)
      abb23(26)=spak1e2*abb23(26)
      abb23(30)=spak1e2*abb23(34)*spbl3e2
      abb23(34)=spak1e2*abb23(43)
      abb23(20)=abb23(5)*abb23(20)
      abb23(24)=-abb23(11)*abb23(24)
      abb23(31)=spbe2k1*abb23(31)
      abb23(24)=abb23(31)+abb23(24)
      abb23(31)=spbe2k1*abb23(35)
      abb23(35)=spbe2k1*abb23(37)
      abb23(37)=spbe2k1*abb23(39)
      abb23(5)=abb23(5)*abb23(11)
      R2d23=abb23(7)
      rat2 = rat2 + R2d23
      if (debug_nlo_diagrams) then
          write (logfile,*) "<result name='r2' index='23' value='", &
          & R2d23, "'/>"
      end if
   end subroutine
end module p0_gg_hhh_abbrevd23_0h0
