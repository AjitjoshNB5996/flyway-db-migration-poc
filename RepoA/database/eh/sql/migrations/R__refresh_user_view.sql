DROP VIEW IF EXISTS user_summary;
CREATE VIEW user_summary AS
SELECT id, name, email FROM users WHERE email LIKE '%@example.com';