SELECT invoice_number, vendor_name, invoice_due_date,
	invoice_total - payment_total - credit_total AS balance_due
  FROM vendors v JOIN invoices i ON v.vendor_id = i.vendor_id
 WHERE invoice_total - payment_total - credit_total > 0
 ORDER BY invoice_due_date DESC;
 
-- p. 111 join from two different dbs
SELECT vendor_name, customer_last_name, customer_first_name, 
	   vendor_state AS state, vendor_city AS city 
  FROM vendors v 
  JOIN om.customers c ON v.vendor_zip_code = c.customer_zip 
 ORDER BY state, city;
 
 -- join on two columns
 SELECT customer_first_name, customer_last_name 
   FROM customers c 
   JOIN employees e ON c.customer_first_name = e.first_name 
    AND c.customer_last_name = e.last_name;
    
-- p. 115 vendors from cities/states in common with other vendors
SELECT DISTINCT v1.vendor_name, v1.vendor_city, v1.vendor_state
  FROM vendors v1 
  JOIN vendors v2 ON v1.vendor_city = v2.vendor_city 
   AND v1.vendor_state = v2.vendor_state;
   
-- p. 121 vendors and invoices left outer
-- vendors and invoices, including vendors with no invoices
select vendor_name, invoice_number, invoice_total
  from vendors v
  left join invoices i on i.vendor_id = v.vendor_id
 order by vendor_name;
 
-- p. 127 the Using keyword
select invoice_number, vendor_name
  from invoices i
  -- join vendors v on v.vendor_id = i.vendor_id;
  join vendors USING (vendor_id);

-- p. 129 Natural keyword
select invoice_number, vendor_name
  from invoices
  -- join vendors v on v.vendor_id = i.vendor_id;
  -- join vendors USING (vendor_id);
  NATURAL JOIN Vendors;
