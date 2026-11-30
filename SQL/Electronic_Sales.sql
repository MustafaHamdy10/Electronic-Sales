
-- check the datatype of columns
select 
		column_name,Data_type,Character_maximum_length
from INFORMATION_SCHEMA.COLUMNS
where TABLE_NAME = 'ElectronicSales'
---------------------------------------------------------------------------
-- Clean the empty data
-- Clean the Add-ons Purchased Column

update [ElectronicSales]
set Add_ons_Purchased = 'Not Specified'
where Add_ons_Purchased is null or TRIM(Add_ons_Purchased) = '';
--------------------------------------------------------------------------------------------------
-- Clean the Gender Column
update [ElectronicSales]
set Gender = 'Not Available'
where Gender is null or Gender = '#N/A';
--------------------------------------------------------------------------------------------------
-- Insert the Purchase Day column 
alter table [ElectronicSales].[dbo].[ElectronicSales]
add [Purchase_Day] as datename(weekday,Purchase_Date)
--------------------------------------------------------------------------------------------------
-- Insert the Purchase Month column 
alter table [ElectronicSales].[dbo].[ElectronicSales]
add [Purchase_Month] as datename(month,Purchase_Date)
--------------------------------------------------------------------------------------------------
-- Insert the Purchase Year column 
alter table [ElectronicSales].[dbo].[ElectronicSales]
add [Purchase_Year] as datename(year,Purchase_Date)
--------------------------------------------------------------------------------------------------
-- Check the data after modification
select * from [ElectronicSales].[dbo].[ElectronicSales]
--------------------------------------------------------------------------------------------------
-- Get some Info about data file
select 
		COUNT(*) as [Total Rows],
		COUNT(distinct Customer_ID) as [Unique Customers],
		MAX(Age) as [Max Age],
		MIN(Age) as [Min Age],
		MAX(Rating) as [Max Rating],
		MIN(Rating) as [Min Rating]
from [ElectronicSales].[dbo].[ElectronicSales]
--------------------------------------------------------------------------------------------------
-- Check if Total Price is equal Unit Price multiple by Quantity ?
select 
		COUNT(*) as [Total Rows],
		SUM(case when Total_Price - (Unit_Price * Quantity) > 0.01 then 1 else 0 end) as [Incorrect Total Price],
		SUM(case when Unit_Price < 0 or Quantity <=0 or Total_Price < 0 then 1 else 0 end) as [Invalid Financial Rows]
from [ElectronicSales].[dbo].[ElectronicSales]
---------------------------------------------------------------------------------------------------
-- How many Gender / Loyalty Member / Product type / Order Status / Payment Method
-- / Shipping Type / Add-ons purchased / Purchase Year

select 
		'Gender' as [Atribute],
		COUNT(distinct Gender) as [Unique Count],
		STRING_AGG(CAST(Gender as  nvarchar(max)),',') as [Available Values]
from (select distinct Gender from [ElectronicSales].[dbo].[ElectronicSales]) as G
union all
select 
		'Loyalty_Member' as [Atribute],
		COUNT(distinct Loyalty_Member) as [Unique Count],
		STRING_AGG(CAST(Loyalty_Member as nvarchar(max)),',') as [Available Values]
from (select distinct Loyalty_Member from [ElectronicSales].[dbo].[ElectronicSales]) as LM
union all
select
       'Product_Type' as [Atribute],
	   COUNT(distinct Product_Type) as [Unique Count],
	   STRING_AGG(CAST(Product_Type as nvarchar(max)),',') as [Available Values]
from (select distinct Product_Type from [ElectronicSales].[dbo].[ElectronicSales]) as PT
union all
select
       'Order_Status' as [Atribute],
	   COUNT(distinct Order_Status) as [Unique Count],
	   STRING_AGG(CAST(Order_Status as nvarchar(max)),',') as [Available Values]
from (select distinct Order_Status from [ElectronicSales].[dbo].[ElectronicSales]) as OS
union all
select
       'Payment_Method' as [Atribute],
	   COUNT(distinct Payment_Method) as [Unique Count],
	   STRING_AGG(CAST(Payment_Method as nvarchar(max)),',') as [Available Values]
from (select distinct Payment_Method from [ElectronicSales].[dbo].[ElectronicSales]) as PM
union all
select
       'Shipping_Type' as [Atribute],
	   COUNT(distinct Shipping_Type) as [Unique Count],
	   STRING_AGG(CAST(Shipping_Type as nvarchar(max)),',') as [Available Values]
from (select distinct Shipping_Type from [ElectronicSales].[dbo].[ElectronicSales]) as ST
union all
select
       'Rating' as [Atribute],
	   COUNT(distinct Rating) as [Unique Count],
	   STRING_AGG(CAST(Rating as nvarchar(max)),',') as [Available Values]
from (select distinct Rating from [ElectronicSales].[dbo].[ElectronicSales]) as R
union all
select
       'Add_ons_Purchased' as [Atribute],
	   COUNT(distinct Add_ons_Purchased) as [Unique Count],
	   STRING_AGG(CAST(Add_ons_Purchased as nvarchar(max)),',') as [Available Values]
from (select distinct Add_ons_Purchased from [ElectronicSales].[dbo].[ElectronicSales]) as AD
union all
select 
		'Purchase_Year'as [Atribute],
		COUNT(distinct Purchase_Year) as [Unique Count],
		STRING_AGG(CAST(Purchase_Year as nvarchar(max)),',') as [Available values]
from (select distinct Purchase_Year from [ElectronicSales].[dbo].[ElectronicSales]) as PY;
---------------------------------------------------------------------------------------------------
-- What is the Total Sales ?
select CAST(SUM(Total_Price) as int) as [Total Sales]
from [ElectronicSales].[dbo].[ElectronicSales]
---------------------------------------------------------------------------------------------------
-- How many Sales Orders we have ?
select COUNT(*) as [Total Sales Orders]
from [ElectronicSales].[dbo].[ElectronicSales]
---------------------------------------------------------------------------------------------------
-- How many Sales Cancelled Orders ?
select COUNT(*) as [Total Cancelled Orders]
from [ElectronicSales].[dbo].[ElectronicSales]
where Order_Status = 'Cancelled'
---------------------------------------------------------------------------------------------------
-- How many Sales Completed Orders ?
select COUNT(*) as [Total Completed Orders]
from [ElectronicSales].[dbo].[ElectronicSales]
where Order_Status = 'Completed'
---------------------------------------------------------------------------------------------------
-- What is the average of Order Amount ?
select ROUND(CAST(AVG(Total_Price) as float),2) as [Average Order Amount]
from [ElectronicSales].[dbo].[ElectronicSales]
---------------------------------------------------------------------------------------------------
-- How many Total Sold Quantity ?
select CAST(SUM(Quantity) as int) [Total Quantity]
from [ElectronicSales].[dbo].[ElectronicSales]
---------------------------------------------------------------------------------------------------
-- How many Total Add-on ?
select CAST(SUM(Add_on_Total) as int) [Total Add-Ons]
from [ElectronicSales].[dbo].[ElectronicSales]
---------------------------------------------------------------------------------------------------
-- What is the percentage of Cancelled & Completed Orders ?
select	
		COUNT(*) as [Total Orders],
		SUM(case when Order_Status = 'Completed' then 1 else 0 end) as [Completed Orders],
		CAST(100.0 * SUM(case when Order_Status = 'Completed' then 1 else 0 end) 
		/ nullif(count(*),0) as decimal(5,2))  as [Completed Orders Percentage],
		SUM(case when Order_Status = 'Cancelled' then 1 else 0 end) as [Cancelled Orders],
		CAST(100.0 * SUM(case when Order_Status = 'Cancelled' then 1 else 0 end) 
		/ nullif(count(*),0) as decimal(5,2))  as [Cancelled Orders Percentage] 
from [ElectronicSales].[dbo].[ElectronicSales]
---------------------------------------------------------------------------------------------------
----------------------------------- Product Analysis ----------------------------------------------
-- Which Product Type is the best selling based on Quantity ?
select
		Product_Type as [Product Type],
		CAST(SUM(Quantity) as int) as [Total Quantity]
from [ElectronicSales].[dbo].[ElectronicSales]
group by Product_Type
order by SUM(Quantity) desc;
---------------------------------------------------------------------------------------------------
-- Which Product Type is the best selling based on Total Price ?
select
		Product_Type as [Product Type],
		CAST(SUM(Total_Price) as int) as [Total Quantity]
from [ElectronicSales].[dbo].[ElectronicSales]
group by Product_Type
order by SUM(Total_Price) desc;
---------------------------------------------------------------------------------------------------
-- What is the average of unit Price & Quantity based on Product Type ?
select 
		Product_Type as [Product Type],
		ROUND(AVG(Unit_Price),2) as [Avg Unit Price],
		ROUND(AVG(Quantity),2) as [Avg Quantity]
from [ElectronicSales].[dbo].[ElectronicSales]
group by Product_Type
---------------------------------------------------------------------------------------------------
-- What are the products which have the highest Rating ?
select
    Product_Type as [Product Type],
    COUNT(*) as Records_Count,
    AVG(CAST(Rating as DECIMAL(10,2))) as [AVG Rating]
from [ElectronicSales].[dbo].[ElectronicSales]
where Order_Status = 'Completed'
group by Product_Type
order by [AVG Rating] desc;
---------------------------------------------------------------------------------------------------
-------------------------------------- Time Analysis ----------------------------------------------
-- What is the Total Sales of each month ?
select	
		Purchase_Month as [Purchase Month],
		CAST(SUM(Total_Price) as int) as [Total Sales]
from [ElectronicSales].[dbo].[ElectronicSales]
group by Purchase_Month
order by [Total Sales] desc;
---------------------------------------------------------------------------------------------------
-- What is the best & worest month of sales ?
select	
		Purchase_Month as [Purchase Month],
		CAST(SUM(Total_Price) as int) as [Total Sales]
from [ElectronicSales].[dbo].[ElectronicSales]
group by Purchase_Month
order by [Total Sales] desc;
---------------------------------------------------------------------------------------------------

with SalesData as (
	select 
			TRY_CONVERT(date,Purchase_Date,103) as [Purchase Date],
			Total_Price as [Total Price],Order_Status as [Order Status]
	from [ElectronicSales].[dbo].[ElectronicSales]
)
select 
		YEAR([Purchase Date]) as [Sales Year],
		DATENAME(MONTH,[Purchase Date]) as [Sales Month],
		COUNT(*) as [Completed Orders],
		ROUND(SUM([Total Price]),2) as [Monthly Sales]
from SalesData
where [Purchase Date] is not null and [Order Status] = 'Completed'
group by YEAR([Purchase Date]),DATENAME(MONTH,[Purchase Date])
order by [Sales Year],[Sales Month]
---------------------------------------------------------------------------------------------------
--------------------------------------------Customer Analysis--------------------------------------
-- How many unique Customers ?
select 
		COUNT(distinct Customer_ID) as [Unique Customers]
from [ElectronicSales].[dbo].[ElectronicSales]
---------------------------------------------------------------------------------------------------
-- How many unique Customers of Loyalty Member ?
select 
		COUNT(distinct Customer_ID) as [Unique Customers]
from [ElectronicSales].[dbo].[ElectronicSales]
where Loyalty_Member = 1 
---------------------------------------------------------------------------------------------------
-- What is the average monthly consumption of each customer ?
select	
		Customer_ID as [Customer ID],
		Purchase_Month as [Purchase Month],
		CAST(AVG(Total_Price) as int) as [Average Monnthly Consumption]
from [ElectronicSales].[dbo].[ElectronicSales]
group by Customer_ID,Purchase_Month
order by Customer_ID,Purchase_Month
---------------------------------------------------------------------------------------------------
-- Who are customers with the most purchase power ?
select 
		top 50
		Customer_ID as [Customer ID],
		CAST(SUM(Total_Price) as int) as [Total Consumption]
from [ElectronicSales].[dbo].[ElectronicSales]
group by Customer_ID
order by SUM(Total_Price) desc;
---------------------------------------------------------------------------------------------------
-- Do Customers of loyalty Member purchase more ?
select 
		Loyalty_Member as [loyalty Member],
		CAST(SUM(Total_Price) as int) as [Total Consumption]
from [ElectronicSales].[dbo].[ElectronicSales]
group by Loyalty_Member
order by SUM(Total_Price) desc;
---------------------------------------------------------------------------------------------------
-- What age categories has the most purchase power ?
select 
		Age,
		CAST(SUM(Total_Price) as int) as [Total Consumption]
from [ElectronicSales].[dbo].[ElectronicSales]
group by Age
order by SUM(Total_Price) desc;
---------------------------------------------------------------------------------------------------
-- What Gender has the most purchase power ?
select 
		Gender,
		CAST(SUM(Total_Price) as int) as [Total Consumption]
from [ElectronicSales].[dbo].[ElectronicSales]
group by Gender
order by SUM(Total_Price) desc;
---------------------------------------------------------------------------------------------------
-------------------------------------------Payment & Shipping Analysis-----------------------------
-- What Payment Method achieve much sales ? 
select 
		Payment_Method as [Payment Method],
		CAST(SUM(Total_Price) as int) as [Total Sales]
from [ElectronicSales].[dbo].[ElectronicSales]
where Order_Status = 'Completed'
group by Payment_Method
order by SUM(Total_Price) desc;
---------------------------------------------------------------------------------------------------
-- Do cancellation rates vary depending on the payment method ?
select 
		Payment_Method as [Payment Method],
		COUNT(*) as [Total Cancelled Orders]
from [ElectronicSales].[dbo].[ElectronicSales]
where Order_Status = 'Cancelled'
group by Payment_Method
order by [Total Cancelled Orders] desc;
---------------------------------------------------------------------------------------------------
-- What are the most commonly used shipping methods?
select 
		Shipping_Type as [Shipping Method],
		COUNT(*) as [Total Completed Orders]
from [ElectronicSales].[dbo].[ElectronicSales]
where Order_Status = 'Completed'
group by Shipping_Type
order by [Total Completed Orders] desc;
---------------------------------------------------------------------------------------------------
----------------------------------------Rating & Add-Ons-------------------------------------------
-- What is the average rating for each product ?
select
		Product_Type as [Product Type],
		CAST(AVG(Rating) as int) as [Avg Rating]
from [ElectronicSales].[dbo].[ElectronicSales]
group by Product_Type
order by [Avg Rating] desc;
---------------------------------------------------------------------------------------------------
-- What is the percentage of low ratings (Rating <= 2)?
select 
    CAST(SUM(case when Rating <= 2 then 1 else 0 end) as float) / COUNT(*) * 100 as [Low Rating Percentage]
from [ElectronicSales].[dbo].[ElectronicSales];
---------------------------------------------------------------------------------------------------
-- What is the percentage of high ratings (Rating >= 3)?
select 
    CAST(SUM(case when Rating >= 3 then 1 else 0 end) as float) / COUNT(*) * 100 as [High Rating Percentage]
from [ElectronicSales].[dbo].[ElectronicSales];
---------------------------------------------------------------------------------------------------
-- Do Products With Low Rating (Rating 1:2) achieve less Sales ?
select 
		Rating as [Low Rating],CAST(SUM(Total_Price) as int) as [Total Sales]
from [ElectronicSales].[dbo].[ElectronicSales]
where Rating between 1 and 2 and Order_Status = 'Completed'
group by Rating
order by [Total Sales] desc;
---------------------------------------------------------------------------------------------------
-- Do Products With High Rating (Rating 3:5) achieve much Sales ?
select 
		Rating as [High Rating],CAST(SUM(Total_Price) as int) as [Total Sales]
from [ElectronicSales].[dbo].[ElectronicSales]
where Rating between 3 and 5 and Order_Status = 'Completed'
group by Rating
order by [Total Sales] desc;
---------------------------------------------------------------------------------------------------
-- What Add-Ons are the most purchased ?
select 
		Add_ons_Purchased as [Add-Ons Puchased],COUNT(Add_ons_Purchased) as [Count Of Add-Ons Puchased]
from [ElectronicSales].[dbo].[ElectronicSales]
where Order_Status = 'Completed'
group by Add_ons_Purchased
order by [Count Of Add-Ons Puchased] desc;
---------------------------------------------------------------------------------------------------
-- What is the percentage of Orders with Add-Ons Puchased ?
select 
		CAST(SUM(case when Add_ons_Purchased!='Not Specified' then 1 else 0 end) as float ) / COUNT(*) * 100
		as [The Percentage of Orders with Add-Ons Puchased ]  
from [ElectronicSales].[dbo].[ElectronicSales]
where Order_Status = 'Completed'
---------------------------------------------------------------------------------------------------
-- What is the average of Add-On Total of each order ?
select	
		CAST(SUM(Add_on_Total) as int) as [Total Add-On],
		COUNT(*) as [Total Orders Count],
		ROUND(AVG(Add_on_Total),2) as [Average Add-On]
from [ElectronicSales].[dbo].[ElectronicSales]
where Order_Status = 'Completed'
---------------------------------------------------------------------------------------------------


