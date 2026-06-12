/*Tyler Edwards*/
/*4-18-2019*/
/*PROJECT - Linear regression predicting PS_HAM27 (psychiatric symptom score)*/
/* External libname replaced with inline mock data matching the variable structure */

data coke;
	input PATNO PS_HAM27 PS_HAM17 ZM0 PSBDI PSGSI HAM27 BDI GSI M0ASIPS @@;
	datalines;
1 12 10 0.5 8 0.4 11 7 0.3 0.6
2 18 16 0.8 14 0.6 17 13 0.5 0.8
3  8  7 0.3  6 0.2  8  5 0.1 0.3
4 22 20 1.1 18 0.8 21 16 0.7 1.0
5 15 13 0.7 11 0.5 14 10 0.4 0.7
6 25 23 1.3 20 0.9 24 18 0.8 1.2
7  5  4 0.2  3 0.1  5  3 0.1 0.2
8 30 27 1.5 24 1.1 29 22 1.0 1.4
9 10  9 0.4  7 0.3 10  6 0.2 0.4
10 20 18 0.9 15 0.7 19 14 0.6 0.9
11 14 12 0.6 10 0.4 13  9 0.3 0.6
12 28 25 1.4 22 1.0 27 20 0.9 1.3
13  7  6 0.3  4 0.2  7  4 0.1 0.3
14 17 15 0.8 13 0.5 16 11 0.5 0.8
15 23 21 1.1 18 0.8 22 17 0.7 1.0
;
run;

proc means data = coke;
	var PS_HAM27;
run;

proc corr data = coke;
	var PS_HAM27 PS_HAM17 ZM0 PSBDI PSGSI HAM27 BDI GSI M0ASIPS;
run;

/* Final model: predictors with |r| > .4 */
proc corr data = coke;
	var PS_HAM27 PS_HAM17 ZM0 PSBDI PSGSI HAM27 BDI GSI M0ASIPS;
run;

proc reg data = coke;
	model PS_HAM27 = PS_HAM17 ZM0 PSBDI PSGSI HAM27 BDI GSI M0ASIPS;
run;

/* Reduced model - best subset */
proc reg data = coke;
	model PS_HAM27 = PS_HAM17 HAM27 M0ASIPS ZM0;
run;

proc glm data = coke;
	model PS_HAM27 = PS_HAM17 HAM27 M0ASIPS ZM0;
run;
