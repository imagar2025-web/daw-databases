-- Introducción al lenguaje SQL y DML
-- SQL (Structured Query Language) es un lenguaje utilizado para gestionar bases de datos relacionales.
-- Sus principales componentes son:
-- 1. DDL (Data Definition Language): Define la estructura de la base de datos (CREATE, ALTER, DROP).
-- 2. DML (Data Manipulation Language): Manipula los datos almacenados (SELECT, INSERT, UPDATE, DELETE).
-- 3. DCL (Data Control Language): Controla los permisos y accesos (GRANT, REVOKE).

-- Consultas básicas con SELECT
-- La sentencia SELECT se utiliza para recuperar datos de una o más tablas.
-- Obtener todos los registros de una tabla
SELECT * FROM empleados;

-- Obtener registros con columnas específicas
SELECT nombre, salario FROM empleados;

-- Filtrado de registros con WHERE
-- WHERE se usa para establecer condiciones sobre los registros que se recuperan.
SELECT * FROM empleados WHERE salario > 2000;

-- Uso de operadores lógicos en condiciones
-- AND: Ambas condiciones deben cumplirse.
-- OR: Al menos una de las condiciones debe cumplirse.
-- NOT: Niega una condición dada.
SELECT * FROM empleados WHERE salario > 2000 AND departamento = 'Ventas';

-- Uso de IN para comparar múltiples valores en una columna
SELECT * FROM empleados WHERE departamento IN ('Ventas', 'Marketing');

-- Uso de BETWEEN para definir un rango de valores
SELECT * FROM empleados WHERE salario BETWEEN 1500 AND 3000;

-- Filtros de agrupación con GROUP BY y HAVING
-- GROUP BY agrupa los registros que tienen el mismo valor en una columna específica.
-- HAVING permite filtrar estos grupos según una condición agregada.
SELECT departamento, AVG(salario) AS salario_promedio
FROM empleados
GROUP BY departamento
HAVING AVG(salario) > 2500;
-- Consultas correlacionadas
-- Una consulta correlacionada es una subconsulta que depende de la consulta principal.
-- Se ejecuta una vez por cada fila procesada en la consulta principal, lo que puede hacerla menos eficiente.
-- Ejemplo: Obtener los empleados cuyo salario es mayor que el salario promedio de su propio departamento.
SELECT nombre FROM empleados e1
WHERE salario > (SELECT AVG(salario) FROM empleados e2 WHERE e1.departamento = e2.departamento);

-- Tipos de JOINS y cómo actúan
-- Los JOINS se utilizan para combinar datos de múltiples tablas en una sola consulta.

-- 1. INNER JOIN: Devuelve solo las filas que tienen coincidencias en ambas tablas.
SELECT empleados.nombre, departamentos.nombre FROM empleados
INNER JOIN departamentos ON empleados.id_departamento = departamentos.id;

-- 2. LEFT JOIN: Devuelve todas las filas de la tabla izquierda y las coincidencias de la tabla derecha.
-- Si no hay coincidencia, las columnas de la tabla derecha tendrán valores NULL.
SELECT empleados.nombre, departamentos.nombre FROM empleados
LEFT JOIN departamentos ON empleados.id_departamento = departamentos.id;

-- 3. RIGHT JOIN: Devuelve todas las filas de la tabla derecha y las coincidencias de la tabla izquierda.
-- Si no hay coincidencia, las columnas de la tabla izquierda tendrán valores NULL.
SELECT empleados.nombre, departamentos.nombre FROM empleados
RIGHT JOIN departamentos ON empleados.id_departamento = departamentos.id;

-- 4. FULL OUTER JOIN: Devuelve todas las filas de ambas tablas, con valores NULL cuando no haya coincidencias.
-- No está disponible en MySQL directamente, pero puede simularse con UNION de LEFT y RIGHT JOIN.
SELECT empleados.nombre, departamentos.nombre FROM empleados
LEFT JOIN departamentos ON empleados.id_departamento = departamentos.id
UNION
SELECT empleados.nombre, departamentos.nombre FROM empleados
RIGHT JOIN departamentos ON empleados.id_departamento = departamentos.id;

-- 5. CROSS JOIN: Devuelve el producto cartesiano de ambas tablas, es decir, todas las combinaciones posibles.
SELECT empleados.nombre, departamentos.nombre FROM empleados
CROSS JOIN departamentos;

-- 6. SELF JOIN: Un JOIN de una tabla consigo misma, útil para relaciones jerárquicas.
-- Ejemplo: Obtener los empleados junto con el nombre de su supervisor.
SELECT e1.nombre AS Empleado, e2.nombre AS Supervisor FROM empleados e1
LEFT JOIN empleados e2 ON e1.supervisor_id = e2.id;

-- Subconsulta para obtener empleados con salario mayor al promedio
SELECT nombre FROM empleados WHERE salario > (SELECT AVG(salario) FROM empleados);

-- Manipulación de datos (INSERT, UPDATE, DELETE)
-- Insertar un nuevo registro en una tabla
INSERT INTO empleados (nombre, salario, departamento) VALUES ('Juan Perez', 2500, 'IT');
-- El insert into es capa de usar diferentes tablas para componer la insercción
-- con una consulta de una o varias tablas además de literales
INSERT INTO empleados SELECT 'Juan',salario,deptno 
		FROM empleados WHERE salario = (SELECT AVG(salario) FROM empleados);
-- Actualizar registros existentes en una tabla
UPDATE empleados SET salario = 3000 WHERE nombre = 'Juan Perez';
-- tambien se puede realizar una consulta para buscar el valor de actualización
-- IMPORTANTE: en el set no se puede emplear expresamente el uso del like 
-- y si se requiere consultar la misma tabla se debera crear una tabla temporal 
CREATE TEMPORARY TABLE empleados2 (select * from empleados);
UPDATE empleados set salario = (select avg(salario) from empleados2);

-- Eliminar registros de una tabla
-- funciona igual que los registros en el insert into
DELETE FROM empleados WHERE nombre = 'Juan Perez';

-- Índices en SQL
-- Los índices mejoran la velocidad de las consultas al permitir una búsqueda más rápida en una tabla.
-- Tipos de índices:
-- 1. PRIMARY KEY: Índice único que identifica de manera exclusiva cada fila en una tabla.
-- 2. UNIQUE: Garantiza que los valores de una columna sean únicos.
-- 3. INDEX (NORMAL): Mejora la búsqueda en columnas específicas pero permite valores duplicados.
-- 4. FULLTEXT: Se usa para búsquedas de texto completo en columnas tipo CHAR, VARCHAR o TEXT.
-- 5. SPATIAL: Índices para datos espaciales utilizados en bases de datos geográficas.

-- Crear un índice simple en una columna para acelerar búsquedas
CREATE INDEX idx_empleados_nombre ON empleados (nombre);

-- Crear un índice único en una columna para evitar valores duplicados
CREATE UNIQUE INDEX idx_empleados_dni ON empleados (dni);

-- Crear un índice compuesto en varias columnas para consultas que las usen juntas
CREATE INDEX idx_empleados_depto_salario ON empleados (departamento, salario);

-- Ver los índices de una tabla
SHOW INDEX FROM empleados;

-- Eliminar un índice si ya no es necesario
DROP INDEX idx_empleados_nombre ON empleados;

-- Transacciones y control de concurrencia
-- Una transacción es una serie de operaciones que deben ejecutarse completamente o no ejecutarse en absoluto.
START TRANSACTION;
UPDATE empleados SET salario = salario + 500 WHERE departamento = 'IT';
COMMIT; -- Guarda los cambios de la transacción
-- Si ocurre un error, se puede deshacer con ROLLBACK
ROLLBACK;

-- Índices para mejorar la búsqueda
-- Los índices aceleran la búsqueda de datos en tablas grandes.
CREATE INDEX idx_empleados_nombre ON empleados (nombre);

-- Vistas para simplificar consultas y mejorar la seguridad
-- Una vista es una consulta almacenada que proporciona una abstracción de los datos subyacentes.
-- Permiten mostrar solo ciertas columnas o filtrar información sensible.
-- Son útiles para evitar accesos directos a las tablas originales.
CREATE VIEW vista_empleados_IT AS 
SELECT nombre, codigooficina
FROM empleados 
WHERE nombre like 'Luis';

-- Modificar una vista existente
CREATE OR REPLACE VIEW vista_empleados_IT AS 
SELECT nombre,codigooficina, puesto 
FROM empleados 
WHERE nombre like 'Laura';

-- Eliminar una vista si ya no es necesaria
DROP VIEW vista_empleados_IT;

-- Gestión de usuarios y privilegios
-- Crear un usuario con contraseña
drop user 'usuario1'@'localhost';
CREATE USER 'usuario1'@'localhost' IDENTIFIED BY 'password';
-- Otorgar privilegios de acceso a la base de datos
GRANT SELECT, INSERT ON *.* TO 'usuario1'@'localhost';
REVOKE select,insert  on *.* from 'usuario1'@'localhost';
-- Backup y restauración de bases de datos
-- Existen varias formas de hacer backups en MySQL:

-- 1. Backup de una base de datos completa
mysqldump -u root -p empresa > backup.sql

-- 2. Backup de dos tablas específicas
mysqldump -u root -p empresa empleados departamentos > backup.sql

-- 3. Backup de múltiples bases de datos
mysqldump -u root -p --databases empresa otra_bd > backup.sql

-- 4. Backup de todas las bases de datos del servidor
mysqldump -u root -p --all-databases > backup.sql

-- 5. Backup de una base de datos en un servidor externo
mysqldump -h 192.168.1.100 -u root -p empresa > backup.sql

-- Restauración de una copia de seguridad en MySQL
-- 1. Restaurar una base de datos completa desde un archivo SQL
mysql -u root -p empresa < backup.sql

-- 2. Restaurar todas las bases de datos desde un backup general
mysql -u root -p < backup.sql

-- 3. Restaurar una base de datos en un servidor remoto
mysql -h 192.168.1.100 -u root -p empresa < backup.sql
