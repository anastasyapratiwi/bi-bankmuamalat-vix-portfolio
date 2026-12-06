SELECT 
  o.Date AS order_date,
  pc.CategoryName AS category_name,
  pr.ProdName AS product_name,
  pr.Price AS product_price,
  o.Quantity AS order_qty,
  (o.Quantity*pr.Price) AS total_sales,
  c.CustomerEmail AS customer_email,
  c.CustomerCity AS customer_city
FROM `bi-bankmuamalat-vix.FinalTask.Orders` AS o
LEFT JOIN `bi-bankmuamalat-vix.FinalTask.Customers` AS c
  ON o.CustomerID = c.CustomerID
LEFT JOIN `bi-bankmuamalat-vix.FinalTask.Products` AS pr
  ON o.ProdNumber = pr.ProdNumber
LEFT JOIN `bi-bankmuamalat-vix.FinalTask.ProductCategory` AS pc
  ON pr.Category = pc.CategoryID
ORDER by date ASC;
