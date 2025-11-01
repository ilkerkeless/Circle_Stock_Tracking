
#1)1 
select * from `course15.circle_parcel`;
select * from `course15.circle_parcel_product`;

#1)2
#parcel_id circle_parcel tablosunun primary key'idir.
select parcel_id,count(*) as total from `course15.circle_parcel`
group by parcel_id 
having total>=2;


#1)3
 
SELECT
  parcel_id,
  model_name,
  count(*) AS nb
FROM `course15.circle_parcel_product`
GROUP BY parcel_id, model_name
HAVING nb >= 2
ORDER BY nb DESC;

#2.2
select 
parcel_id,
parcel_tracking,
transporter,
priority,
parse_date("%B %e, %Y", date_purchase) as date_purchase,
parse_date("%B %e, %Y", date_shipping) as date_shipping,
parse_date("%B %e, %Y", date_delivery) as date_delivery,
parse_date("%B %e, %Y", date_cancelled) as date_cancelled,
  case 
  when date_cancelled IS NOT NULL Then 'Cancelled'
  when date_shipping IS NOT NULL Then 'In Progress'
  when date_delivery IS NOT NULL Then 'On The Way'
  when date_cancelled IS NOT NULL Then 'Delivered'
  Else Null
 End as status ,
DATE_DIFF(parse_date("%B %e, %Y", date_shipping),parse_date("%B %e, %Y", date_purchase),day) as shipping_time,
DATE_DIFF(PARSE_DATE("%B %e, %Y", date_delivery), PARSE_DATE("%B %e, %Y", date_shipping), DAY) AS delivery_time,
DATE_DIFF(PARSE_DATE("%B %e, %Y", date_delivery), PARSE_DATE("%B %e, %Y", date_purchase), DAY) AS total_time 
 from `course15.circle_parcel`;

#3.1

select 
Count(*) as total_parcel,
ROUND(AVG(shipping_time),2) as shipping_time,
ROUND(AVG(delivery_time),2) as delivery_time,
ROUND(AVG(total_time),2) as total_time
from `course15.circle_parcel_kpi`;

#3.2
select
Count(*) as total_parcel,
ROUND(AVG(shipping_time),2) as shipping_time,
ROUND(AVG(delivery_time),2) as delivery_time,
ROUND(AVG(total_time),2) as total_time,
SAFE_DIVIDE(ROUND(AVG(shipping_time),2), ROUND(AVG(total_time),2)) AS ratio_shipping_total
 from course15.circle_parcel_kpi
GROUP BY priority;

 

 

  




