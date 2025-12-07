use car_dealership;

select  v.*
from vehicles v
join inventory i On v.VIN = i.Vin
Where i.dealership_id = 1;
