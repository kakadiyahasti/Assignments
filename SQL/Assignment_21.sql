/*Create a workbook `recharge_dashboard.xlsx` and use Power Query (Data > Get Data > From MySQL Database, Advanced 
options) with a native SQL statement that returns circle, number of subscribers and churned subscribers from 
`subscribers` grouped by circle. Load it to a sheet named `circle_summary`. The table must have 4 rows.*/

use recharge_usage_db;

SELECT
    circle,
    COUNT(*) AS total_subscribers,
    SUM(churned) AS churned_subscribers
FROM subscribers
GROUP BY circle
ORDER BY circle;

/*Create a Power Query parameter named `selected_circle` with the value 'Gujarat' and use it to filter the 
`subscribers` query to that circle only, then load the result to a sheet named `circle_detail`. Change the 
parameter to 'Maharashtra', refresh, and check the rows change. Hint: In the Advanced Editor use 
`Table.SelectRows(Source, each [circle] = selected_circle)`.*/

/*Build a sheet `Dashboard` in `recharge_dashboard.xlsx` with a PivotTable from the `circle_summary` query and 
one PivotChart showing churned subscribers by circle, with a clear title. The chart must update when the data 
is refreshed. Constraint: Do not use macros or VBA; use built-in refresh features only.*/

/*Finish `recharge_dashboard.xlsx` by running `recharge_new_rows.sql`, a script you write that inserts 20 new 
subscribers (S0201 to S0220) into MySQL, and turn on 'Refresh data when opening the file' in the connection 
properties. Close and reopen the workbook and check that the dashboard now shows 220 subscribers in total.
*/

