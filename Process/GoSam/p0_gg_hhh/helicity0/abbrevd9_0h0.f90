module     p0_gg_hhh_abbrevd9_0h0
   use config, only: ki
   use p0_gg_hhh_kinematics, only: epstensor
   use p0_gg_hhh_globalsh0
   implicit none
   private
   complex(ki), dimension(50), public :: abb9
   complex(ki), public :: R2d9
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
      abb9(1)=1.0_ki/(-mdlMH**2+es34+i_*mdlMH*mdlWH)
      abb9(2)=sqrt(mdlMT**2-i_*mdlMT*mdlWT)
      abb9(3)=1.0_ki/spak2l3
      abb9(4)=1.0_ki/spbl3k2
      abb9(5)=1.0_ki/spak2l4
      abb9(6)=1.0_ki/spbl4k2
      abb9(7)=mdlGC43*i_*mdlGC45
      abb9(8)=mdlGC43**2*mdlGC29*abb9(1)
      abb9(7)=abb9(8)-abb9(7)
      abb9(7)=c1*abb9(7)
      abb9(8)=-abb9(7)*mdlGC7**2
      abb9(9)=abb9(8)*spae1e2*spbe2e1
      abb9(10)=-4.0_ki/3.0_ki*abb9(9)
      abb9(11)=spae1k1*spbe2k1
      abb9(12)=-spae2l4*abb9(11)
      abb9(13)=spbk2e2*spae1e2
      abb9(14)=-spak2l4*abb9(13)
      abb9(15)=spae1e2*spbe2k1
      abb9(16)=spak1l4*abb9(15)
      abb9(12)=abb9(16)+abb9(14)+abb9(12)
      abb9(12)=spbl4e1*abb9(12)
      abb9(14)=spbk1e1*spak1e2
      abb9(16)=-spbl4e2*abb9(14)
      abb9(17)=spae2k2*spbe2e1
      abb9(18)=-spbl4k2*abb9(17)
      abb9(19)=spbe2e1*spak1e2
      abb9(20)=spbl4k1*abb9(19)
      abb9(16)=abb9(20)+abb9(18)+abb9(16)
      abb9(16)=spae1l4*abb9(16)
      abb9(18)=-spae2l3*abb9(11)
      abb9(20)=-spak2l3*abb9(13)
      abb9(21)=spak1l3*abb9(15)
      abb9(18)=abb9(21)+abb9(20)+abb9(18)
      abb9(18)=spbl3e1*abb9(18)
      abb9(20)=-spbl3e2*abb9(14)
      abb9(21)=-spbl3k2*abb9(17)
      abb9(22)=spbl3k1*abb9(19)
      abb9(20)=abb9(22)+abb9(21)+abb9(20)
      abb9(20)=spae1l3*abb9(20)
      abb9(12)=abb9(20)+abb9(18)+abb9(16)+abb9(12)
      abb9(16)=abb9(2)*mdlGC7
      abb9(7)=-abb9(7)*abb9(16)**2
      abb9(12)=abb9(7)*abb9(12)
      abb9(16)=abb9(5)*abb9(6)
      abb9(18)=abb9(3)*abb9(4)
      abb9(16)=abb9(16)+abb9(18)
      abb9(16)=abb9(16)*mdlMH**2
      abb9(18)=abb9(7)*abb9(16)
      abb9(20)=abb9(18)-2.0_ki*abb9(7)
      abb9(21)=abb9(20)*spbk2e1
      abb9(22)=abb9(11)*spae2k2
      abb9(23)=-abb9(22)*abb9(21)
      abb9(20)=abb9(20)*spae1k2
      abb9(24)=abb9(14)*spbk2e2
      abb9(25)=-abb9(24)*abb9(20)
      abb9(26)=abb9(18)-abb9(7)
      abb9(27)=spae1k2*abb9(19)*abb9(26)
      abb9(28)=-spae1k1*abb9(7)*abb9(17)
      abb9(27)=abb9(28)+abb9(27)
      abb9(27)=spbk2k1*abb9(27)
      abb9(26)=spbk2e1*abb9(15)*abb9(26)
      abb9(28)=-spbk1e1*abb9(13)*abb9(7)
      abb9(26)=abb9(28)+abb9(26)
      abb9(26)=spak1k2*abb9(26)
      abb9(9)=-abb9(2)**4*abb9(9)
      abb9(9)=abb9(26)+abb9(27)+abb9(25)+2.0_ki*abb9(9)+abb9(23)+abb9(12)
      abb9(12)=abb9(7)*spae1e2
      abb9(23)=spbe2e1*abb9(12)
      abb9(22)=abb9(22)*abb9(8)
      abb9(25)=spbk2e1*abb9(22)
      abb9(24)=abb9(24)*abb9(8)
      abb9(26)=spae1k2*abb9(24)
      abb9(23)=abb9(26)-6.0_ki*abb9(23)+abb9(25)
      abb9(25)=spbl4e2*spae1l4
      abb9(26)=spbl3e2*spae1l3
      abb9(25)=abb9(26)+abb9(25)+5.0_ki*abb9(11)
      abb9(25)=abb9(7)*abb9(25)
      abb9(20)=spbk2e2*abb9(20)
      abb9(20)=abb9(20)+abb9(25)
      abb9(11)=abb9(8)*abb9(11)
      abb9(25)=abb9(8)*spbk2e2
      abb9(26)=-spae1k2*abb9(25)
      abb9(26)=2.0_ki*abb9(11)+abb9(26)
      abb9(27)=spae2l4*spbl4e1
      abb9(28)=spae2l3*spbl3e1
      abb9(27)=abb9(28)+abb9(27)+5.0_ki*abb9(14)
      abb9(27)=abb9(7)*abb9(27)
      abb9(21)=spae2k2*abb9(21)
      abb9(21)=abb9(21)+abb9(27)
      abb9(14)=abb9(8)*abb9(14)
      abb9(27)=abb9(8)*spae2k2
      abb9(28)=-spbk2e1*abb9(27)
      abb9(28)=2.0_ki*abb9(14)+abb9(28)
      abb9(29)=-6.0_ki*abb9(7)
      abb9(30)=-2.0_ki*abb9(8)
      abb9(31)=abb9(7)*spbe2e1
      abb9(32)=spae1l4*abb9(31)
      abb9(33)=spbl4e1*abb9(12)
      abb9(34)=-spae2l4*abb9(31)
      abb9(35)=spak2l4*abb9(24)
      abb9(34)=abb9(34)+abb9(35)
      abb9(35)=-spak2l4*abb9(25)
      abb9(36)=abb9(8)*spbe2k1
      abb9(37)=spak1l4*abb9(36)
      abb9(35)=abb9(35)+abb9(37)
      abb9(37)=-spbl4e2*abb9(12)
      abb9(38)=spbl4k2*abb9(22)
      abb9(37)=abb9(37)+abb9(38)
      abb9(38)=-spbl4k2*abb9(27)
      abb9(39)=abb9(8)*spak1e2
      abb9(40)=spbl4k1*abb9(39)
      abb9(38)=abb9(38)+abb9(40)
      abb9(40)=spae1l3*abb9(31)
      abb9(41)=spbl3e1*abb9(12)
      abb9(42)=-spae2l3*abb9(31)
      abb9(43)=spak2l3*abb9(24)
      abb9(42)=abb9(42)+abb9(43)
      abb9(43)=-spak2l3*abb9(25)
      abb9(44)=spak1l3*abb9(36)
      abb9(43)=abb9(43)+abb9(44)
      abb9(44)=-spbl3e2*abb9(12)
      abb9(45)=spbl3k2*abb9(22)
      abb9(44)=abb9(44)+abb9(45)
      abb9(45)=-spbl3k2*abb9(27)
      abb9(46)=spbl3k1*abb9(39)
      abb9(45)=abb9(45)+abb9(46)
      abb9(46)=spbe2e1*abb9(18)
      abb9(46)=-abb9(31)+abb9(46)
      abb9(46)=spae1k2*abb9(46)
      abb9(47)=spae1e2*abb9(18)
      abb9(47)=-abb9(12)+abb9(47)
      abb9(47)=spbk2e1*abb9(47)
      abb9(7)=3.0_ki*abb9(7)
      abb9(18)=abb9(18)-abb9(7)
      abb9(17)=-abb9(17)*abb9(18)
      abb9(48)=abb9(8)*abb9(16)
      abb9(49)=spbe2k1*abb9(48)
      abb9(36)=-abb9(36)+abb9(49)
      abb9(36)=spak1k2*abb9(36)
      abb9(16)=-1.0_ki+abb9(16)
      abb9(49)=-abb9(14)*abb9(16)
      abb9(50)=abb9(48)-abb9(8)
      abb9(13)=-abb9(13)*abb9(18)
      abb9(18)=spak1e2*abb9(48)
      abb9(18)=-abb9(39)+abb9(18)
      abb9(18)=spbk2k1*abb9(18)
      abb9(16)=-abb9(11)*abb9(16)
      abb9(31)=-spae1k1*abb9(31)
      abb9(12)=-spbk1e1*abb9(12)
      abb9(19)=-abb9(19)*abb9(7)
      abb9(24)=spak1k2*abb9(24)
      abb9(19)=abb9(19)+abb9(24)
      abb9(24)=-spak1k2*abb9(25)
      abb9(7)=-abb9(15)*abb9(7)
      abb9(15)=spbk2k1*abb9(22)
      abb9(7)=abb9(7)+abb9(15)
      abb9(15)=-spbk2k1*abb9(27)
      R2d9=abb9(10)
      rat2 = rat2 + R2d9
      if (debug_nlo_diagrams) then
          write (logfile,*) "<result name='r2' index='9' value='", &
          & R2d9, "'/>"
      end if
   end subroutine
end module p0_gg_hhh_abbrevd9_0h0
