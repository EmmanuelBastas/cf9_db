/* create SalesDB and load data to salesData */




CREATE TABLE SalesData
   (productKey int, 
    orderDate date, 
	customerKey int, 
	salesTerritoryKey int, 
	salesOrderNum varchar(10), 
	salesOrderLineNum int, 
	orderQuantity int, 
	unitPrice numeric(10,4),
	totalProductCost numeric(10,4),
	salesAmount numeric(10,4), 
	taxAmt numeric(10,4), 
	firstName varchar(30), 
	lastName varchar(30), 
	gender varchar(1), 
	occupation varchar(50), 
	productName varchar(100), 
	subCategory varchar(50),
	category varchar(50), 
	standardCost numeric(10,4),
	listPrice numeric(10,4),
	productLine varchar(50), 
	modelName varchar(50), 
	region varchar(30), 
	country varchar(30), 
	s_year int, 
	s_quarter varchar(2), 
	monthnum int, 
	s_month varchar(5),
	fiscalYear varchar(10), 
	fiscalQuarter varchar(3), 
	fiscalMonthNum int, 
	fiscalMonth varchar(5), 
	weekDayNum int, 
	s_weekDay varchar(5),
	weekDayWeekend varchar(20)
	);

bulk insert [dbo].[SalesData] FROM 
 'C:\Users\manos\Desktop\Programming\AUEB (Coding Factory)\DataBases\salesDW_V9\salesDW_V9\salesData.txt' 
with (FIRSTROW=2, fieldterminator='|', rowterminator='\n'); 

SELECT * FROM SalesData ORDER BY salesOrderNum, salesOrderLineNum

/* create and populate star schema */


CREATE TABLE Customers
   (
	customerKey int Primary key , 
	firstName varchar(30), 
	lastName varchar(30), 
	gender varchar(1), 
	occupation varchar(50), 
	);

insert into customers 
   select distinct customerKey, firstName, LastName, gender, occupation
     FROM SalesData



CREATE TABLE Products
   (productKey int Primary key, 
    productName varchar(100), 
	subCategory varchar(50),
	category varchar(50), 
	standardCost numeric(10,4),
	listPrice numeric(10,4),
	productLine varchar(50), 
	modelName varchar(50) 
	);

insert into Products 
   select distinct productKey, productName, subCategory, category, standardCost, listPrice, productLine, modelname   
       from salesData



	
CREATE TABLE Territories
   (salesTerritoryKey int primary key, 
	region varchar(30), 
	country varchar(30), 
	);

  
insert into Territories 
  select distinct salesTerritoryKey, region, country from salesdata


  CREATE TABLE Calendar
   (dateKey date primary key, 
	s_year int, 
	s_quarter varchar(2), 
	monthNum int, 
	s_month varchar(3),
 	fiscalYear varchar(10), 
	fiscalQuarter varchar(3), 
	fiscalMonthNum int, 
	fiscalMonth varchar(5), 
	weekdayNum int, 
	s_weekday varchar(5),
	weekdayWeekend varchar(20)
	);

	insert into Calendar 
	   select distinct orderdate, s_year, s_quarter, monthNum, s_month, fiscalYear, fiscalQuarter, fiscalMonthNum, 
	                   fiscalMonth, weekdayNum, s_weekday, weekdayWeekend
					from salesData

   
	CREATE TABLE Sales
     (salesOrderNum varchar(10),
      salesOrderLineNum int,
	  orderDate date foreign key references Calendar (dateKey), 
      productKey int foreign key references Products(productKey), 
	  customerKey int foreign key references Customers(customerKey), 
	  salesTerritoryKey int foreign key references Territories(salesTerritoryKey),   
	  orderQuantity int, 
	  unitPrice numeric(10,4),
	  totalProductCost numeric(10,4),
	  salesAmount numeric(10,4), 
	  taxAmt numeric(10,4)
	  PRIMARY KEY (SalesOrderNum, SalesOrderLineNum)
	);

	insert into Sales 
	 select  salesOrdernum, salesOrderLineNum, orderDate, productKey, customerKey, salesTerritoryKey, orderQuantity, 
	        unitPrice, totalProductCost, salesAmount, taxAmt
		from salesData




