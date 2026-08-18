/* Adapted from Standardize_Region_Names.sas (Step 5 of the repo's cleaning
   pipeline). Source used inline mock data for tire_data_validated with the
   region-name variants the SELECT/WHEN block is written to catch, plus one
   value that should fall through to "Unknown"; the standardization logic
   below is unmodified from upstream. */

data tire_data_validated;
    input tire_id $ region $20.;
    datalines;
T001 North_Zone
T002 Northern
T003 South Zone
T004 Southern
T005 Eastern_Region
T006 East_Zone
T007 Western_Region
T008 West_Zone
T009 Central
;
run;

data tire_data_validated;
    set tire_data_validated;
    region = translate(region, ' ', '_');
run;

/* Step 5: Standardize region names */
data tire_data_standardized;
    set tire_data_validated;

    /* Standardize variations of region names */
    select (upcase(region));
        when ('NORTH ZONE', 'NORTHERN') region = 'North';
        when ('SOUTH ZONE', 'SOUTHERN') region = 'South';
        when ('EASTERN REGION', 'EAST ZONE') region = 'East';
        when ('WESTERN REGION', 'WEST ZONE') region = 'West';
        otherwise region = 'Unknown';
    end;
run;

proc print data=tire_data_standardized noobs;
    var tire_id region;
run;

/* Importance:
   Ensures region names are consistently formatted for accurate grouping and analysis.
*/
