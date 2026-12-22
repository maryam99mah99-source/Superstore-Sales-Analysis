sELECT * FROM [dbo].[ORDERS - CSV];
SELECT * FROM [dbo].[PEOPLE - CSV];
SELECT * FROM [dbo].[RETURNS.. - CSV];

---DASHBOARD 1

select round(SUM(sales),2) as "total sales"
FROM [dbo].[ORDERS - CSV];

SELECT COUNT(DISTINCT [Order_ID]) AS "Total Orders"
FROM [dbo].[ORDERS - CSV];

select round(SUM(profit),2) as "total profit"
FROM [dbo].[ORDERS - CSV];


select SUM(Quantity) as "total Quantity"
FROM [dbo].[ORDERS - CSV];


select round(sum(profit)* 100 / nullif(sum(sales),0),2)as"profit margin"
from [dbo].[ORDERS - CSV]


select region , round(SUM(sales),2) as "total sales"
from [dbo].[ORDERS - CSV]
group by region
order by "total sales" desc


select category , round(sum(sales),2) as "total sales"
from [dbo].[ORDERS - CSV]
group by  category
order by "total sales" desc


select segment , round(sum(sales),2) as "total sales"
from [dbo].[ORDERS - CSV]
group by  segment
order by "total sales" desc


select "Country_Region" , round(sum(sales),2) as "total sales"
from [dbo].[ORDERS - CSV]
group by  "Country_Region"
order by "total sales" desc


SELECT Region, round(SUM(Profit),2) AS "Total_Profit"
FROM [dbo].[ORDERS - CSV]
GROUP BY Region;

SELECT Category,round( SUM(Profit),2) AS "Total_Profit"
FROM [dbo].[ORDERS - CSV]
GROUP BY Category;

SELECT Segment, round(SUM(Profit),2) AS "Total_Profit"
FROM [dbo].[ORDERS - CSV]
GROUP BY Segment;


SELECT Country_Region, round(SUM(Profit),2) AS "Total_Profit"
FROM [dbo].[ORDERS - CSV]
GROUP BY Country_Region;




---DASHBOARD 2

SELECT round(SUM(Sales),2) AS "Total_Sales",
YEAR(Order_Date) AS "Sales_Year",
MONTH(Order_Date) AS "Month_Number",
DATENAME(MONTH, Order_Date) AS "Month_Name"
FROM dbo.[ORDERS - CSV]
GROUP BY
YEAR(Order_Date),
MONTH(Order_Date),
DATENAME(MONTH, Order_Date)
ORDER BY Sales_Year, Month_Number


SELECT YEAR(Order_Date) AS "Sales_Year",
DATEPART(QUARTER, Order_Date) AS "Sales_Quarter",
round(SUM(Sales),2) AS "Total_Sales",
round(SUM(Profit),2) AS "Total_Profit"
FROM dbo.[ORDERS - CSV]
GROUP BY YEAR(Order_Date),DATEPART(QUARTER, Order_Date)
ORDER BY Sales_Year, Sales_Quarter;


SELECT SUM(Quantity) AS "Total_Quantity",
YEAR(Order_Date) AS "Sales_Year",
MONTH(Order_Date) AS "Month_Number",
DATENAME(MONTH, Order_Date) AS "Month_Name"
FROM dbo.[ORDERS - CSV]
GROUP BY YEAR(Order_Date),month(Order_Date),DATENAME(MONTH, Order_Date)
ORDER BY Sales_Year,Month_Number


select round(SUM(profit),2)as"total profit" ,
YEAR(Order_Date) AS Sales_Year,
MONTH(Order_Date) AS Month_Number,
DATENAME(MONTH, Order_Date) AS Month_Name
FROM dbo.[ORDERS - CSV]
GROUP BY YEAR(Order_Date),month(Order_Date),DATENAME(MONTH, Order_Date)
ORDER BY Sales_Year,Month_Number


---DASHBOARD 3

SELECT Sub_Category, round(SUM(Sales),2) AS Total_Sales
FROM dbo.[ORDERS - CSV]
GROUP By Sub_Category
ORDER BY Total_Sales DESC;


SELECT Product_Name, round(SUM(Sales),2) AS Total_Sales
FROM dbo.[ORDERS - CSV]
GROUP By Product_Name
ORDER BY Total_Sales DESC;


SELECT Sub_Category, round(SUM(Profit),2) AS Total_profit
FROM dbo.[ORDERS - CSV]
GROUP By Sub_Category
ORDER BY Total_profit DESC;


SELECT Product_Name, round(SUM(Profit),2) AS Total_profit
FROM dbo.[ORDERS - CSV] O
GROUP By Product_Name
ORDER BY Total_profit DESC;

---DASHBOARD 4

SELECT COUNT(DISTINCT [Order_ID]) AS "Total Returned Orders"
FROM [dbo].[RETURNS.. - CSV] 

SELECT ROUND(COUNT(DISTINCT R.Order_ID)* 100.0 / nullif(COUNT(DISTINCT O.Order_ID), 0),2) AS Return_Rate
FROM dbo.[ORDERS - CSV] o
LEFT JOIN [dbo].[RETURNS.. - CSV] R
ON O.Order_ID = R.Order_ID


SELECT COUNT(distinct o.order_id)  AS "Total_Returns",SEGMENT
FROM dbo.[ORDERS - CSV]O
inner join [dbo].[RETURNS.. - CSV]R
ON o.Order_ID = r.Order_ID
GROUP BY O.SEGMENT
ORDER BY Total_Returns DESC


select count (distinct o.Order_ID) AS total_returns,category
FROM dbo.[ORDERS - CSV]O
inner join [dbo].[RETURNS.. - CSV]R
ON o.Order_ID = r.Order_ID
GROUP by category 
order by total_returns desc


select COUNT(DISTINCT O.Order_ID) as total_Returns , o.region 
FROM dbo.[ORDERS - CSV]O
INNER JOIN [dbo].[RETURNS.. - CSV] R
on o.Order_ID = r.Order_ID
group by o.Region
order by total_returns desc

