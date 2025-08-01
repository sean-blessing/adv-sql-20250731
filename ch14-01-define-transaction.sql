-- c13 Language Skills &  h14 transactions

-- p. 394 'delimiter //' changes end-of-statement from ; to //
DELIMITER //

-- p. 394 create the procedure
CREATE PROCEDURE test() 
-- p. 394 block of code starts with BEGIN, ends with END
BEGIN
	-- p. 394 declare a variable, p. 422 sets to false
	DECLARE sql_error BOOL DEFAULT FALSE;
    
    -- p. 394 create condition handler sets sql_error to true if SQL error occurs
	DECLARE CONTINUE HANDLER FOR SQLEXCEPTION 
		SET sql_error = TRUE; 
        
	START TRANSACTION; 
    
    INSERT INTO invoices
	VALUES (115, 34, 'ZXA-080', '2023-01-18', 14092.59, 0, 0, 3, '2023-04-18', NULL);
		
    INSERT INTO invoice_line_items
	VALUES (115, 1, 160, 4447.23, 'HW upgrade'); 
        
    INSERT INTO invoice_line_items
	VALUES (115, 2, 167, 9645.36, 'OS upgrade');
	
	IF sql_error = FALSE THEN 
		COMMIT;
		SELECT 'The transaction was committed.'; 
	ELSE 
		ROLLBACK;
		SELECT 'The transaction was rolled back.'; 
	END IF;
END//

-- NOTE: ch14 doesn't discuss how to call this procedure.
--       see ch15 p. 439
CALL test();
