define view entity Z_C_SalesAnalytics
  as select from Z_I_Sales
{
 region,
 sum(amount) as total_sales,
 count(*) as total_orders
}
group by region