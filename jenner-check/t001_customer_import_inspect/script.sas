/* Adapted from "Import data and Basic statistics template.sas" (InfinityYC/SAS).
   The original PROC IMPORT reads DATA.xlsx from a local placeholder path
   ("Path to DATA.xlsx"); that file isn't in the repo, so this bundle builds
   the same `customer` dataset the rest of the script expects (it references
   a `customer` table and an `Age` column) with a small inline DATA step,
   then runs the two inspection steps exactly as written. */

data customer;
  input CustomerID Age Region $ Spend;
  datalines;
1 34 East   120.50
2 45 West   88.00
3 29 East   210.75
4 51 South  45.25
5 38 North  132.00
6 62 West   19.99
7 41 East   175.30
8 27 South  95.60
9 56 North  60.00
10 33 West  144.20
;
run;

/*show first 50 observcations of Data*/
proc print data= customer(obs=50);
run;

/*It is used to get basic details about the data, such as the number of records variables and variable types*/
proc contents data = customer;
run;
