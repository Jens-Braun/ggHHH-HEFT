#Procedure borndiag2
Id diag1  =  - 1/4*TR^-1*c1*es12*spae1e2*spbe2e1*mdlGC22;

Id diag2  =  - 1/4/( - mdlMH^2 + es12 + i_*mdlMH*mdlWH)*i_*TR^-1*c1*es12*
      spae1e2*spbe2e1*mdlGC25*mdlGC30;

Id diag3  =  - 1/4/( - mdlMH^2 + es45 + i_*mdlMH*mdlWH)*i_*TR^-1*c1*es12*
      spae1e2*spbe2e1*mdlGC26*mdlGC29;

Id diag4  =  - 1/4/(2*mdlMH^2 - es34 - es45 + es12 + i_*mdlMH*mdlWH)*i_*TR^-1*
      c1*es12*spae1e2*spbe2e1*mdlGC26*mdlGC29;

Id diag5  =  - 1/4/( - mdlMH^2 + es34 + i_*mdlMH*mdlWH)*i_*TR^-1*c1*es12*
      spae1e2*spbe2e1*mdlGC26*mdlGC29;

Id diag6  = 1/4/( - mdlMH^2 + es12 + i_*mdlMH*mdlWH)/( - mdlMH^2 + es45 + i_*
      mdlMH*mdlWH)*TR^-1*c1*es12*spae1e2*spbe2e1*mdlGC29^2*mdlGC30;

Id diag7  = 1/4/( - mdlMH^2 + es12 + i_*mdlMH*mdlWH)/(2*mdlMH^2 - es34 - es45
       + es12 + i_*mdlMH*mdlWH)*TR^-1*c1*es12*spae1e2*spbe2e1*mdlGC29^2*
      mdlGC30;

* dummy file
Id diag8  = 1/4/( - mdlMH^2 + es12 + i_*mdlMH*mdlWH)/( - mdlMH^2 + es34 + i_*
      mdlMH*mdlWH)*TR^-1*c1*es12*spae1e2*spbe2e1*mdlGC29^2*mdlGC30;

#EndProcedure
