-- ch06 summary queries
-- group by/having - invoices > 2000
SELECT vendor_id, ROUND(AVG(invoice_total), 2) AS avg_inv_amount
  FROM Invoices
 GROUP BY vendor_id
 HAVING AVG(invoice_total) > 2000
 ORDER BY avg_inv_amount DESC;