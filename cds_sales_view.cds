@AbapCatalog.sqlViewName: 'ZSALESCUBE'
define view entity Z_I_Sales
  as select from zsales
{
 key sale_id,
 product,
 region,
 amount,
 sale_date
}