1 select city ,count(*) as so_luong
from customers
group by city
2 select 
		  customerNumber,
          SUM(amount) as  tong_tien
          from payments
          group by customerNumber
3 select officeCode,employeeNumber from employees 

4 select  customerNumber,count(orderNumber) as so_luong
  from orders
  group by customerNumber
  
5 select sum(quantityOrdered) as tong_HANG,
         productCode
         from orderdetails
         group by productCode
    
6 select orderNumber,sum(quantityOrdered * priceEach) as tong_tien1don  from orderdetails group by orderNumber
select * from products
7 select  productLine,count( productLine) as tong_xe
from products
group by productLine 

select productLine,count(*) as tong_xe
from products
group by productLine 
8 select avg(creditLimit) as trungbinh_tindung,country
         from customers
         group by country
         select * from payments
9 SELECT 
    customerNumber,
    YEAR(paymentDate) AS nam,
    SUM(amount) AS tong_chi
FROM payments
GROUP BY customerNumber, YEAR(paymentDate);
10 select orderNumber,sum(quantityOrdered * priceEach) as tong
from orderdetails
group by orderNumber
order by tong desc
limit 1
