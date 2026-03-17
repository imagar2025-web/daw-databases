

create table productos2 select * from productos;

update productos set precioventa=precioventa*floor(0.8)
where codigoproducto  in 
(select codigoproducto from productos2 p1 where cantidadEnStock>
				(select min(cantidadenstock) from productos2 p2 
										where p1.proveedor=p2.proveedor));
                                                                                            
select codigoproducto from productos2 p1 where cantidadEnStock>(select min(cantidadenstock) from productos2 p2 
																							where p1.proveedor=p2.proveedor);
                                                                                            
#Cambiar todos los clientes de Paris a Sydney y asignarle como rep ventas a  Mariko Kish

update clientes set ciudad='Sydney',CodigoEmpleadoRepVentas = (select CodigoEmpleado from empleados where nombre like 'Mariko' and Apellido1 like 'Kish')
where ciudad like 'Paris';

delete from clientes 
where CodigoCliente in (select CodigoCliente from pagos where year(FechaPago) < 2008);

#¿Cuáles son los clientes que tienen pedidos pendientes? 
#Muestra el nombre del cliente, el nombre y apellido del contacto,
#el teléfono, el código del pedido, la fecha en que se realizó el pedido
#, la fecha esperada de entrega, y el estado del pedido. 

/*
#Incrementa un 20% el limite de credito de todos 
aquellos clientes que hayan pedido herramientas del 
proveedor murcia seasons. 
*/

update clientes set LimiteCredito=LimiteCredito*1.2
where  codigoCliente in (select codigoCliente from pedidos inner join detallepedidos
							on pedidos.CodigoPedido=detallepedidos.CodigoPedido 
								inner join productos 
                                on productos.CodigoProducto=detallepedidos.CodigoProducto
									where proveedor like '');

#
select codigoOficina,ciudad from oficinas 
where CodigoOficina in (select CodigoOficina from empleados group by CodigoOficina 
						having count(*)= (select count(*) from empleados group by CodigoOficina
											order by count(*)asc limit 1));
                                            
update oficinas set ciudad='Madrid',pais='España',region='Madrid',codigopostal=245
					,telefono='4667765',lineaDireccion1='Calle vereda'
where codigoOficina in (select CodigoOficina from empleados group by CodigoOficina 
						having count(*)= (select count(*) from empleados group by CodigoOficina
											order by count(*)asc limit 1));
                                            
/*
#Incrementar un 10% el limite de credito de
 los clientes que viven en la ciudad del cliente cuyo 
 limite de credito es el más alto. 
*/
 create table clientes2 (select * from clientes);                                           
UPDATE clientes
SET limiteCredito = limiteCredito * 1.1
WHERE ciudad = (
    SELECT ciudad
    FROM clientes2
    WHERE limiteCredito = (SELECT MAX(limiteCredito)
        FROM clientes2)); 
        
/*
#Aumentar en 15 unidades el stock de todos los productos
 pertenecientes a la gama “Frutales” cuyo stock actual sea menor a 10 unidades.
*/

update productos set cantidadEnStock=cantidadEnStock +15
where codigoProducto in (select codigoProducto from productos2 
							where gama like '%Frutales%');
                            
/*
Actualizar el representante de ventas 
a Kevin Fallmer para todos los clientes que tengan
un limite de credito inferior a 5.000 
*/

