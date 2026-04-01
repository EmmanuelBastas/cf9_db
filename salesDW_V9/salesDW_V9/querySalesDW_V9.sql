/* Queries */

/* Sales amount by gender */

SELECT C.gender, SUM(S.salesAmount)
FROM Customers AS C JOIN Sales AS S
     ON C.customerKey = S.customerKey
GROUP BY C.gender;


/* Sales amount by country */

SELECT T.country, SUM(S.salesAmount)
FROM Territories AS T JOIN Sales AS S
    ON T.salesTerritoryKey = S.salesTerritoryKey
GROUP BY T.country;


/* Sales amount by category */

SELECT P.category, SUM(S.salesAmount)
FROM Products AS P JOIN Sales AS S  ON P.productKey = S.productKey
GROUP BY P.category;


/* Sales amount by year */

SELECT Ca.s_year, SUM(S.salesAmount)
FROM Calendar AS Ca JOIN Sales AS S ON Ca.dateKey = S.orderDate
GROUP BY Ca.s_year
ORDER BY Ca.s_year;


/* Sales amount by country and year */

SELECT T.country, Ca.s_year, SUM(S.salesAmount)
FROM Territories AS T JOIN Sales AS S ON T.salesTerritoryKey = S.salesTerritoryKey
     JOIN Calendar AS Ca ON Ca.dateKey = S.orderDate
GROUP BY T.country, Ca.s_year
ORDER BY Ca.s_year;


/* Big sales by year */

CREATE VIEW V1 AS
    SELECT Ca.s_year, S.salesOrderNum, SUM(S.salesAmount) AS totalAmount
    FROM Calendar AS Ca JOIN Sales AS S
        ON Ca.dateKey = S.orderDate
    GROUP BY Ca.s_year, S.salesOrderNum
    HAVING SUM(S.salesAmount) > 2500;


SELECT s_year, COUNT(*)
FROM V1
GROUP BY s_year;


/* Sales by year, country and category */

SELECT Ca.s_year,T.country, P.category, SUM(S.salesAmount)
FROM Calendar AS Ca JOIN Sales AS S ON Ca.dateKey = S.orderDate
     JOIN Territories AS T ON T.salesTerritoryKey = S.salesTerritoryKey
     JOIN Products AS P ON P.productKey = S.productKey
GROUP BY ROLLUP (Ca.s_year, T.country, P.category);


/* Sales cube by year, country and category */

SELECT Ca.s_year, T.country,P.category, SUM(S.salesAmount)
   FROM Calendar AS Ca JOIN Sales AS S ON Ca.dateKey = S.orderDate
        JOIN Territories AS T ON T.salesTerritoryKey = S.salesTerritoryKey
        JOIN Products AS P ON P.productKey = S.productKey
GROUP BY CUBE (Ca.s_year, T.country, P.category);



