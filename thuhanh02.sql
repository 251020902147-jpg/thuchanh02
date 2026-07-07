
create table productlines(
productLine varchar (50) not null,
textDestscription Varchar(4000)  NULL,
htmlDestscription mediumtext,
image Mediumblob null,
constraint pr_Line primary key (productLine)
);
create table offices(
officeCode varchar(10) not null,
city Varchar(50) not null,
phone varchar(50) not null,
addressLine1 varchar(50) not null,
addressLine2 varchar(50) null,
state varchar(50) null,
country varchar(50) not null,
postalCode varchar(15) not null ,
territory varchar(10) not null,
constraint of_Code primary key (officeCode),
constraint PH unique (phone)
);
create table products (
productCode varchar(15) not null primary key,
productName varchar(70) not null,
productLine varchar(50),
productScale varchar(10),
productVendor varchar(50),
productDescription TEXT,
quantityInStock SMALLint,
buyPrice Decimal(10,2),
MSRP DECIMAL(10,2),
foreign key (productLine) references productlines (productLine)
)
