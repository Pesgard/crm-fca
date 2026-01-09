CREATE DATABASE IF NOT EXISTS `vtiger75` DEFAULT CHARACTER SET utf8 COLLATE utf8_general_ci;
-- Verifica si el usuario no existe y lo crea con privilegios
CREATE USER IF NOT EXISTS 'vtiger-admin'@'localhost';
CREATE USER IF NOT EXISTS 'vtiger-admin'@'127.0.0.1';
CREATE USER IF NOT EXISTS 'vtiger-admin'@'::1';
-- Crea passwords se usuario
SET PASSWORD FOR 'vtiger-admin'@'localhost' = PASSWORD('Gercanada123');
SET PASSWORD FOR 'vtiger-admin'@'127.0.0.1' = PASSWORD('Gercanada123');
SET PASSWORD FOR 'vtiger-admin'@'::1' = PASSWORD('Gercanada123');
    -- asignar privilegios
GRANT ALL PRIVILEGES ON `vtiger75`.* TO 'vtiger-admin'@'localhost' WITH GRANT OPTION;
GRANT ALL PRIVILEGES ON `vtiger75`.* TO 'vtiger-admin'@'127.0.0.1' WITH GRANT OPTION;
GRANT ALL PRIVILEGES ON `vtiger75`.* TO 'vtiger-admin'@'::1' WITH GRANT OPTION ;
    -- mostrar privilegios asignados
SHOW GRANTS FOR 'vtiger-admin'@'localhost';
SHOW GRANTS FOR 'vtiger-admin'@'127.0.0.1';
SHOW GRANTS FOR 'vtiger-admin'@'::1';

-- allow from any host 
CREATE USER IF NOT EXISTS 'vtiger-admin'@'%';
SET PASSWORD FOR 'vtiger-admin'@'%' = PASSWORD('Gercanada123');
GRANT ALL PRIVILEGES ON `vtiger75`.* TO 'vtiger-admin'@'%' WITH GRANT OPTION ;
FLUSH PRIVILEGES;

-- set global mode execute one time
SET GLOBAL sql_mode = 'ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';