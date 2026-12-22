SELECT
	SUM(Quantity*UnitPrice) as TotalRevenue,
	SUM(Quantity*(UnitPrice-UnitCost)) as TotalProfit,
	COUNT(DISTINCT OrderID) AS TotalOrders,
	COUNT(DISTINCT CustomerID) AS TotalCustomers,


	ROUND(
		SUM(Quantity*(UnitPrice-UnitCost))*100.0/ SUM(Quantity*UnitPrice),2) AS ProfitMarginPercentage
FROM dbo.Sales;