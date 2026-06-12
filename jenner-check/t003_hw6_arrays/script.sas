/*Tyler Edwards*/
/*3-28-2019*/
/*H.W.6 - Array processing*/

/*15.2 - Convert Fahrenheit to Celsius using arrays*/
data TEMPERATURE;
	input TF1-TF10 TC1-TC10;
	array TC(10) TC1-TC10;
	do i = 1 to 10;
		TC(i) = 5/9*(TC(i) - 32);
	drop i;
	end;
	datalines;
32 212 -40 10 20 30 40 50 60 70    32 212 -40 10 20 30 40 50 60 70
-10 0 10 20 30 40 50 60 70 80      -10 0 10 20 30 40 50 60 70 80
;

proc print data = TEMPERATURE NOOBS;
	TITLE "Listing of Data Set TEMPERATURE";
run;

/*15.3 - Replace sentinel values with missing*/
data OLDMISS;
	input A B C X1-X3 Y1-Y3;
	array v(9) A B C X1-X3 Y1-Y3;
	do i = 1 to 9;
		if v(i) = 999 then v(i) = .;
		else if v(i) = 777 then v(i) = .;
	end;
	drop i;
datalines;
1 2 3 4 5 6 7 8 9
999 4 999 999 5 999 777 7 7
;

proc print data = OLDMISS NOOBS;
	title "Missing Value Replacement";
run;

/*15.8 - Convert minutes to hours using arrays*/
data EXPER;
	input TIME0-TIME4;
datalines;
100 200 300 400 500
55 110 130 150 170
;

data EXPERmin;
	set EXPER;
	array MINv(5) TIME0 - TIME4;
	do i = 1 to 5;
		MINv(i) = round(MINv(i)/ 60, .1);
	end;
	drop i;
run;

proc print data = EXPERmin NOOBS;
	title "Times Converted to Hours";
run;
