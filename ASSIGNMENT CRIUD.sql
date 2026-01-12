CREATE DATABASE contacts_manager;
CREATE TABLE contacts (
    id SERIAL PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    email VARCHAR(200) NOT NULL UNIQUE,
    phone VARCHAR(25) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO contacts (name, email, phone)
VALUES ('Amola Priyadarshi', 'amola@gmail.com', '9876543210');
SELECT * FROM contacts;
SELECT * FROM contacts WHERE id = 1;
UPDATE contacts
SET name = 'Amola P.',
    email = 'amola.p@example.com',
    phone = '9123456789',
    updated_at = CURRENT_TIMESTAMP
WHERE id = 1;
UPDATE contacts
SET phone = '9000011111',
    updated_at = CURRENT_TIMESTAMP
WHERE id = 1;
DELETE FROM contacts WHERE id = 1;

ALTER TABLE contacts ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
UPDATE contacts
SET is_deleted = TRUE
WHERE id = 1;
SELECT * FROM contacts WHERE is_deleted = FALSE;

SELECT COUNT(*) FROM contacts WHERE email = 'amola@gmail.com';
SELECT * FROM contacts
WHERE name LIKE '%Amola%' OR email LIKE '%gmail%';
SELECT * FROM contacts ORDER BY name ASC;
SELECT * FROM contacts
LIMIT 10 OFFSET 0;














