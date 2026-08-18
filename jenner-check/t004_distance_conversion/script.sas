/* From "Import data and Basic statistics template.sas" (InfinityYC/SAS).
   This DATA step is self-contained in the original file -- no substitution
   needed, run exactly as the author wrote it. Added a PROC PRINT so the
   run produces a visible listing of the converted values. */

/*
The DATA step consists of a group of SAS statements that begins with a DATA statement.
The DATA statement begins the process of building a SAS data set and names the data set
*/
Data Distance;
meter = 1;
cm = 1 * 100;
run;

proc print data=Distance;
run;
