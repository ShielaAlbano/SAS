/* Adapted from Remove_Duplicate_Records.sas (Step 2 of the repo's cleaning pipeline).
   Source used inline mock data for tire_data_cleaned with a few duplicate
   tire_id rows at different last_updated timestamps; the PROC SORT logic
   below is unmodified from upstream. */

data tire_data_cleaned;
    input tire_id $ last_updated :date9. tire_size $10.;
    format last_updated date9.;
    datalines;
T001 01JAN2024 195/65R15
T002 03JAN2024 205/55R16
T001 15FEB2024 195/65R15
T003 10JAN2024 225/45R17
T002 20FEB2024 205/55R16
T003 05MAR2024 225/45R17
T003 05MAR2024 225/45R17
;
run;

/* Step 2: Deduplicate records by keeping the most recent entry for each tire_id */
proc sort data=tire_data_cleaned nodupkey;
    by tire_id descending last_updated; /* Retain the most recent entry based on last_updated */
run;

proc print data=tire_data_cleaned noobs;
    var tire_id last_updated tire_size;
run;

/* Importance:
   Removes redundant data while retaining the most accurate and recent records.
*/
