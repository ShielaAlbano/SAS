/* Adapted from Analyze_Defect_Rates_by_Tire_Type.sas. Source used inline mock
   data for tire_production with a defect_flag per unit across three tire
   types; the PROC SQL "calculated" defect-rate logic below is unmodified
   from upstream. */

data tire_production;
    input tire_type $ defect_flag;
    datalines;
AllSeason 0
AllSeason 0
AllSeason 1
AllSeason 0
Winter 1
Winter 1
Winter 0
Winter 0
Performance 0
Performance 0
Performance 0
Performance 1
;
run;

/* Analyzing defect rates by tire type to identify quality issues */
proc sql;
    create table defect_analysis as
    select
        tire_type,
        count(*) as total_produced, /* Total tires produced */
        sum(defect_flag) as total_defects, /* Total defective tires */
        (calculated total_defects / calculated total_produced) * 100 as defect_rate format=8.2 /* Defect rate as percentage */
    from
        tire_production
    group by
        tire_type /* Group by tire type */
    order by
        defect_rate desc; /* Sort by highest defect rate */
quit;

proc print data=defect_analysis noobs;
run;

/* Importance:
   Identifies tire types with the highest defect rates, helping focus quality control measures on problematic categories.
*/
