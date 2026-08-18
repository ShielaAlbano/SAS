/* Adapted from Standardize_Tire_Sizes.sas (Step 1 of the repo's cleaning pipeline).
   Source used inline mock data for tire_data in place of the caller's real
   dataset; the transformation logic below is unmodified from upstream. */

data tire_data;
    input tire_id $ tire_size $20.;
    datalines;
T001 195/65r15
T002 205-55R16.
T003 __225/45r17__
T004 175 65 R14
T005 235/40R18
T006 185/60r15!
T007 215/55R17
T008 165/70r13.
;
run;

/* Step 1: Load the dataset and standardize tire sizes */
data tire_data_cleaned;
    set tire_data;

    /* Convert tire size to uppercase and remove any unwanted characters */
    tire_size = upcase(compress(tire_size, 'abcdefghijklmnopqrstuvwxyz~`!@#$%^&*()_+|}{[]\\:;<>,.?/'));

    /* Remove leading and trailing spaces */
    tire_size = strip(tire_size);
run;

proc print data=tire_data_cleaned noobs;
    var tire_id tire_size;
run;

/* Importance:
   Ensures that tire sizes are consistently formatted, preventing issues in matching or analysis.
*/
