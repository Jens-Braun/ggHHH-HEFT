module     version
   implicit none
   ! The version of Form used for code generation
   integer, parameter, dimension(2) :: formversion = (/4, 2/)
   ! The version of GoSam used for code generation
   integer, parameter, dimension(2) :: gosamversion = (/3, 0/)
   ! The SVN revision of GoSam used for code generation
   integer, parameter :: gosamrevision = int(z'2192610')
end module version
