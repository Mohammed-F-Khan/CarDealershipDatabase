use car_dealership;

select d.*
from dealerships d
join inventory i
	on d.dealership_id = i.dealership_id
    where i.Vin = '2A4GM68436R123456';