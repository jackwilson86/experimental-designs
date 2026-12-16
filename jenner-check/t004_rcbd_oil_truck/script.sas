data engine;
input oil truck fuel;
datalines;
1 1 .5
1 2 .634
1 3 .487
1 4 .329 
1 5 .512
2 1 .535
2 2 .675
2 3 .520
2 4 .435
2 5 .540
3 1 .513
3 2 .595
3 3 .488
3 4 .4
3 5 .51
;
proc glm;
class oil truck;
model fuel= oil truck;
means oil/lsd cldiff;
output out=enginefit p=yhat r=resid;
proc univariate data=enginefit plot normal;
var resid;
proc plot;
plot resid*yhat;
run;
