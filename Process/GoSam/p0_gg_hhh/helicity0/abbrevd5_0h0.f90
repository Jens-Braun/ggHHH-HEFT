module     p0_gg_hhh_abbrevd5_0h0
   use config, only: ki
   use p0_gg_hhh_kinematics, only: epstensor
   use p0_gg_hhh_globalsh0
   implicit none
   private
   complex(ki), dimension(34), public :: abb5
   complex(ki), public :: R2d5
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
      abb5(1)=1.0_ki/(-mdlMH**2+es45+i_*mdlMH*mdlWH)
      abb5(2)=sqrt(mdlMT**2-i_*mdlMT*mdlWT)
      abb5(3)=1.0_ki/spak2l3
      abb5(4)=1.0_ki/spbl3k2
      abb5(5)=mdlGC43*i_*mdlGC45
      abb5(6)=mdlGC43**2*mdlGC29*abb5(1)
      abb5(5)=abb5(6)-abb5(5)
      abb5(5)=c1*abb5(5)
      abb5(6)=-abb5(5)*mdlGC7**2
      abb5(7)=abb5(6)*spbe2e1
      abb5(8)=-4.0_ki/3.0_ki*spae1e2*abb5(7)
      abb5(9)=spbl3k1*spak1e2
      abb5(10)=spbl3k2*spae2k2
      abb5(9)=abb5(9)-abb5(10)
      abb5(11)=spae1l3*spbe2e1
      abb5(12)=-abb5(11)*abb5(9)
      abb5(13)=spbl3e2*spae1l3
      abb5(14)=spbk1e1*spak1e2
      abb5(15)=abb5(14)*abb5(13)
      abb5(16)=spae2l3*spbl3e1
      abb5(17)=spae1k1*spbe2k1
      abb5(18)=abb5(17)*abb5(16)
      abb5(19)=abb5(3)*abb5(4)*mdlMH**2
      abb5(20)=abb5(19)*spae1k2
      abb5(21)=spbe2e1*spak1e2
      abb5(22)=-abb5(21)*spbk2k1*abb5(20)
      abb5(12)=abb5(22)+abb5(18)+abb5(15)+abb5(12)
      abb5(15)=abb5(2)*mdlGC7
      abb5(5)=-abb5(5)*abb5(15)**2
      abb5(12)=abb5(5)*abb5(12)
      abb5(15)=spae1k2*spbk2e2
      abb5(18)=abb5(15)*abb5(14)
      abb5(22)=spbk2e1*spae2k2
      abb5(23)=abb5(22)*abb5(17)
      abb5(18)=abb5(18)+abb5(23)
      abb5(23)=abb5(19)+1.0_ki
      abb5(23)=abb5(23)*abb5(5)
      abb5(24)=abb5(23)*abb5(18)
      abb5(25)=spak1l3*spbe2k1
      abb5(26)=spak2l3*spbk2e2
      abb5(25)=abb5(25)-abb5(26)
      abb5(27)=-spbl3e1*abb5(25)
      abb5(28)=spak1k2*spbe2k1
      abb5(29)=abb5(19)*spbk2e1
      abb5(30)=-abb5(29)*abb5(28)
      abb5(27)=abb5(30)+abb5(27)
      abb5(27)=abb5(5)*abb5(27)
      abb5(7)=-abb5(2)**4*abb5(7)
      abb5(7)=2.0_ki*abb5(7)+abb5(27)
      abb5(7)=spae1e2*abb5(7)
      abb5(7)=abb5(7)+abb5(12)+abb5(24)
      abb5(12)=abb5(6)*abb5(18)
      abb5(18)=abb5(5)*spae1e2
      abb5(24)=spbe2e1*abb5(18)
      abb5(12)=-6.0_ki*abb5(24)+abb5(12)
      abb5(13)=-abb5(13)+4.0_ki*abb5(17)
      abb5(13)=abb5(5)*abb5(13)
      abb5(24)=-abb5(23)*abb5(15)
      abb5(13)=abb5(24)+abb5(13)
      abb5(15)=2.0_ki*abb5(17)-abb5(15)
      abb5(15)=abb5(6)*abb5(15)
      abb5(16)=-abb5(16)+4.0_ki*abb5(14)
      abb5(16)=abb5(5)*abb5(16)
      abb5(23)=-abb5(23)*abb5(22)
      abb5(16)=abb5(23)+abb5(16)
      abb5(22)=2.0_ki*abb5(14)-abb5(22)
      abb5(22)=abb5(6)*abb5(22)
      abb5(23)=-6.0_ki*abb5(5)
      abb5(24)=-2.0_ki*abb5(6)
      abb5(11)=-abb5(5)*abb5(11)
      abb5(27)=-spbl3e1*abb5(18)
      abb5(30)=abb5(5)*spbe2e1
      abb5(31)=spae2l3*abb5(30)
      abb5(32)=abb5(6)*abb5(14)
      abb5(26)=-abb5(26)*abb5(32)
      abb5(26)=abb5(31)+abb5(26)
      abb5(25)=-abb5(6)*abb5(25)
      abb5(31)=spbl3e2*abb5(18)
      abb5(33)=abb5(6)*abb5(17)
      abb5(10)=-abb5(10)*abb5(33)
      abb5(10)=abb5(31)+abb5(10)
      abb5(9)=-abb5(6)*abb5(9)
      abb5(20)=-abb5(30)*abb5(20)
      abb5(29)=-abb5(18)*abb5(29)
      abb5(30)=abb5(19)+2.0_ki
      abb5(30)=abb5(30)*abb5(5)
      abb5(31)=spae2k2*spbe2e1*abb5(30)
      abb5(19)=abb5(19)*abb5(6)
      abb5(28)=-abb5(19)*abb5(28)
      abb5(14)=abb5(14)*abb5(19)
      abb5(30)=spbk2e2*spae1e2*abb5(30)
      abb5(34)=-spbk2k1*spak1e2*abb5(19)
      abb5(17)=abb5(17)*abb5(19)
      abb5(5)=-2.0_ki*abb5(5)*abb5(21)
      abb5(18)=-2.0_ki*spbe2k1*abb5(18)
      R2d5=abb5(8)
      rat2 = rat2 + R2d5
      if (debug_nlo_diagrams) then
          write (logfile,*) "<result name='r2' index='5' value='", &
          & R2d5, "'/>"
      end if
   end subroutine
end module p0_gg_hhh_abbrevd5_0h0
