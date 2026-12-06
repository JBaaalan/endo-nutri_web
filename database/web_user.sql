-- Read-only user for the Flask web application (least privilege)
CREATE USER 'web_user'@'localhost' IDENTIFIED BY 'CHANGE_ME';
GRANT SELECT ON endo_nutri.* TO 'web_user'@'localhost';