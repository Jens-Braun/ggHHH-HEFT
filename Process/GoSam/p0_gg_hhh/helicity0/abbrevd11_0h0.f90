module     p0_gg_hhh_abbrevd11_0h0
   use config, only: ki
   use p0_gg_hhh_kinematics, only: epstensor
   use p0_gg_hhh_globalsh0
   implicit none
   private
   complex(ki), dimension(39), public :: abb11
   complex(ki), public :: R2d11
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
      abb11(1)=1.0_ki/(-mdlMH**2+es45+i_*mdlMH*mdlWH)
      abb11(2)=sqrt(mdlMT**2-i_*mdlMT*mdlWT)
      abb11(3)=1.0_ki/spak2l3
      abb11(4)=1.0_ki/spbl3k2
      abb11(5)=mdlGC43*i_*mdlGC45
      abb11(6)=mdlGC43**2*mdlGC29*abb11(1)
      abb11(5)=abb11(6)-abb11(5)
      abb11(5)=c1*abb11(5)
      abb11(6)=-abb11(5)*mdlGC7**2
      abb11(7)=abb11(6)*spae1e2*spbe2e1
      abb11(8)=-4.0_ki/3.0_ki*abb11(7)
      abb11(9)=spak2l3*spbk2e2
      abb11(10)=spak1l3*spbe2k1
      abb11(10)=abb11(10)-abb11(9)
      abb11(10)=spae1e2*abb11(10)
      abb11(11)=spae1k1*spbe2k1
      abb11(12)=-spae2l3*abb11(11)
      abb11(10)=abb11(12)+abb11(10)
      abb11(10)=spbl3e1*abb11(10)
      abb11(12)=-spbl3k2*spae2k2
      abb11(13)=spbl3k1*spak1e2
      abb11(12)=abb11(13)+abb11(12)
      abb11(12)=spbe2e1*abb11(12)
      abb11(13)=spbk1e1*spak1e2
      abb11(14)=-spbl3e2*abb11(13)
      abb11(12)=abb11(14)+abb11(12)
      abb11(12)=spae1l3*abb11(12)
      abb11(10)=abb11(12)+abb11(10)
      abb11(12)=abb11(2)*mdlGC7
      abb11(5)=-abb11(5)*abb11(12)**2
      abb11(10)=abb11(5)*abb11(10)
      abb11(12)=abb11(3)*abb11(4)*mdlMH**2
      abb11(14)=abb11(12)*abb11(5)
      abb11(15)=abb11(14)*spbe2k1
      abb11(16)=abb11(5)*spbe2k1
      abb11(17)=2.0_ki*abb11(16)-abb11(15)
      abb11(18)=spae1k1*spae2k2
      abb11(17)=spbk2e1*abb11(17)*abb11(18)
      abb11(19)=abb11(14)*spak1e2
      abb11(20)=abb11(5)*spak1e2
      abb11(21)=2.0_ki*abb11(20)-abb11(19)
      abb11(22)=spbk1e1*spbk2e2
      abb11(21)=spae1k2*abb11(21)*abb11(22)
      abb11(19)=-abb11(20)+abb11(19)
      abb11(20)=spae1k2*spbe2e1
      abb11(19)=abb11(19)*abb11(20)
      abb11(23)=abb11(5)*spbe2e1
      abb11(18)=-abb11(18)*abb11(23)
      abb11(18)=abb11(18)+abb11(19)
      abb11(18)=spbk2k1*abb11(18)
      abb11(15)=-abb11(16)+abb11(15)
      abb11(16)=spbk2e1*spae1e2
      abb11(15)=abb11(15)*abb11(16)
      abb11(19)=abb11(5)*spae1e2
      abb11(22)=-abb11(22)*abb11(19)
      abb11(15)=abb11(22)+abb11(15)
      abb11(15)=spak1k2*abb11(15)
      abb11(7)=-abb11(2)**4*abb11(7)
      abb11(7)=abb11(15)+abb11(18)+abb11(21)+2.0_ki*abb11(7)+abb11(17)+abb11(10)
      abb11(10)=spbe2e1*abb11(19)
      abb11(15)=abb11(6)*abb11(11)
      abb11(17)=spae2k2*abb11(15)
      abb11(18)=spbk2e1*abb11(17)
      abb11(21)=abb11(6)*abb11(13)
      abb11(22)=spbk2e2*abb11(21)
      abb11(24)=spae1k2*abb11(22)
      abb11(10)=abb11(24)-6.0_ki*abb11(10)+abb11(18)
      abb11(18)=spbl3e2*spae1l3
      abb11(11)=abb11(18)+5.0_ki*abb11(11)
      abb11(11)=abb11(5)*abb11(11)
      abb11(18)=-abb11(14)+2.0_ki*abb11(5)
      abb11(24)=-abb11(18)*spae1k2*spbk2e2
      abb11(11)=abb11(24)+abb11(11)
      abb11(24)=abb11(6)*spbk2e2
      abb11(25)=-spae1k2*abb11(24)
      abb11(25)=2.0_ki*abb11(15)+abb11(25)
      abb11(26)=spae2l3*spbl3e1
      abb11(13)=abb11(26)+5.0_ki*abb11(13)
      abb11(13)=abb11(5)*abb11(13)
      abb11(18)=-spbk2e1*spae2k2*abb11(18)
      abb11(13)=abb11(18)+abb11(13)
      abb11(18)=abb11(6)*spae2k2
      abb11(26)=-spbk2e1*abb11(18)
      abb11(26)=2.0_ki*abb11(21)+abb11(26)
      abb11(27)=-6.0_ki*abb11(5)
      abb11(28)=2.0_ki*abb11(6)
      abb11(29)=spae1l3*abb11(23)
      abb11(30)=spbl3e1*abb11(19)
      abb11(31)=-spae2l3*abb11(23)
      abb11(32)=spak2l3*abb11(22)
      abb11(31)=abb11(31)+abb11(32)
      abb11(9)=-abb11(6)*abb11(9)
      abb11(32)=abb11(6)*spbe2k1
      abb11(33)=spak1l3*abb11(32)
      abb11(9)=abb11(9)+abb11(33)
      abb11(33)=-spbl3e2*abb11(19)
      abb11(34)=spbl3k2*abb11(17)
      abb11(33)=abb11(33)+abb11(34)
      abb11(34)=-spbl3k2*abb11(18)
      abb11(35)=abb11(6)*spak1e2
      abb11(36)=spbl3k1*abb11(35)
      abb11(34)=abb11(34)+abb11(36)
      abb11(36)=abb11(14)-abb11(5)
      abb11(20)=abb11(36)*abb11(20)
      abb11(16)=abb11(36)*abb11(16)
      abb11(5)=-abb11(14)+3.0_ki*abb11(5)
      abb11(14)=spae2k2*spbe2e1*abb11(5)
      abb11(12)=abb11(12)*abb11(6)
      abb11(36)=abb11(12)*spbe2k1
      abb11(32)=abb11(36)-abb11(32)
      abb11(36)=spak1k2*abb11(32)
      abb11(37)=abb11(12)*spak1e2
      abb11(35)=abb11(37)-abb11(35)
      abb11(37)=-spbk1e1*abb11(35)
      abb11(12)=abb11(12)-abb11(6)
      abb11(5)=spbk2e2*spae1e2*abb11(5)
      abb11(35)=spbk2k1*abb11(35)
      abb11(32)=-spae1k1*abb11(32)
      abb11(38)=-spae1k1*abb11(23)
      abb11(39)=-spbk1e1*abb11(19)
      abb11(23)=spak1e2*abb11(23)
      abb11(22)=spak1k2*abb11(22)
      abb11(22)=-3.0_ki*abb11(23)+abb11(22)
      abb11(23)=-spak1k2*abb11(24)
      abb11(19)=spbe2k1*abb11(19)
      abb11(17)=spbk2k1*abb11(17)
      abb11(17)=-3.0_ki*abb11(19)+abb11(17)
      abb11(18)=-spbk2k1*abb11(18)
      R2d11=abb11(8)
      rat2 = rat2 + R2d11
      if (debug_nlo_diagrams) then
          write (logfile,*) "<result name='r2' index='11' value='", &
          & R2d11, "'/>"
      end if
   end subroutine
end module p0_gg_hhh_abbrevd11_0h0
