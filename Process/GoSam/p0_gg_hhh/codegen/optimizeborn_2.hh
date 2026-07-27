#Procedure OptimizeBorn()
#Create <born_2.txt>
#Create <born_2.dat>

Symbol diag1,...,diag8;

ExtraSymbols,vector,abb;

Local diagrams=diag1
  +diag2
  +diag3
  +diag4
  +diag5
  +diag6
  +diag7
  +diag8;

#Call borndiag2
Format O2,stats=off;
Brackets c1,...,c1;
.sort
*Format doublefortran;
#optimize diagrams;
#write <born_2.txt> "#####Abbreviations"
#write <born_2.txt> "%O"
#write <born_2.txt> "#####Diagrams"
#write <born_2.txt> "amplitude = %e",diagrams;
#write <born_2.dat> "abbrev_terms=`optimmaxvar_'"


#EndProcedure
