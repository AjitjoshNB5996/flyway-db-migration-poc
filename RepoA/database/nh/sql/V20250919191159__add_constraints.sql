CREATE TRIGGER enforce_email_not_null
BEFORE INSERT ON users
FOR EACH ROW
WHEN NEW.email IS NULL
BEGIN
    SELECT RAISE(ABORT, 'Email cannot be null');
END;