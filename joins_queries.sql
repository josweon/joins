/* 1. List the product id, product name, unit price and category name of all products.
      Order by category name and within that, by product name. */
SELECT ProductID, ProductName, UnitPrice, CategoryName
FROM products JOIN categories ON products.CategoryID = categories.CategoryID;

/* 2. List the product id, product name, unit price and supplier name of all products
      that cost more than $75. Order by product name. */
SELECT products.ProductID, products.ProductName, products.UnitPrice, suppliers.CompanyName
FROM products JOIN suppliers ON products.SupplierID = suppliers.SupplierID
WHERE UnitPrice > 75
ORDER BY ProductName;

/* 3. List the product id, product name, unit price, category name, and supplier name
      of every product. Order by product name. */
SELECT products.ProductID, products.ProductName, products.UnitPrice, categories.CategoryName, suppliers.CompanyName
FROM products JOIN suppliers ON products.SupplierID = products.SupplierID
    JOIN categories ON products.CategoryID = categories.CategoryID
ORDER BY ProductName;

/* 4. What is the product name(s) and categories of the most expensive products?
      HINT:  Find the max price in a subquery and then use that in your more complex
      query that joins products with categories. */

SELECT MAX(products.UnitPrice)
FROM products;

-- 263.50

SELECT products.ProductName, categories.CategoryName
FROM products JOIN categories ON products.CategoryID = categories.CategoryID
WHERE products.UnitPrice = (SELECT MAX(products.UnitPrice)
                            FROM products);


/* 5. List the order id, ship name, ship address, and shipping company name of every
      order that shipped to Germany. */
SELECT orders.OrderID, orders.ShipName, orders.ShipAddress, shippers.CompanyName
FROM orders JOIN shippers ON orders.ShipVia = ShipperID
WHERE orders.ShipCountry like '%Germany%';

/* 6. List the order id, order date, ship name, ship address of all orders that ordered
      "Sasquatch Ale" */
SELECT orders.OrderID, OrderDate, ShipName, ShipAddress
FROM orders JOIN `order details` ON orders.OrderID = `order details`.OrderID
WHERE `order details`.ProductID = (SELECT products.ProductID
                                   FROM products
                                   WHERE ProductName like '%Sasquatch Ale%');