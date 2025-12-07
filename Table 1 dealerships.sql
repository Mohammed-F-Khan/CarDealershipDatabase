Drop Database If Exists car_dealership;

Create Database car_dealership;
use car_dealership;

Create Table dealerships (
	dealership_id Int Not Null Auto_Increment,
    Name VarChar(50),
    Address VarChar(50),
    phone VarChar(12),
    Primary key (dealership_id));
    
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