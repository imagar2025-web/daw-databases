use coches;

create database pop;

create table vehiculos(
	Matricula varchar(50),
    Modelo varchar(25),
    Marca varchar(25)
)engine=InnodB;
# --------------------------------COMANDO SELECT--------------------------------

-- Uso básico de WHERE: Filtra los registros que cumplen una condición específica
SELECT * FROM empleados WHERE edad > 30; -- Muestra empleados con edad mayor a 30

-- Operadores relacionales: Comparan valores entre columnas y constantes
SELECT * FROM productos WHERE precio >= 100; -- Muestra productos con precio igual o superior a 100
SELECT * FROM clientes WHERE nombre = 'Juan'; -- Muestra clientes cuyo nombre sea exactamente 'Juan'
SELECT * FROM pedidos WHERE estado <> 'Enviado'; -- Muestra pedidos cuyo estado no sea 'Enviado'

-- Operadores lógicos: Permiten combinar múltiples condiciones
SELECT * FROM empleados WHERE edad > 30 AND ciudad = 'Madrid'; -- Muestra empleados mayores de 30 que vivan en Madrid
SELECT * FROM clientes WHERE ciudad = 'Barcelona' OR ciudad = 'Valencia'; -- Muestra clientes que estén en Barcelona o Valencia
SELECT * FROM pedidos WHERE NOT estado = 'Cancelado'; -- Muestra pedidos que no estén cancelados

-- Uso de paréntesis para agrupar condiciones y cambiar la precedencia
SELECT * FROM empleados WHERE (edad > 30 AND ciudad = 'Madrid') OR cargo = 'Gerente'; -- Muestra empleados mayores de 30 en Madrid o que sean Gerentes

-- Operador IN: Verifica si un valor está dentro de una lista de valores
SELECT * FROM empleados WHERE ciudad IN ('Madrid', 'Barcelona', 'Valencia'); -- Muestra empleados en cualquiera de estas ciudades

-- Operador BETWEEN: Selecciona valores dentro de un rango, inclusivo
SELECT * FROM productos WHERE precio BETWEEN 50 AND 200; -- Muestra productos con precios entre 50 y 200

-- Operador LIKE: Busca patrones en cadenas de texto
SELECT * FROM clientes WHERE nombre LIKE 'J%'; -- Nombres que comienzan con 'J'
SELECT * FROM clientes WHERE nombre LIKE '%ez'; -- Nombres que terminan en 'ez'
SELECT * FROM clientes WHERE nombre LIKE '_a%'; -- Nombres con 'a' en la segunda posición

-- IS NULL e IS NOT NULL: Filtran registros con valores nulos o no nulos
SELECT * FROM pedidos WHERE fecha_envio IS NULL; -- Muestra pedidos sin fecha de envío
SELECT * FROM pedidos WHERE fecha_envio IS NOT NULL; -- Muestra pedidos que sí tienen fecha de envío

-- LIMIT: Restringe el número de resultados devueltos
SELECT * FROM clientes WHERE ciudad = 'Madrid' LIMIT 5; -- Muestra solo los primeros 5 clientes de Madrid

-- ORDER BY: Ordena los resultados según una columna
SELECT * FROM productos WHERE precio > 50 ORDER BY precio DESC; -- Muestra productos con precio mayor a 50, ordenados de mayor a menor


# --------------------------------COMANDO INSERT--------------------------------

insert into vehiculos (Matricula, Modelo, Marca) values ('Ibiza','Seat','4123 BFH'); 
select * from vehiculos;

use jardineria;	
insert into pagos 
select codigoCliente,'PayPal', 'asdsadsad', date(now()),49999 from clientes 
where nombreCLiente like '%Tendo Garden%';

select codigocliente,'PayPal', 'asdsadsad', date(now()) from clientes 
where nombreCLiente like '%Tendo Garden%';

# --------------------------------COMANDO DELETE--------------------------------

#Para borrado de filas aplicamos el sifuiente comando 
#Sintaxsis
#delete from tabla where [filtro];
select nombre from empleados
where codigoEmpleado not in (select codigoEmpleadoRepVentas from clientes)
and Puesto like 'Representante ventas';
#Creacion de una tabla copiando todo el contenido de la otra
create table empleados2 select * from empleados;
#Creación de tablas temporales 
create temporary table empleados2 select* from empleados;
SELECT * FROM EMPLEADOS;

# --------------------------------COMANDO UPDATE--------------------------------
#SINTAXSIS
/*(UPDATE NOMBRE_TABLA
SET (EN EL SET NO PERMITE EL USO DEL LIKE SOLO EL =) NOMBRE_COL1=EXPR1 [NOMBRE_COL2=EXPRE2]
[WHERE (FILTRO)];)*/

#EJEMPLO
UPDATE JUGADORES SET NOMBRE_EQUIPO = '%kNICKS%'
wHERE NOMBRE LIKE 'PAU GASOL';
#CON MAS DE UN UPDATE 
UPDATE JUGADORES SET NOMBRE_EQUIPO = 'KNICKS', PESO = 210
WHERE NOMBRE = 'PAU GASOL';

#SUBCONSULTAS EN LOS UPDATES
#Sintaxsis
UPDATE JUGADORES SET NOMBRE_EQUIPOS = (SELECT NOMBRE...)
WHERE NOMBRE LIKE 'PAU GASOL';

# --------------------------------VISTAS--------------------------------

/*
-Resurso de consulta de las bases de datos (Mayor seguridad de los datos).
-Una vista es una DB virtual que se carga de la base siendo esta una foto fija pudiendo 
 enseñar una parte de estas bases de datos.
-Menor tiempo de ejecucion ya que se compila una sola vez.
*/
/*SINTAXIS CREACIÓN: CREATE [OR REPLACE] VIEW [ESQUEMA.]NOMBRE_VISTA 
			[(LISTA-COLUMNAS)] AS SENTENCIA-SELECT
            [wITH][CASCADED | LOCAL]CHECK OPTION
SINTAXIS ELIMINACIÓN: DROP VIEW[ESQUEMA.]NOMBRE_VISTA
*/
#EJEMPLO:
drop  view totalesPedidos;
CREATE VIEW totalesPedidos (CodigoPedido,Cliente,Total)
as select Pedidos.CodigoPedido,Clientes.NombreCliente,sum(detallepedidos.Cantidad*detallepedidos.PrecioUnidad)
from clientes
	inner join pedidos on clientes.codigocliente=pedidos.codigoCliente
	inner join detallepedidos on pedidos.CodigoPedido=detallepedidos.CodigoPedido
Group by pedidos.codigoPedido,clientes.NombreCliente;

select Pedidos.CodigoPedido,Clientes.NombreCliente,sum(detallepedidos.Cantidad*detallepedidos.PrecioUnidad)
from clientes
	inner join pedidos on clientes.codigocliente=pedidos.codigoCliente
	inner join detallepedidos on pedidos.CodigoPedido=detallepedidos.CodigoPedido
Group by pedidos.codigoPedido,clientes.NombreCliente;

#CONSULTA DE VISTAS AL IGUAL QUE LAS TABLAS NORMALES.
SELECT * FROM totalespedidos;

#CLAUSULA WITH CHECK  OPTION

#--------------------------------TRANSACCIONES--------------------------------
#Sinstaxis:
start transaction;
#bloque de ejecuciones
#rollback(hechar para atras las operaciones) || commit(confirmacion de las operaciones)

/*
Configuraciones de las transacciones:
set transaction isolation level {
	Read uncommitted 
    Read committed
    repetable read 
    serializable
}
*/
#--------------------------------CREACIÓN DE BACKUP Y EXPORTACIÓN--------------------------------
/*
Consiste en la creacion de un Script de MySLQ 
Hay dos métodos en entorno grafico y por consola, 
en el examen se hara por lo que sería la estrcutura de la consola

COMANDO myslqdump: 
*/
#BACKUP de una base de datos completa.

mysqldump -h localhost -u nombreDelUsuario -p nombreDeLaBBDD > NombreFicharo.sql

#BACKUP de unas tablas en concreto de la base de datos

mysqldump -h localhost -u user -ppasword nombreDeLaBBDD tabla1 tabla2... > NombreFicharo.sql

#BACKUP de mas de una base de datos 

mysqldump -h localhost -u user -ppasword --databases  base1 base2... > NombreFicharo.sql

# Para emplear los script de las bases de datos empleamos el siguiente comando en consola.
❑ Backup de todas las bases de datos
mysqldump –h localhost –u user –p –all-databases > backup.sql

mysql –user nombreDelUsuario -password nombreBD < copia_seguridad.sql
