DROP TRIGGER IF EXISTS invoices_after_insert;
DROP TRIGGER IF EXISTS invoices_after_delete;

DELIMITER //

CREATE TRIGGER invoices_after_insert
  AFTER INSERT ON invoices
  FOR EACH ROW
BEGIN
    INSERT INTO invoices_audit VALUES
    (NEW.vendor_id, NEW.invoice_number, NEW.invoice_total, 
    'INSERTED', NOW());
END//

CREATE TRIGGER invoices_after_delete
  AFTER DELETE ON invoices
  FOR EACH ROW
BEGIN
    INSERT INTO invoices_audit VALUES
    (OLD.vendor_id, OLD.invoice_number, OLD.invoice_total, 
    'DELETED', NOW());
END//

DELIMITER ;

-- make sure that there is at least one record to delete
INSERT INTO invoices VALUES 
(116, 34, 'ZXA-080', '2023-02-01', 14092.59, 0, 0, 3, '2023-03-01', NULL);

DELETE FROM invoices WHERE invoice_id = 116;

SELECT * FROM invoices_audit;

-- clean up
-- DELETE FROM invoices_audit;
