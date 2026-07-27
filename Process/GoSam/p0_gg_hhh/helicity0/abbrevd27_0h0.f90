module     p0_gg_hhh_abbrevd27_0h0
   use config, only: ki
   use p0_gg_hhh_kinematics, only: epstensor
   use p0_gg_hhh_globalsh0
   implicit none
   private
   complex(ki), dimension(43), public :: abb27
   complex(ki), public :: R2d27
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
      abb27(1)=1.0_ki/(-mdlMH**2+es34+i_*mdlMH*mdlWH)
      abb27(2)=sqrt(mdlMT**2-i_*mdlMT*mdlWT)
      abb27(3)=1.0_ki/spak2l3
      abb27(4)=1.0_ki/spbl3k2
      abb27(5)=1.0_ki/spak2l4
      abb27(6)=1.0_ki/spbl4k2
      abb27(7)=mdlGC43*i_*mdlGC45
      abb27(8)=mdlGC43**2*mdlGC29*abb27(1)
      abb27(7)=abb27(8)-abb27(7)
      abb27(7)=abb27(7)*c1*mdlGC7**2
      abb27(8)=-5.0_ki/3.0_ki*spae1e2*abb27(7)*spbe2e1
      abb27(9)=spbl4k1*spae2l4
      abb27(10)=spbl3k1*spae2l3
      abb27(9)=abb27(9)+abb27(10)
      abb27(10)=abb27(7)*spae1k1
      abb27(11)=abb27(2)**2
      abb27(12)=abb27(10)*abb27(11)
      abb27(13)=abb27(12)*abb27(9)
      abb27(14)=abb27(6)*abb27(5)
      abb27(15)=abb27(4)*abb27(3)
      abb27(14)=abb27(14)+abb27(15)
      abb27(14)=abb27(14)*mdlMH**2
      abb27(15)=abb27(10)*abb27(14)
      abb27(16)=-abb27(10)+abb27(15)
      abb27(17)=abb27(11)*spae2k2
      abb27(16)=spbk2k1*abb27(17)*abb27(16)
      abb27(18)=2.0_ki*abb27(7)
      abb27(19)=abb27(18)*spae1e2
      abb27(20)=abb27(2)**4*abb27(19)
      abb27(13)=abb27(20)+abb27(16)+abb27(13)
      abb27(13)=spbe2e1*abb27(13)
      abb27(16)=spbl4e1*spae2l4
      abb27(20)=-spbl3e1*spae2l3
      abb27(20)=abb27(20)-abb27(16)
      abb27(20)=abb27(12)*abb27(20)
      abb27(21)=-spbk2e1*abb27(17)*abb27(15)
      abb27(20)=abb27(21)+abb27(20)
      abb27(20)=spbe2k1*abb27(20)
      abb27(21)=spae1l4*spbl4e2
      abb27(22)=spae1l3*spbl3e2
      abb27(23)=abb27(22)+abb27(21)
      abb27(24)=abb27(7)*spbk1e1
      abb27(25)=abb27(24)*abb27(11)
      abb27(26)=-abb27(25)*abb27(23)
      abb27(27)=abb27(24)*abb27(14)
      abb27(28)=abb27(11)*spbk2e2
      abb27(29)=-spae1k2*abb27(28)*abb27(27)
      abb27(26)=abb27(29)+abb27(26)
      abb27(26)=spak1e2*abb27(26)
      abb27(29)=spak1l4*spbl4e2
      abb27(30)=spak1l3*spbl3e2
      abb27(29)=abb27(29)+abb27(30)
      abb27(30)=abb27(25)*spae1e2
      abb27(31)=abb27(30)*abb27(29)
      abb27(32)=-abb27(24)+abb27(27)
      abb27(32)=spak1k2*spae1e2*abb27(28)*abb27(32)
      abb27(33)=2.0_ki*abb27(11)
      abb27(34)=abb27(14)*abb27(33)
      abb27(35)=abb27(7)*spbk2e2
      abb27(36)=abb27(35)*abb27(34)
      abb27(28)=abb27(28)*abb27(7)
      abb27(28)=abb27(36)-abb27(28)
      abb27(36)=abb27(28)*spae1k2
      abb27(37)=abb27(16)*abb27(36)
      abb27(38)=abb27(7)*spae2k2
      abb27(34)=abb27(38)*abb27(34)
      abb27(17)=abb27(17)*abb27(7)
      abb27(17)=abb27(34)-abb27(17)
      abb27(34)=abb27(17)*spbk2e1
      abb27(33)=abb27(33)*abb27(7)
      abb27(16)=abb27(16)*abb27(33)
      abb27(16)=abb27(34)+abb27(16)
      abb27(34)=abb27(16)*abb27(21)
      abb27(39)=spae2l3*abb27(36)
      abb27(40)=abb27(33)*spae2l3
      abb27(21)=abb27(40)*abb27(21)
      abb27(21)=abb27(39)+abb27(21)
      abb27(21)=spbl3e1*abb27(21)
      abb27(39)=abb27(40)*spbl3e1
      abb27(16)=abb27(16)+abb27(39)
      abb27(22)=abb27(16)*abb27(22)
      abb27(13)=abb27(26)+abb27(20)+abb27(22)+abb27(21)+abb27(34)+abb27(37)+abb&
      &27(32)+abb27(13)+abb27(31)
      abb27(20)=-1.0_ki+abb27(14)
      abb27(21)=spak1k2*abb27(20)*abb27(24)*spbk2e2
      abb27(7)=abb27(7)*abb27(11)
      abb27(11)=spbe2e1*abb27(7)
      abb27(11)=abb27(21)+4.0_ki*abb27(11)
      abb27(11)=spae1e2*abb27(11)
      abb27(22)=abb27(24)*spae1e2
      abb27(26)=abb27(22)*abb27(29)
      abb27(31)=abb27(10)*spbe2e1
      abb27(32)=abb27(31)*abb27(9)
      abb27(20)=spbk2k1*abb27(20)*abb27(10)*spae2k2
      abb27(34)=spbe2e1*abb27(20)
      abb27(11)=abb27(34)+abb27(32)+abb27(26)+abb27(11)
      abb27(26)=spbe2e1*abb27(19)
      abb27(23)=abb27(33)*abb27(23)
      abb27(32)=-spbe2k1*abb27(12)
      abb27(23)=abb27(32)+abb27(36)+abb27(23)
      abb27(23)=2.0_ki*abb27(23)
      abb27(25)=-spak1e2*abb27(25)
      abb27(16)=abb27(25)+abb27(16)
      abb27(16)=2.0_ki*abb27(16)
      abb27(7)=8.0_ki*abb27(7)
      abb27(25)=abb27(24)*abb27(29)
      abb27(21)=abb27(21)+abb27(25)
      abb27(25)=-spbe2e1*abb27(33)
      abb27(25)=abb27(25)-abb27(21)
      abb27(25)=spae2l4*abb27(25)
      abb27(32)=abb27(18)*spbe2e1
      abb27(34)=-spae2l4*abb27(32)
      abb27(36)=abb27(10)*abb27(9)
      abb27(33)=abb27(33)*spae1e2
      abb27(20)=abb27(36)+abb27(33)+abb27(20)
      abb27(33)=-spbl4e2*abb27(20)
      abb27(36)=-spbl4e2*abb27(19)
      abb27(37)=abb27(18)*spae2l4
      abb27(39)=spbl4e2*abb27(37)
      abb27(21)=-spae2l3*abb27(21)
      abb27(40)=-spbe2e1*abb27(40)
      abb27(21)=abb27(40)+abb27(21)
      abb27(32)=-spae2l3*abb27(32)
      abb27(18)=abb27(18)*spae2l3
      abb27(40)=spbl4e2*abb27(18)
      abb27(20)=-spbl3e2*abb27(20)
      abb27(19)=-spbl3e2*abb27(19)
      abb27(37)=spbl3e2*abb27(37)
      abb27(18)=spbl3e2*abb27(18)
      abb27(27)=spae2k2*abb27(27)
      abb27(29)=-abb27(27)*abb27(29)
      abb27(17)=-spbe2e1*abb27(17)
      abb27(17)=abb27(17)+abb27(29)
      abb27(29)=2.0_ki*abb27(38)
      abb27(29)=abb27(29)*abb27(14)
      abb27(29)=abb27(29)-abb27(38)
      abb27(38)=-spbe2e1*abb27(29)
      abb27(41)=spbl4e2*abb27(29)
      abb27(29)=spbl3e2*abb27(29)
      abb27(15)=spbk2e2*abb27(15)
      abb27(9)=-abb27(15)*abb27(9)
      abb27(28)=-spae1e2*abb27(28)
      abb27(9)=abb27(28)+abb27(9)
      abb27(28)=2.0_ki*abb27(35)
      abb27(14)=abb27(28)*abb27(14)
      abb27(14)=abb27(14)-abb27(35)
      abb27(28)=-spae1e2*abb27(14)
      abb27(35)=spae2l4*abb27(14)
      abb27(14)=spae2l3*abb27(14)
      abb27(12)=spbe2e1*abb27(12)
      abb27(42)=-spbl4e2*abb27(10)
      abb27(10)=-spbl3e2*abb27(10)
      abb27(43)=-spae2l4*abb27(24)
      abb27(24)=-spae2l3*abb27(24)
      R2d27=abb27(8)
      rat2 = rat2 + R2d27
      if (debug_nlo_diagrams) then
          write (logfile,*) "<result name='r2' index='27' value='", &
          & R2d27, "'/>"
      end if
   end subroutine
end module p0_gg_hhh_abbrevd27_0h0
