/* Adapted from Bar_Chart_of_Defect_Rates_by_Tire_Type.sas. Source used inline
   mock data for tire_data with a defect_flag per unit across three tire
   types; the PROC SQL aggregation and PROC SGPLOT chart below are
   unmodified from upstream. */

data tire_data;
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

/* Visualize defect rates for each tire type */
proc sql;
    create table defect_rates as
    select
        tire_type,
        sum(defect_flag) as defect_count, /* Total defects */
        count(*) as total_produced, /* Total produced */
        (calculated defect_count / calculated total_produced) * 100 as defect_rate format=8.2 /* Defect rate as a percentage */
    from
        tire_data
    group by
        tire_type;
quit;

proc sgplot data=defect_rates;
    vbar tire_type / response=defect_rate datalabel; /* Create a bar chart with defect rates */
    yaxis label="Defect Rate (%)";
    xaxis label="Tire Type";
    title "Defect Rates by Tire Type";
run;

/* Importance:
   Highlights which tire types have the highest defect rates, aiding quality control efforts.
*/
