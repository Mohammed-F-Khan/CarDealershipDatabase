use car_dealership;

select s.*
from sales_contracts s
join inventory i on s.Vin = i.Vin
where i.dealership_id = 2
and s.sale_date between '2024-01-01 00:00:00' and '2024-12-31 23:59:59';