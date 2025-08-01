-- ch13 p.399 stored procedure to display a message
DELIMITER //
DROP PROCEDURE IF EXISTS display_message;

CREATE PROCEDURE display_message()
BEGIN
	SELECT 'Hello World' AS message;
END//

CALL display_message();

-- doing something more substantial... 
-- om DB - customers - orders - order-details - items JOIN?
-- customer has orders, want to see total price for orders
-- USE om;
-- SELECT c.customer_id, order_date, SUM(order_qty * unit_price) as total_price
--   FROM customers c
--   JOIN orders o ON o.customer_id = c.customer_id
--   JOIN order_details od on od.order_id = o.order_id
--   JOIN items i ON i.item_id = od.item_id
--  GROUP BY o.order_id
--  ORDER BY c.customer_id, order_date;
--  
-- -- how many orders have more than one order_details?
-- select * 
--   from orders
--   natural join order_details
--   order by customer_id, order_date;
--   
-- select *
--   from items
--  where item_id in (1,4);


