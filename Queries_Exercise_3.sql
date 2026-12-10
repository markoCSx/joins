/* 1. List the product id, product name, unit price and category name of all products.
Order by category name and within that, by product name */
select products.ProductID, products.ProductName, products.UnitPrice, categories.CategoryName
from products join categories on products.CategoryID = categories.CategoryID
order by categories.CategoryName, products.ProductName;

/* 2. List the product id, product name, unit price and supplier name of all products
that cost more than $75. Order by product name. */
select products.ProductID, products.ProductName, products.UnitPrice, suppliers.CompanyName as SupplierName
from products join suppliers on products.SupplierID = suppliers.SupplierID
where products.UnitPrice > 75
order by products.ProductName;

/* 3. List the product id, product name, unit price, category name, and supplier name
of every product. Order by product name. */
select products.ProductID, products.ProductName, categories.CategoryName, suppliers.CompanyName as SupplierName
from products join categories on products.CategoryID = categories.CategoryID join suppliers on products.SupplierID = suppliers.SupplierID
order by products.ProductName;

/* 4. What is the product name(s) and categories of the most expensive products?
HINT: Find the max price in a subquery and then use that in your more complex
query that joins products with categories. */
select products.ProductName, categories.CategoryName
from products join categories on products.CategoryID = categories.CategoryID
where products.UnitPrice = (select max(products.UnitPrice)
                                   from products);

/* 5. List the order id, ship name, ship address, and shipping company name of every
order that shipped to Germany. */
select orders.OrderID, orders.ShipName, orders.ShipAddress, shippers.CompanyName
from orders join shippers on orders.ShipVia = shippers.ShipperID
where orders.ShipCountry like '%Germany%';

/* 6. List the order id, order date, ship name, ship address of all orders that ordered
"Sasquatch Ale" */
select orders.OrderID, orders.OrderDate, orders.ShipName, orders.ShipAddress
from orders join `order details` on orders.OrderID = `order details`.OrderID
where `order details`.ProductID = (select products.ProductID
                                      from products
                                      where products.ProductName like '%Sasquatch Ale%');

select *
from products
where products.ProductName like '%Sasquatch Ale%'; -- 34

select *
from `order details`
where ProductID = 34;