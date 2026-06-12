/*Tyler Edwards*/
/*2-14-2019*/
/*H.W.4 - Problem 6.7: Random rank assignment and data merging*/

/*14.6 - Temperature tracking data merge*/
data TEMP;
	if _N_ = 1 then DATE = "01JAN2004"D;
	else DATE + 1;
	format DATE MMDDYY10.;
	input T @@;
datalines;
30 32 28 26 25 12 18 20 22 24 36 38 38 39 44
;
run;

data MI;
	if _N_ = 1 then DATE = "01JAN2004"D;
	else DATE + 1;
	format DATE MMDDYY10.;
	input T @@;
datalines;
9 7 11 12 15 23 20 18 8 9 13 12 14 13 14
;
run;

proc sort data=temp;
	by DATE;
run;
proc sort data=MI;
	by DATE;
run;

data BOTH;
	merge temp MI;
	by DATE;
run;

proc print data=BOTH;
	title "Merged Temperature Data";
run;

/*14.10 - Merge to update prices*/
data PRICES;
	input PART_NUMBER QUANTITY PRICE @@;
datalines;
100 23 29.95 102 12 9.95 103 21 15.99 123 9 119.95 113 40 56.66
111 55 39.95 105 500 .59
;

data upPRICES;
	input PART_NUMBER QUANTITY PRICE @@;
datalines;
103 31 18.99 111 45 29.95 113 35 56.66 123 9 129.96
;
run;

proc sort data=PRICES;
	by PART_NUMBER;
run;
proc sort data=upPRICES;
	by PART_NUMBER;
run;

data newPRICES;
	merge PRICES upPRICES;
	by PART_NUMBER;
run;

proc print data=newPRICES;
run;
