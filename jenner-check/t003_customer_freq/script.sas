/* Adapted from "Import data and Basic statistics template.sas" (InfinityYC/SAS).
   Same substitution as t001/t002: `customer` is supplied here via an inline
   DATA step standing in for the original PROC IMPORT (which reads a local
   placeholder xlsx path not present in the repo). The PROC FREQ call below
   is the author's own statement, unmodified. */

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

proc freq data = customer;
table Age;
run;
