SELECT count(*) from pedidos 
WHERE  codigoCliente = (select codigoCLiente from clientes 
							WHERE NombreCliente like '%Naturagua%' limit 1)
                            and codigoPedido in (select CodigoPedido from detallepedidos inner join productos
                            on detallepedidos.CodigoProducto=productos.CodigoProducto
								where Nombre like '%Azadon%' or nombre like '%Pala%');
                                
select c.nombreContacto,p.* from pedidos p inner join clientes c 
on p.CodigoCliente=c.CodigoCliente
where CodigoPedido in (select CodigoPedido from detallepedidos where CodigoProducto not in (select CodigoProducto from productos where nombre like '%Rastrillo de jardin%'));

select nombreCliente from clientes inner join pedidos 
on clientes.codigoCliente=pedidos.codigocliente 
inner join detallepedidos on pedidos.codigoPedido=detallepedidos.codigopedido
group by NombreCliente,LimiteCredito having sum(Cantidad*PrecioUnidad) < LimiteCredito*0.25; 

                                                    
select nombreContacto,telefono from clientes 
where CodigoEmpleadoRepVentas in (select codigoEmpleado from empleados 
									where codigoOficina not in (select codigoOficina where pais like '%ESPAÑA%')
                                    and puesto like '%Director oficina%');


insert into pedidos select 349,date(now()),adddate(curdate(), interval 3 day),null,'Parado',null,codigoCliente
from clientes where NombreCliente like '%Club Golf%';

insert into detallepedidos select 349,codigoProducto,10,PrecioVenta,5,null
from pedidos where codigoClientes in (select codigoCLiente from clientes where nombreCLiente like '%Club de golf puerta de hierro%')
group by codigoProducto order by count(*) desc limit 2;

select 349,detallepedidos.CodigoProducto,10,PrecioVenta,5,null
from pedidos inner join detallepedidos on pedidos.CodigoPedido=detallepedidos.CodigoPedido
inner join productos on detallepedidos.CodigoProducto=productos.CodigoProducto
 where pedidos.CodigoCliente in (select codigoCliente from clientes where nombreCliente like '%club golf%' ) 
group by productos.codigoProducto having count(*)> any (select count(*) from productos group by CodigoProducto order by count(*)) limit 2  ;

select * from pedidos natural join detallepedidos 
where CodigoCliente = (select CodigoCliente from clientes where NombreCliente like '%club golf puerta del hierro%');

insert into empleados 

select 3333,'Monica','Naranjo','Limon','txt','monica@gmail.com',salrio,codigoempleado,'Secretario'
from empleados where (codigooficina,codigoempleado) in (select codigoOficina,CodigoEmpleado from empleados where nombre like '%Oscar%' and Apellido1 like '%Palma%')
;
delete from productos 
where CodigoProducto in (select CodigoProducto from detallepedidos group by CodigoProducto having count(*) < 10);

update producto set precioVenta= (select (avg(precioventa)*1.25) from productos)
where codigoProducto in (select codigoProducto from detallepedidos inner join pedidos
on pedidos.CodigoPedido=detallepedidos.CodigoPedido
							where CodigoPedido in (select CodigoPedido from pedidos where year(now())-1 )
                             group by codigopedido having sum(cantidad) > 10);
                            
select codigoProducto from detallepedidos inner join pedidos
on pedidos.CodigoPedido=detallepedidos.CodigoPedido
							where pedidos.CodigoPedido in (select CodigoPedido from pedidos where fechaPedido = year(now())-1 )
                             group by detallepedidos.CodigoProducto having sum(detallepedidos.Cantidad) > 10;
                             
update clientes set limiteCredito=limiteCredito*1.15
where codigoCliente in (select codigoCliente from pedidos inner join detallepedidos
							on pedidos.CodigoPedido=detallepedidos.CodigoPedido
								where detallepedidos.CodigoProducto in (select CodigoProducto from productos
									where Proveedor like '%HiperGarden tools%'));
                                    
create view examen as 
select clientes.nombreCliente,CodigoProducto,count(*) from clientes natural join 
pedidos natural join detallepedidos
where pedidos.FechaPedido = year(2024) 
group by clientes.NombreCliente,CodigoProducto;

select clientes.nombreCliente,detallepedidos.CodigoProducto,detallepedidos.cantidad from clientes inner join 
pedidos on clientes.codigocliente=pedidos.CodigoCliente
inner join detallepedidos on pedidos.CodigoPedido=detallepedidos.CodigoPedido
where pedidos.FechaPedido like '%2024%' ;

set autocommit=off;
start transaction;
create user 'usuario4'@'localhost' identified by 'kebab';
create user 'usuario5'@'localhost' identified by 'kebab2';
grant update  on jardineria.clientes to 'usuario5'@'localhost' with grant option;
grant select(cantidadEnStock,nombre),update on jardineria.productos to 'usuario4'@'localhost';
revoke select(cantidadEnStock) on jardineria.productos from 'usuario4'@'localhost';
rollback;


