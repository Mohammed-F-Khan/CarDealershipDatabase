Drop Database If Exists car_dealership;

Create Database car_dealership;
use car_dealership;

-------------------------------------------------------
Create Table dealerships (
	dealership_id Int Not Null Auto_Increment,
    Name VarChar(50),
    Address VarChar(50),
    phone VarChar(12),
    Primary key (dealership_id));
   
--------------------------------------------------------
Create Table Vehicles (
	VIN VARCHAR(17) NOT NULL,
    make VARCHAR(30),
    model VARCHAR(30),
    year INT,
    color VARCHAR(20),
    price FLOAT,
    sold INT,
    PRIMARY KEY (VIN)
);

----------------------------------------------------------
Create Table inventory (
	dealership_id Int Not Null,
    Vin VarChar(17) Not Null,
    Foreign Key (dealership_id) References dealerships(dealership_id),
    Foreign Key (Vin) References Vehicles(VIN));
----------------------------------------------------------

Create Table sales_contracts (
	id Int not Null Auto_Increment,
	Vin VarChar(17) Not Null,
    customer_name VarChar(50),
    sale_price Float,
    sale_date Datetime,
    Primary Key (id),
    Foreign Key (Vin) References vehicles(Vin));
    
--------------------------------------------------------

INSERT INTO dealerships (name, address, phone)
VALUES 
('City Auto Mall', '123 Main St', '7045551111'),
('Highway Motors', '400 Highway Rd', '7045552222'),
('Uptown Luxury Autos', '890 Uptown Blvd', '7045553333');

-- Insert vehicles
INSERT INTO vehicles (VIN, make, model, year, color, price, sold)
VALUES
('1HGCM82633A004352', 'Honda', 'Civic', 2020, 'Blue', 19000, 0),
('2A4GM68436R123456', 'Ford', 'Mustang', 2021, 'Red', 35000, 0),
('5YJ3E1EA7KF317892', 'Tesla', 'Model 3', 2019, 'White', 38000, 1);

-- Insert inventory (which dealership has which car)
INSERT INTO inventory (dealership_id, VIN)
VALUES
(1, '1HGCM82633A004352'),
(1, '2A4GM68436R123456'),
(2, '5YJ3E1EA7KF317892');

-- Insert sales contracts
INSERT INTO sales_contracts (VIN, customer_name, sale_price, sale_date)
VALUES
('5YJ3E1EA7KF317892', 'Michael Brown', 37999.99, '2024-01-15 10:30:00');
    
    
    
    
    
    
    
    
    
    
    
