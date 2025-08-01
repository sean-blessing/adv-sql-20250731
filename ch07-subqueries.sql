-- ch07
-- p.193
-- invoices whose total is greater than the average invoice total
SELECT invoice_number, invoice_date, invoice_total
  FROM invoices
 WHERE invoice_total > 
	(SELECT avg(invoice_total)
	   FROM Invoices)
ORDER BY invoice_total;

-- p. 195
-- inner join - invoices for vendors in CA 
SELECT invoice_number, invoice_date, invoice_total, vendor_state
  FROM invoices i
  JOIN vendors v on v.vendor_id = i.vendor_id
 WHERE vendor_state = 'CA'
 ORDER BY invoice_date;

-- same thing as a subquery
SELECT invoice_number, invoice_date, invoice_total
  FROM invoices
 WHERE vendor_id IN
	(SELECT vendor_id
       FROM vendors
	  WHERE vendor_state = 'CA')
 ORDER BY invoice_date;
 
-- p. 197 WHERE clause w/ IN phrase
-- vendors without invoices
SELECT vendor_id, vendor_name, vendor_state
  FROM vendors
 WHERE vendor_id NOT IN
	(SELECT DISTINCT(vendor_id)
		FROM invoices)
 ORDER BY vendor_id;
 
-- same thing, no subquery
SELECT i.vendor_id, vendor_name, vendor_state
  FROM vendors v
 LEFT JOIN invoices i ON i.vendor_id = v.vendor_id
 WHERE i.vendor_id IS NULL
 ORDER BY vendor_id;
 
-- p. 201 ALL keyword
SELECT v.vendor_id, vendor_name, invoice_number, invoice_total 
  FROM invoices i 
  JOIN vendors v ON i.vendor_id = v.vendor_id 
 WHERE invoice_total > ALL 
    (SELECT invoice_total FROM invoices
		WHERE vendor_id = 34) 
ORDER BY vendor_name;

-- ANY keyword
SELECT v.vendor_id, vendor_name, invoice_number, invoice_total 
  FROM invoices i 
  JOIN vendors v ON i.vendor_id = v.vendor_id 
 WHERE invoice_total < ANY 
    (SELECT invoice_total FROM invoices
		WHERE vendor_id = 115) 
ORDER BY vendor_name;

-- p. 205 coorelated subqueries
-- each invoice amount that's higher than the average
SELECT vendor_id, invoice_number, invoice_total 
  FROM invoices i 
 WHERE invoice_total >
	(SELECT AVG(invoice_total) 
	   FROM invoices
      WHERE vendor_id = i.vendor_id) 
 ORDER BY vendor_id, invoice_total;
 
-- p. 207 Get vendors without invoices
SELECT vendor_id, vendor_name, vendor_state 
  FROM vendors 
 WHERE NOT EXISTS 
		(SELECT * FROM invoices 
        WHERE vendor_id = vendors.vendor_id);
        
-- p. 209 subquery in SELECT clause
SELECT vendor_name,
	(SELECT MAX(invoice_date) FROM invoices 
      WHERE vendor_id = vendors.vendor_id) AS latest_inv
  FROM vendors 
 ORDER BY latest_inv DESC;
 
-- same query as a join
SELECT vendor_name, MAX(invoice_date) AS latest_inv 
  FROM vendors v
LEFT JOIN invoices i ON v.vendor_id = i.vendor_id 
 GROUP BY vendor_name 
 ORDER BY latest_inv DESC;
 
-- p. 211 Inline View
SELECT vendor_state, 
   MAX(sum_of_invoices) AS max_sum_of_invoices 
  FROM (
		SELECT vendor_state, vendor_name, 
           SUM(invoice_total) AS sum_of_invoices 
		  FROM vendors v 
          JOIN invoices i ON v.vendor_id = i.vendor_id 
		 GROUP BY vendor_state, vendor_name
		) t
 GROUP BY vendor_state 
 ORDER BY vendor_state;
 
-- p. 213 
SELECT t1.vendor_state, vendor_name, t1.sum_of_invoices 
FROM
	(
		-- sum of invoice totals by vendor 
		SELECT vendor_state, vendor_name, SUM(invoice_total) AS sum_of_invoices 
          FROM vendors v 
          JOIN invoices i ON v.vendor_id = i.vendor_id 
		 GROUP BY vendor_state, vendor_name
	) t1 
JOIN
	(
		-- top sum of invoice totals by state 
		SELECT vendor_state,
				MAX(sum_of_invoices) AS sum_of_invoices
		  FROM 
          (
				-- sum of invoice totals by vendor 
				SELECT vendor_state, vendor_name, 
                       SUM(invoice_total) AS sum_of_invoices 
				  FROM vendors v 
                  JOIN invoices i ON v.vendor_id = i.vendor_id 
				 GROUP BY vendor_state, vendor_name
			) t2 
            GROUP BY vendor_state
	) t3
	ON t1.vendor_state = t3.vendor_state 
   AND t1.sum_of_invoices = t3.sum_of_invoices
ORDER BY vendor_state;
