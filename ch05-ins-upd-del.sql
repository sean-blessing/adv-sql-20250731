-- ch05 insert update delete

-- p. 143 creating a copy of a table
CREATE TABLE invoices_copy AS
SELECT *
  FROM invoices;
  
CREATE TABLE terms_copy AS
SELECT *
  FROM terms;

-- p. 145
INSERT INTO terms_copy (terms_description, terms_due_days)
VALUES ('Net due 120 days', 120),
	   ('Net due 150 days', 150);

select *
  from terms_copy;
  
-- p. 151 update
-- update the primary key for the 120 days, 150 days records
UPDATE terms_copy
   SET terms_id = 6
 WHERE terms_due_days = 120;
UPDATE terms_copy
   SET terms_id = 7
 WHERE terms_due_days = 150;

-- insert one more row to demo pk auto increment
INSERT INTO terms_copy (terms_description, terms_due_days)
VALUES ('Net due 180 days', 180);

-- p. 155 delete
-- delete 120 days
-- SELECT *
DELETE
  FROM terms_copy
 WHERE terms_id = 6;

-- delete 150, 180
-- SELECT *
DELETE
  FROM terms_copy
 WHERE terms_id IN (7,8);
 
-- insert a new record
INSERT INTO terms_copy (terms_description, terms_due_days)
VALUES ('Net due 999 days', 999);

DELETE 
  FROM terms_copy
 WHERE terms_id = 9;
