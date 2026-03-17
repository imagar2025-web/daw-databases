use jardineria;
#Obtener el nombre de los clientes cuyo limite de crétido es inferior a la media de los pagos 
#de cada cliente
select NombreCliente from clientes 
where LimiteCredito < (select avg(cantidad) from pagos 
						where pagos.Codigocliente = clientes.codigocliente);
