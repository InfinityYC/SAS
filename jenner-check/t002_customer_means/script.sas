/* Adapted from "Import data and Basic statistics template.sas" (InfinityYC/SAS).
   Same substitution as t001: the original PROC MEANS call runs against
   `customer`, which the template builds via PROC IMPORT from a local
   placeholder xlsx path. This bundle supplies the same small `customer`
   dataset via an inline DATA step and then runs the author's PROC MEANS
   statement unmodified, including the NMISS/percentile options they chose. */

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

/*To count the number of missing numeric values, you can use NMISS function.*/
/* p1 1st percentile*/
proc means Data = customer NMiss p1 p99;
run;
