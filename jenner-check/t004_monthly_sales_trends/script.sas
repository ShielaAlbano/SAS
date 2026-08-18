/* Adapted from Calculate_Monthly_Sales_Trends.sas. Source used inline mock
   data for sales_data spanning several months of tire sales; the PROC SQL
   aggregation logic below is unmodified from upstream. */

data sales_data;
    input sale_date :date9. quantity_sold sale_price;
    format sale_date date9.;
    datalines;
05JAN2024 10 120.00
14JAN2024 5 115.50
02FEB2024 8 118.00
20FEB2024 12 122.75
03MAR2024 6 119.00
15MAR2024 9 121.50
22MAR2024 4 117.25
;
run;

/* Analyzing monthly sales trends to identify seasonal patterns */
proc sql;
    create table monthly_sales as
    select
        month(sale_date) as sale_month, /* Extract month from sale date */
        count(*) as total_sales, /* Total number of sales */
        sum(quantity_sold) as total_units_sold, /* Total tires sold */
        sum(quantity_sold * sale_price) as total_revenue /* Total revenue */
    from
        sales_data
    group by
        sale_month /* Group data by sale month */
    order by
        sale_month; /* Order by month for logical flow */
quit;

proc print data=monthly_sales noobs;
run;

/* Importance:
   Provides insights into seasonal sales trends, enabling better inventory planning and marketing strategies.
*/
