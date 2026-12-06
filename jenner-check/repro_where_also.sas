/* Simulated rows with the variable names from finalsub (1).sas; not the real metadata.csv. */
data metadata;
  input id revenue popularity budget release_date :date9.;
  format release_date date9.;
  datalines;
1 100 5 50 01JAN1995
2 0 3 10 01JAN1996
3 200 0 20 01JAN1997
4 300 7 0 01JAN1998
5 400 9 80 .
6 500 2 60 01JAN2001
7 0 0 0 01JAN2002
8 250 4 30 01JAN2003
;
run;

/* As written: the second WHERE replaces the first */
data metkey_before;
  set metadata;
  where revenue>0 and popularity>0 and budget>0;
  where release_date is not missing;
run;

/* With WHERE ALSO: both conditions apply */
data metkey_after;
  set metadata;
  where revenue>0 and popularity>0 and budget>0;
  where also release_date is not missing;
run;

proc sql;
  select 'as written' as version, count(*) as rows,
         sum(revenue<=0 or popularity<=0 or budget<=0) as rows_with_zero_value
    from metkey_before
  union all
  select 'where also', count(*), sum(revenue<=0 or popularity<=0 or budget<=0)
    from metkey_after;
quit;
