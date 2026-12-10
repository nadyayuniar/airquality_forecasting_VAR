/* Simulated stand-in for the air-quality workbook (CO, PM10, NO2); the
   original PROC IMPORT of the xlsx file is replaced by this DATA step. */
data datav;
  call streaminit(42);
  do t=1 to 100;
    CO = 1 + 0.5*sin(t/6) + rand('normal',0,0.2);
    PM10 = 40 + 8*cos(t/5) + rand('normal',0,3);
    NO2 = 20 + 4*sin(t/4) + rand('normal',0,2);
    output;
  end;
  drop t;
run;

proc varmax data=datav;
model CO PM10 NO2 / p=1
lagmax=60 noint minic=(p=60) method=ls
print=(corry parcoef pcorr pcancorr roots diagnose);
output lead=1488 out=resi;
run;
proc export data=resi
	outfile='./resid_before.xlsx'
	dbms=xlsx replace;
run;