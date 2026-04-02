CREATE OR REPLACE FUNCTION search_contacts(p text)
RETURNS TABLE(id int, first_name VARCHAR, phone VARCHAR) 
AS $$
BEGIN
    RETURN QUERY 
    SELECT * FROM contacts c
    WHERE c.first_name ILIKE '%' || p || '%'
    OR c.phone ILIKE '%'|| p || '%';
END;
$$ LANGUAGE plpgsql;




CREATE OR REPLACE FUNCTION pagination(lim int, offs int)
RETURNS TABLE(id int, first_name VARCHAR, phone VARCHAR)
AS $$
BEGIN
    RETURN QUERY
    SELECT *
    FROM contacts
    ORDER BY id
    LIMIT lim OFFSET offs;
END;
$$ LANGUAGE plpgsql;