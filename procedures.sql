CREATE OR REPLACE PROCEDURE ins_upd(
    fname text,
    ph text
)
AS $$
BEGIN
    IF EXISTS(
            SELECT 1 FROM contacts
            WHERE first_name = fname
    ) THEN
        update contacts
        set phone = ph
        where first_name = fname;
    ELSE
        INSERT INTO contacts(first_name, phone)
        VALUES (fname, ph);
    END IF;
END;
$$ LANGUAGE plpgsql;
    

CREATE OR REPLACE PROCEDURE insert_many(
    names text[],
    phones text[]
)
AS $$
DECLARE 
    i INT;
BEGIN
    FOR i IN 1..array_length(names,1)
    LOOP
        IF phones[i] ~ '[0-9]{3,}$' THEN
            CALL ins_upd(names[i], phones[i]);
        ELSE
            RAISE NOTICE 'Invalid % - %', names[i],phones[i];
        END IF;
    END LOOP;
END;
$$ LANGUAGE plpgsql;


CREATE OR REPLACE PROCEDURE delete_con(cont text)
AS $$
BEGIN
    DELETE FROM contacts
    WHERE first_name = cont OR phone = cont;
END;
$$ LANGUAGE plpgsql;