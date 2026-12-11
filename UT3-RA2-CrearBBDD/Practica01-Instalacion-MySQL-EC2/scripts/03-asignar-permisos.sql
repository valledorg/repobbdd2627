GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, ALTER, INDEX
ON empresamario.*
TO 'alumnomario'@'%';

FLUSH PRIVILEGES;

SHOW GRANTS FOR 'alumnomario'@'%';