/*
 Dar de alta un nueio artculo de ‘Primera’ categoría para los fabricantes de ‘FRANCIA’ y
abastecer con cinco unidades de ese artculo a todas las tendas y en la fecha de hoy
*/

insert into pedidos 
(NIF, ARTICULO, COD_FABRICANTE, PESO, CATEGORIA, FECHA_PEDIDO, UNIDADES_PEDIDAS)
select  NIF, 'Croissant', cod_fabricante, 2 ,'Primera', curdate(), 5 
from fabricantes inner join tiendas where pais like 'FRANCIA'; 
/*
 Dar de alta una tenda en la proiincia de ‘MADRID’ y abastecerla con 20 unidades de cada
uno de los artculos existentes
*/
insert into tiendas 
values ('324324-d','nuevaTienda','calle pepito','Ciempozuelos','Madrid',28350);

insert into pedidos 
select '324324-d',articulo,COD_FABRICANTE,PESO,CATEGORIA,date(now()),20
from articulos;

select '324324-d',articulo,COD_FABRICANTE,PESO,CATEGORIA,date(now()),20
from articulos;

/*
 Realizar una ienta para todas las tendas de la proiincia de ‘TOLEDO’ de 10 unidades en
los artculos de ‘Primera’ categoría.
*/
insert into ventas
select t.nif,a.articulo,a.COD_FABRICANTE,a.PESO,a.CATEGORIA,date(now()),10 from articulos a inner join tiendas t
    where t.provincia like '%Toledo%' and a.categoria like 'Primera';

select t.nif,a.articulo,a.COD_FABRICANTE,a.PESO,a.CATEGORIA,date(now()),10 from articulos a inner join tiendas t
    where t.provincia like '%Toledo%' and a.categoria like 'Primera';


/*
Cambiar todos los artculos de ‘Primera’ categoría a ‘Segunda’ categoría del país ‘ITALIA’.
*/
start transaction;
update articulos set categoria='Segunda'
where categoria like '%Primera%' and COD_FABRICANTE in (select COD_FABRICANTE from fabricantes 
															where pais like 'Italia');
rollback;
/*
Eliminar aquellas tendas que no han realizado ientas.
*/

delete  from tiendas 
where nif not in (select nif from ventas);
                    
/*
Dar de alta dos tendas en la proiincia de ‘SEVILLA’ y abastecerlas con 30 unidades de artculos de la
marca de fabricante ‘GALLO’.
*/

insert into tiendas values ('csdc','tiendaSevilla1','calleSevilla1','poblacion1','Sevilla',2324);                
insert into tiendas values ('csdv444v','tiendaSevilla2','calleSevilla2','poblacion2','Sevilla',2333);

insert into pedidos 
select 'csdc',articulo,cod_fabricante,peso,categoria,date(now()),30 from articulos a 
where  a.COD_FABRICANTE in (select COD_FABRICANTE from fabricantes where nombre like 'GALLO');
insert into pedidos 
select 'csdv444v',articulo,cod_fabricante,peso,categoria,date(now()),30 from articulos a 
where  a.COD_FABRICANTE in (select COD_FABRICANTE from fabricantes where nombre like 'GALLO');
                                                                            
/*
Cambiar los datos de la tenda con NIF ‘1111-A’ igualándolos a los de la tenda con NIF ‘2222-A’.
*/
drop table t;
create temporary table t (select * from tiendas where nif like '2222-A');
UPDATE tiendas
SET tiendas.nombre = (select nombre from t where nif like '2222-A'),
    tiendas.direccion = (select direccion from t where nif like '2222-A'),
    tiendas.poblacion = (select poblacion from t where nif like '2222-A'),
    tiendas.provincia = (select provincia from t where nif like '2222-A'),
    tiendas.codpostal = (select codpostal from t where nif like '2222-A')
WHERE tiendas.nif LIKE '1111-A'; 

/*
Borrar los pedidos que no tengan tenda.
*/

delete from pedidos 
where nif is null or nif not in (select nif from tiendas);

/*
Eliminar los artculos que no hayan tenido ni compras ni ientas.
*/
DELETE FROM ARTICULOS 
	WHERE (ARTICULO, COD_FABRICANTE, PESO, CATEGORIA) NOT IN
		(SELECT ARTICULO, COD_FABRICANTE, PESO, CATEGORIA FROM PEDIDOS) AND (ARTICULO, COD_FABRICANTE, PESO, CATEGORIA) NOT IN
			(SELECT ARTICULO, COD_FABRICANTE, PESO, CATEGORIA FROM VENTAS); 


/*
Restar uno a las unidades de los últmos pedidos de la tenda con NIF ‘5555-B’.
*/
create temporary table p (select * from pedidos);
update pedidos set UNIDADES_PEDIDAS=UNIDADES_PEDIDAS-1
where fecha_pedido in (select max(Fecha_pedido) from p where nif like '5555-B');

select * from pedidos where FECHA_PEDIDO = (select max(FECHA_PEDIDO) from  pedidos where nif like '5555-B')  ;

/*

*/
 INSERT INTO VENTAS
	(NIF, ARTICULO, COD_FABRICANTE, PESO, CATEGORIA, FECHA_PEDIDO, UNIDADES_PEDIDAS) 
		SELECT '5555-B', ARTICULO, COD_FABRICANTE, PESO, CATEGORIA, NOW(), 10 FROM VENTAS 
			WHERE (ARTICULO, COD_FABRICANTE, PESO, CATEGORIA) IN
				(SELECT ARTICULO, COD_FABRICANTE, PESO, CATEGORIA FROM VENTAS WHERE UNIDADES_VENDIDAS >= 30); 
                
 INSERT INTO VENTAS 
		SELECT '5555-B', ARTICULO, COD_FABRICANTE, PESO, CATEGORIA, date(NOW()), 10 FROM VENTAS 
			WHERE (articulo,cod_fabricante,peso,categoria) IN
				(SELECT articulo,cod_fabricante,peso,categoria FROM VENTAS group by articulo,cod_fabricante,peso,categoria having sum(UNIDADES_VENDIDAS) >= 30); 

SELECT ARTICULO,sum(unidades_vendidas) FROM VENTAS group by articulo having sum(UNIDADES_VENDIDAS) >= 30;
/*
Borrar los pedidos de ‘Primera’ categoría cuyo país de procedencia sea ‘BELGICA’.
*/

delete from pedidos
where categoria like 'Primera' and COD_FABRICANTE in (select COD_FABRICANTE from fabricantes where pais like 'Belgica');

/*
Insertar un pedido de 20 unidades en la tenda ‘1111-A’ con el artculo que mayor número de ientas
haya realizado.
*/
insert into pedidos select '1111-A',ARTICULO,COD_FABRICANTE,PESO,CATEGORIA,date(now()),20 from ventas
where UNIDADES_VENDIDAS = (select max(UNIDADES_VENDIDAS) from ventas);

/*
Modifcar aquellos pedidos en los que la cantdad pedida sea superior a las existencias del artculo,
asignando el 20 por ciento de las existencias a la cantdad que se ha pedido.
*/
UPDATE pedidos 
SET 
    UNIDADES_PEDIDAS = (UNIDADES_PEDIDAS * 1 , 2)
WHERE
    SUM(unidades_pedidas) IN (SELECT 
            SUM(unidades_pedidas)
        FROM
            pedidos
                INNER JOIN
            ventas ON pedidos.NIF = ventas.NIF
        GROUP BY articulo
        HAVING SUM(UNIDADES_PEDIDAS) < SUM(UNIDADES_VENDIDAS));
/*
realiza una rebaja del 20% a todos los productos de cada proveedor que superen la cantidad de Stock minima de cada uno de los preveedores.
Cada proveedor quiere realizar una rebaja del 20% en todos sus productos que superen la cantidad en Stock del producto cuyo Stock para ese proveedor es el menor.
*/
create temporary table p (select  *from productos);
create temporary table p1 (select  *from productos);
update productos set precioVenta=precioVenta*0.8
where CantidadEnStock > (select min(p.CantidadEnStock) from p where p.Proveedor =p1.Proveedor)
;
 
 select min(p.CantidadEnStock) from p where p.Proveedor =productos.Proveedor;
select min(p.CantidadEnStock),proveedor from p group  by p.proveedor;
select proveedor from productos;

#eliminar los pedidos mas antiguos de los clientes de cada ciudad y que la oficina de su representante de ventas este en madrid 
create temporary table pedidos1(select * from pedidos);
delete from pedidos 
where FechaEntrega in (select pedidos1.min(FechaEntrega) from pedidos1 group by pedidos1.CodigoCliente);

create temporary table c1 (select * from clientes);
delete from clientes 
where LimiteCredito in (select min(LimiteCredito) from c1);
#insertar como cliente al director de la oficina de tokio cuyo nombre empieza por N el codigo del ultimo cliente sera mayor del ultimo más uno
insert into clientes 
select (select max(codigocliente) + 1 from clientes  ),nombre,Apellido1,Apellido2,telefono,fax,lineaDireccion1,null,ciudad,Region,Pais,codigoPostal,null,1000
from oficinas natural join empleados 
where oficinas.ciudad like 'TOKIO' and empleados.CodigoJefe is null and empleados.nombre like 'N%';
