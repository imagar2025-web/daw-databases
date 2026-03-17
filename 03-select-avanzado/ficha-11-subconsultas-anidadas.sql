use coches;
select * from clientes where ciudad like 'Madrid';

select nombre from marcas order by 1;

select cifc from concesionario where cifc in (select cifc from distribucion where cantidad>18);

select cifc from concesionario where cifc in (select cifc from distribucion where cantidad>10 or cantidad<5 );

select dni, cifm from clientes inner join marcas 
on clientes.ciudad <> marcas.ciudad  ;

select codcoche from distribucion where cifc in (select cifc from concesionario where ciudad like '%Barcelona%');

# Obtener los codcoche suministrados por algún concesionario de ‘BARCELONA’

select codcoche from distribucion where cifc in (select cifc from concesionario where ciudad like '%barcelona%');

#Obtener el codcoche de aquellos coches vendidos a clientes de ‘MADRID’.

select codcoche from ventas where dni in (select dni from clientes where ciudad like '%Madrid%');

#Obtener el codcoche de los coches que han sido adquiridos por un cliente de ‘MADRID’ a un concesionario de Madrid.

select codcoche from ventas where cifc in (select cifc from concesionario where ciudad like '%Madrid%') and dni in (select dni from clientes where ciudad like '%Madrid%');

#Obtener los codcoche de los coches comprados en un concesionario de la misma ciudad que el cliente que lo compra.

select codcoche from ventas natural join concesionario  inner join clientes 
on ventas.dni = clientes.dni
where clientes.ciudad like concesionario.ciudad;

#Obtener las parejas de modelos de coches cuyo nombre es el mismo y cuya marca es de ‘BILBAO’

select nombre from coches where codcoche in (select codcoche from marco where cifm in (select cifm from marcas where ciudad like '%Bilbao%'));
#falta una cosa

#Obtener todos los codcoches de los coches cuyo nombre empiece por ‘C’.

select codcoche from coches where nombre like 'C%';

#Obtener todos los codcoche de los coches cuyo nombre no contiene ninguna ‘A’

select codcoche,nombre from coches where nombre not like '%a%';
#segunda pagina

select cifc from distribucion where cantidad is null;

#Obtener el cifm y el nombre de las marcas de coches cuya segunda letra del nombre de la ciudad de origen sea una ‘I’.

select cifm, nombre from marcas where ciudad like '_i%';

select avg(cantidad) from distribucion;

select dni from clientes where ciudad like 'Madrid' order by dni desc limit 1;

#Obtener el dni de los clientes que han comprado algún coche a un concesionario de `MADRID`.

select dni from ventas where cifc in (select cifc from concesionario where ciudad like '%Madrid%');

#Obtener el color de los coches vendidos por el concesionario ‘ACAR’.

select color from ventas where cifc in (select cifc from concesionario where nombre like '%acar%');

#Obtener el nombre y el modelo de los coches vendidos por algún concesionario de ‘BARCELONA’.

select nombre, modelo from coches where codcoche in (select codcoche from ventas where cifc in (select cifc from concesionario where ciudad like '%Barcelona%') );

#Obtener todos los nombres de los clientes que hayan adquirido algún coche del concesionario ‘DCAR’.

select nombre from clientes where dni in (select dni from ventas where cifc in (select cifc from concesionario where nombre like '%Dcar%'));

#Obtener el nombre y el apellido de los clientes que han adquirido un automóvil a un concesionario de ‘MADRID’ que posea actualmente coches en stock del modelo ‘GTI’.

select nombre,apellido from clientes where dni in (select dni from ventas where cifc in (select cifc from concesionario where ciudad like '%Madrid%')) 
and dni in (select dni from ventas where codcoche 
 in (select codcoche from coches where modelo like '%GTI%' and codcoche
 in (select codcoche from distribucion where cantidad is not null)) );
 
 #ejercicio con inner joins
 
 #Obtener el nombre y el apellido de los clientes cuyo dni es menor que el de los clientes que son de ‘BARCELONA’.
 
 select nombre,apellido from clientes where dni > (select min(dni) from clientes where ciudad like '%Barcelona%');
 
 #Obtener el nombre y el apellido de los clientes cuyo nombre empieza por ‘A’ y cuyo dni es mayor que el de ALGUNO de los clientes que son de ‘MADRID
 
 select nombre,apellido from clientes where apellido like 'A%' and dni > (select min(dni) from clientes where ciudad like '%Madrid%');
 
 #Obtener el nombre y el apellido de los clientes cuyo nombre empieza por ‘A’ y cuyo dni es mayor que el de ALGUNO de los clientes que son de ‘MADRID’ o menor que el de todos los de ‘VALENCIA’.
 
 select nombre,apellido from clientes where nombre like 'A%' and (dni<(select min(dni) from clientes where ciudad like '%Barcelona%') or dni> (select min(dni) from clientes where ciudad like '%Madrid%') );
 
 #Obtener la media de los automóviles que cada concesionario tiene actualmente en stock.

select avg(cantidad) from distribucion where cantidad is not null group by cifc;
select avg(cantidad) from distribucion where cantidad > 0 group by cifc;

#Obtener el cifc del concesionario que no sea de ‘MADRID’ cuya media de vehículos en stock sea la más alta de todas las medias.
#no va
select cifc from distribucion where cifc in (select cifc from concesionario where ciudad like '%Madrid%') and avg(cantidad) order by cantidad desc limit 1;

#Utilizando EXISTS obtener el codcoche de los coches vendidos por algún concesionario de ‘MADRID’.
#no va
select codcoche from distribucion where cifc in (select cifc from concesionario where ciudad like '%Madrid%') and max(cantidad); 

#Utilizando EXISTS obtener el dni de los clientes que hayan adquirido por lo menos alguno de los coches que ha sido vendido por el concesionario cuyo cifc es 0001


#Obtener los nombres de los clientes que no han comprado ningún coche ‘ROJO’ a ningún concesionario de ‘MADRID’.