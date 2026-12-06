SET SQL_SAFE_UPDATES = false;
select TransactionID,
count(*) 
from schema_4.sales_transaction
group by TransactionID
having count(*) > 1;

#Removing duplicacy in the Transtion ID by creating a table
ALTER TABLE schema_4.sales_transaction
RENAME COLUMN ï»¿TransactionID TO TransactionID;


#Renaming the tables 
ALTER TABLE schema_4.product_inventory
RENAME COLUMN `ï»¿ProductID` TO ProductID;

ALTER TABLE schema_4.customer_profiles
RENAME COLUMN `ï»¿CustomerID` TO CustomerID;

select TransactionID,
count(*) 
from schema_4.sales_transaction
group by TransactionID
having count(*) > 1;


create table sales_transaction_date AS 
select DISTINCT * from  schema_4.sales_transaction;

select * from sales_transaction_date;


select *
from schema_4.sales_transaction
where Price IS NULL;

#cast the date string into date column in the sales transtion table by usingg casting Method
select *,
CAST(TransactionDate as date) AS clean_date 
from schema_4.sales_transaction;
#checking NULL 
select *
from schema_4.sales_transaction
where Price IS NULL;

select * from schema_4.customer_profiles;

UPDATE schema_4.customer_profiles
SET Location = 'Unknown'
WHERE Location = '';

# Vaidating the Prices in the Product and sales tables 

#Top selling Products

Select 
ProductID,
ROUND(SUM(Price * QuantityPurchased),2) AS TotalSales,
SUM(QuantityPurchased) AS Total_Quantity
from schema_4.sales_transaction
group by ProductID
order by TotalSales DESC
LIMIT 5;

#Top Identifying  customers
SELECT 
CustomerID,
ROUND(SUM(Price * QuantityPurchased),2) AS Highest_sales
from schema_4.sales_transaction
group by CustomerID
order by Highest_sales DESC;
#update the price of the Products in the sales_transaction table 
SELECT 
st.TransactionID,
st.Price AS TransactionPrice,
pi.Price AS InventoryPrice
from sales_transaction st
join product_inventory pi
ON st.ProductID =pi.ProductID
WHERE 
st.Price <> pi.Price;


Update sales_transaction st
SET Price = (
    SELECT pi.Price
    from product_inventory pi 
    where st.ProductID = pi.ProductID
)

WHERE EXISTS (
    SELECT 1
    from product_inventory pi
    where st.ProductID = 
    pi.ProductID AND st.Price <>
    pi.Price
);  

SELECT * FROM sales_transaction;


