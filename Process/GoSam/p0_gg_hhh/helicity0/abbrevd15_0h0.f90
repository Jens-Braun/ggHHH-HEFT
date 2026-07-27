module     p0_gg_hhh_abbrevd15_0h0
   use config, only: ki
   use p0_gg_hhh_kinematics, only: epstensor
   use p0_gg_hhh_globalsh0
   implicit none
   private
   complex(ki), dimension(43), public :: abb15
   complex(ki), public :: R2d15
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
      abb15(1)=1.0_ki/(-mdlMH**2+es34+i_*mdlMH*mdlWH)
      abb15(2)=sqrt(mdlMT**2-i_*mdlMT*mdlWT)
      abb15(3)=1.0_ki/spak2l3
      abb15(4)=1.0_ki/spbl3k2
      abb15(5)=1.0_ki/spak2l4
      abb15(6)=1.0_ki/spbl4k2
      abb15(7)=mdlGC43*i_*mdlGC45
      abb15(8)=mdlGC43**2*mdlGC29*abb15(1)
      abb15(7)=abb15(8)-abb15(7)
      abb15(7)=c1*abb15(7)
      abb15(8)=-abb15(7)*mdlGC7**2
      abb15(9)=abb15(8)*spae1e2*spbe2e1
      abb15(10)=-4.0_ki/3.0_ki*abb15(9)
      abb15(11)=spae1k1*spbe2k1
      abb15(12)=spae2l4*abb15(11)
      abb15(13)=spbk2e2*spae1e2
      abb15(14)=spak2l4*abb15(13)
      abb15(15)=spae1e2*spbe2k1
      abb15(16)=-spak1l4*abb15(15)
      abb15(12)=abb15(16)+abb15(14)+abb15(12)
      abb15(12)=spbl4e1*abb15(12)
      abb15(14)=spbk1e1*spak1e2
      abb15(16)=spbl4e2*abb15(14)
      abb15(17)=spae2k2*spbe2e1
      abb15(18)=spbl4k2*abb15(17)
      abb15(19)=spbe2e1*spak1e2
      abb15(20)=-spbl4k1*abb15(19)
      abb15(16)=abb15(20)+abb15(18)+abb15(16)
      abb15(16)=spae1l4*abb15(16)
      abb15(18)=spae2l3*abb15(11)
      abb15(20)=spak2l3*abb15(13)
      abb15(21)=-spak1l3*abb15(15)
      abb15(18)=abb15(21)+abb15(20)+abb15(18)
      abb15(18)=spbl3e1*abb15(18)
      abb15(20)=spbl3e2*abb15(14)
      abb15(21)=spbl3k2*abb15(17)
      abb15(22)=-spbl3k1*abb15(19)
      abb15(20)=abb15(22)+abb15(21)+abb15(20)
      abb15(20)=spae1l3*abb15(20)
      abb15(12)=abb15(20)+abb15(18)+abb15(16)+abb15(12)
      abb15(16)=abb15(2)*mdlGC7
      abb15(7)=-abb15(7)*abb15(16)**2
      abb15(12)=abb15(7)*abb15(12)
      abb15(16)=abb15(5)*abb15(6)
      abb15(18)=abb15(3)*abb15(4)
      abb15(16)=abb15(16)+abb15(18)
      abb15(16)=abb15(16)*mdlMH**2
      abb15(18)=abb15(7)*abb15(16)
      abb15(20)=abb15(18)+abb15(7)
      abb15(21)=abb15(20)*spae2k2
      abb15(22)=abb15(21)*abb15(11)
      abb15(23)=-spak1k2*abb15(15)*abb15(18)
      abb15(22)=abb15(23)+abb15(22)
      abb15(22)=spbk2e1*abb15(22)
      abb15(20)=abb15(20)*spbk2e2
      abb15(23)=abb15(20)*abb15(14)
      abb15(24)=-spbk2k1*abb15(19)*abb15(18)
      abb15(23)=abb15(24)+abb15(23)
      abb15(23)=spae1k2*abb15(23)
      abb15(9)=-abb15(2)**4*abb15(9)
      abb15(9)=2.0_ki*abb15(9)+abb15(12)+abb15(23)+abb15(22)
      abb15(12)=abb15(7)*spae1e2
      abb15(22)=spbe2e1*abb15(12)
      abb15(23)=abb15(8)*abb15(11)
      abb15(24)=abb15(23)*spae2k2
      abb15(25)=spbk2e1*abb15(24)
      abb15(26)=abb15(14)*abb15(8)
      abb15(27)=abb15(26)*spbk2e2
      abb15(28)=spae1k2*abb15(27)
      abb15(22)=abb15(28)-6.0_ki*abb15(22)+abb15(25)
      abb15(25)=-spbl4e2*spae1l4
      abb15(28)=-spbl3e2*spae1l3
      abb15(11)=abb15(28)+abb15(25)+4.0_ki*abb15(11)
      abb15(11)=abb15(7)*abb15(11)
      abb15(20)=-spae1k2*abb15(20)
      abb15(11)=abb15(20)+abb15(11)
      abb15(20)=abb15(8)*spbk2e2
      abb15(25)=-spae1k2*abb15(20)
      abb15(25)=2.0_ki*abb15(23)+abb15(25)
      abb15(28)=-spae2l4*spbl4e1
      abb15(29)=-spae2l3*spbl3e1
      abb15(14)=abb15(29)+abb15(28)+4.0_ki*abb15(14)
      abb15(14)=abb15(7)*abb15(14)
      abb15(21)=-spbk2e1*abb15(21)
      abb15(14)=abb15(21)+abb15(14)
      abb15(21)=abb15(8)*spae2k2
      abb15(28)=-spbk2e1*abb15(21)
      abb15(28)=2.0_ki*abb15(26)+abb15(28)
      abb15(29)=-6.0_ki*abb15(7)
      abb15(30)=-2.0_ki*abb15(8)
      abb15(31)=abb15(7)*spbe2e1
      abb15(32)=-spae1l4*abb15(31)
      abb15(33)=-spbl4e1*abb15(12)
      abb15(34)=spae2l4*abb15(31)
      abb15(35)=-spak2l4*abb15(27)
      abb15(34)=abb15(34)+abb15(35)
      abb15(35)=spak2l4*abb15(20)
      abb15(36)=abb15(8)*spbe2k1
      abb15(37)=-spak1l4*abb15(36)
      abb15(35)=abb15(35)+abb15(37)
      abb15(37)=spbl4e2*abb15(12)
      abb15(38)=-spbl4k2*abb15(24)
      abb15(37)=abb15(37)+abb15(38)
      abb15(38)=spbl4k2*abb15(21)
      abb15(39)=abb15(8)*spak1e2
      abb15(40)=-spbl4k1*abb15(39)
      abb15(38)=abb15(38)+abb15(40)
      abb15(40)=-spae1l3*abb15(31)
      abb15(41)=-spbl3e1*abb15(12)
      abb15(31)=spae2l3*abb15(31)
      abb15(27)=-spak2l3*abb15(27)
      abb15(27)=abb15(31)+abb15(27)
      abb15(20)=spak2l3*abb15(20)
      abb15(31)=-spak1l3*abb15(36)
      abb15(20)=abb15(20)+abb15(31)
      abb15(12)=spbl3e2*abb15(12)
      abb15(24)=-spbl3k2*abb15(24)
      abb15(12)=abb15(12)+abb15(24)
      abb15(21)=spbl3k2*abb15(21)
      abb15(24)=-spbl3k1*abb15(39)
      abb15(21)=abb15(21)+abb15(24)
      abb15(24)=-spae1k2*spbe2e1*abb15(18)
      abb15(31)=-spbk2e1*spae1e2*abb15(18)
      abb15(7)=2.0_ki*abb15(7)
      abb15(18)=abb15(18)+abb15(7)
      abb15(17)=abb15(17)*abb15(18)
      abb15(16)=abb15(8)*abb15(16)
      abb15(36)=spbe2k1*abb15(16)
      abb15(39)=-spak1k2*abb15(36)
      abb15(42)=spak1e2*abb15(16)
      abb15(43)=spbk1e1*abb15(42)
      abb15(13)=abb15(13)*abb15(18)
      abb15(18)=-spbk2k1*abb15(42)
      abb15(36)=spae1k1*abb15(36)
      abb15(19)=-abb15(19)*abb15(7)
      abb15(7)=-abb15(15)*abb15(7)
      R2d15=abb15(10)
      rat2 = rat2 + R2d15
      if (debug_nlo_diagrams) then
          write (logfile,*) "<result name='r2' index='15' value='", &
          & R2d15, "'/>"
      end if
   end subroutine
end module p0_gg_hhh_abbrevd15_0h0
