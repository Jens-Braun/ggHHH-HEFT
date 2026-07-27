#Procedure    shiftmomenta(DIAG,WRAP)
* vim: ts=3:sw=3:expandtab:syntax=form
   #Switch `DIAG'
*---#[ Diagram Group 0:
  #Case 71
     #If `WRAP'
        Multiply replace_( p1 , - Q - qshift * fshift(-k2+k5) );
     #Else
        Multiply replace_( p1 , - Q - (-k2+k5) );
     #EndIf
     #Break
*---#] Diagram Group 0:
*---#[ Diagram Group 1:
  #Case 23
     #If `WRAP'
        Multiply replace_( p1 , - Q - qshift * fshift(-k2+k4+k5) );
     #Else
        Multiply replace_( p1 , - Q - (-k2+k4+k5) );
     #EndIf
     #Break
  #Case 59
     #If `WRAP'
        Multiply replace_( p1 , - Q - qshift * fshift(-k2+k4+k5) );
     #Else
        Multiply replace_( p1 , - Q - (-k2+k4+k5) );
     #EndIf
     #Break
*---#] Diagram Group 1:
*---#[ Diagram Group 2:
  #Case 69
     #If `WRAP'
        Multiply replace_( p1 , + Q - qshift * fshift(k3+k5) );
     #Else
        Multiply replace_( p1 , + Q - (k3+k5) );
     #EndIf
     #Break
*---#] Diagram Group 2:
*---#[ Diagram Group 3:
  #Case 63
     #If `WRAP'
        Multiply replace_( p1 , - Q - qshift * fshift(-k2+k4+k5) );
     #Else
        Multiply replace_( p1 , - Q - (-k2+k4+k5) );
     #EndIf
     #Break
*---#] Diagram Group 3:
*---#[ Diagram Group 4:
  #Case 9
     #If `WRAP'
        Multiply replace_( p1 , + Q - qshift * fshift(k3+k4+k5) );
     #Else
        Multiply replace_( p1 , + Q - (k3+k4+k5) );
     #EndIf
     #Break
  #Case 49
     #If `WRAP'
        Multiply replace_( p1 , + Q - qshift * fshift(k3+k4+k5) );
     #Else
        Multiply replace_( p1 , + Q - (k3+k4+k5) );
     #EndIf
     #Break
*---#] Diagram Group 4:
*---#[ Diagram Group 5:
  #Case 7
     #If `WRAP'
        Multiply replace_( p1 , + Q - qshift * fshift(k3+k4+k5) );
     #Else
        Multiply replace_( p1 , + Q - (k3+k4+k5) );
     #EndIf
     #Break
  #Case 11
     #If `WRAP'
        Multiply replace_( p1 , + Q - qshift * fshift(k3+k4+k5) );
     #Else
        Multiply replace_( p1 , + Q - (k3+k4+k5) );
     #EndIf
     #Break
  #Case 43
     #If `WRAP'
        Multiply replace_( p1 , + Q - qshift * fshift(k3+k4+k5) );
     #Else
        Multiply replace_( p1 , + Q - (k3+k4+k5) );
     #EndIf
     #Break
*---#] Diagram Group 5:
*---#[ Diagram Group 6:
  #Case 27
     #If `WRAP'
        Multiply replace_( p1 , + Q - qshift * fshift(k3+k4) );
     #Else
        Multiply replace_( p1 , + Q - (k3+k4) );
     #EndIf
     #Break
  #Case 65
     #If `WRAP'
        Multiply replace_( p1 , - Q - qshift * fshift(-k2+k5) );
     #Else
        Multiply replace_( p1 , - Q - (-k2+k5) );
     #EndIf
     #Break
*---#] Diagram Group 6:
*---#[ Diagram Group 7:
  #Case 25
     #If `WRAP'
        Multiply replace_( p1 , - Q - qshift * fshift(-k2+k3+k5) );
     #Else
        Multiply replace_( p1 , - Q - (-k2+k3+k5) );
     #EndIf
     #Break
  #Case 61
     #If `WRAP'
        Multiply replace_( p1 , + Q - qshift * fshift(k4) );
     #Else
        Multiply replace_( p1 , + Q - (k4) );
     #EndIf
     #Break
*---#] Diagram Group 7:
*---#[ Diagram Group 8:
  #Case 51
     #If `WRAP'
        Multiply replace_( p1 , + Q - qshift * fshift(k3+k4+k5) );
     #Else
        Multiply replace_( p1 , + Q - (k3+k4+k5) );
     #EndIf
     #Break
*---#] Diagram Group 8:
*---#[ Diagram Group 9:
  #Case 1
     #If `WRAP'
        Multiply replace_( p1 , + Q - qshift * fshift(k3+k4+k5) );
     #Else
        Multiply replace_( p1 , + Q - (k3+k4+k5) );
     #EndIf
     #Break
  #Case 5
     #If `WRAP'
        Multiply replace_( p1 , + Q - qshift * fshift(k3+k4+k5) );
     #Else
        Multiply replace_( p1 , + Q - (k3+k4+k5) );
     #EndIf
     #Break
  #Case 13
     #If `WRAP'
        Multiply replace_( p1 , + Q - qshift * fshift(k3+k4+k5) );
     #Else
        Multiply replace_( p1 , + Q - (k3+k4+k5) );
     #EndIf
     #Break
  #Case 37
     #If `WRAP'
        Multiply replace_( p1 , + Q - qshift * fshift(k3+k4+k5) );
     #Else
        Multiply replace_( p1 , + Q - (k3+k4+k5) );
     #EndIf
     #Break
*---#] Diagram Group 9:
*---#[ Diagram Group 10:
  #Case 45
     #If `WRAP'
        Multiply replace_( p1 , + Q - qshift * fshift(k3+k4+k5) );
     #Else
        Multiply replace_( p1 , + Q - (k3+k4+k5) );
     #EndIf
     #Break
*---#] Diagram Group 10:
*---#[ Diagram Group 11:
  #Case 15
     #If `WRAP'
        Multiply replace_( p1 , + Q - qshift * fshift(k3+k4+k5) );
     #Else
        Multiply replace_( p1 , + Q - (k3+k4+k5) );
     #EndIf
     #Break
  #Case 39
     #If `WRAP'
        Multiply replace_( p1 , + Q - qshift * fshift(k3+k4+k5) );
     #Else
        Multiply replace_( p1 , + Q - (k3+k4+k5) );
     #EndIf
     #Break
*---#] Diagram Group 11:
   #Default
      #Message No Such Loop Diagram: `DIAG'
      #Terminate 1
   #EndSwitch
#EndProcedure
