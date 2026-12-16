data content;
input batch calcium;
datalines;
1 23.46
1 23.48
1 23.56
1 23.39
1 23.40
2 23.59
2 23.46
2 23.42
2 23.49
2 23.50
3 23.51
3 23.64
3 23.52
3 23.49
4 23.28
4 23.40
4 23.37
4 23.46
4 23.39
5 23.29
5 23.46
5 23.37
5 23.32
5 23.38
;
proc glm data=content;
class batch;
model calcium= batch;
random batch;
output out=contentfit p=yhat r=resid;
proc varcomp;
class batch;
model calcium=batch;
proc univariate data=contentfit plot normal;
var resid;
run;

