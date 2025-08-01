DROP TRIGGER IF EXISTS vendors_before_update;

DELIMITER //

CREATE TRIGGER vendors_before_update 
	BEFORE UPDATE ON vendors 
    FOR EACH ROW
BEGIN 
	SET NEW.vendor_state = UPPER(NEW.vendor_state); 
END//

DELIMITER ;