use coches;
#1 . Obtener el cifc de todos los concesionarios cuya cantidad de coches distribuida
#está comprendida entre 10 y 18 ambos inclusive.
select cifc,sum(cantidad) as cantidadCoches from distribucion 
 group by cifc having sum(cantidad) between 9 and 19;

#Obtener todos los codcoche de los coches cuyo nombre no contiene ninguna ‘A’;
select nombre from coches where nombre not like '%a%';

#Obtener el número total de nombre de marcas de coches que son de MADRID.
select count(nombre) as cantMadrid from marcas where ciudad like '%Madrid%';
select * from marcas where marcas is not null;

# Obtener la media de coches que tienen todos los concesionarios.
select avg(cantidad) from distribucion;

# 
select min(dni) from ventas where color like 'Blanco';

#
select distinct cifc from distribucion where cantidad is not null;

#Obtener el dni de los clientes que han comprado algún coche a un
#concesionario de Madrid.

select dni from ventas where cifc in (select cifc from concesionario where ciudad like '%Madrid%');

#Obtener el color de los coches vendidos por el concesionario ‘ACAR’.

select color from ventas where cifc in (select cifc from concesionario where nombre like '%ACAR%');

# Obtener el codcoche de los coches vendidos por algún concesionario de
#Madrid

SELECT codcoche from ventas where cifc in (select cifc from concesionario where ciudad like '%Madrid%');

#Obtener el nombre y el modelo de los coches vendidos por algún concesionario
#de Barcelona.

select nombre,modelo from coches where codcoche in (select codcoche from ventas where cifc in 
(select cifc from concesionario where ciudad like '%Barcelona%'));

#. Obtener todos los nombres de los clientes que hayan adquirido algún coche del
#concesionario ‘DCAR’;

select nombre from clientes where dni in (select dni from ventas where cifc in 
(select cifc from concesionario where nombre like '%DCAR%'));

#Obtener el nombre y el apellido de los clientes que han adquirido un coche
#modelo ‘GTI’ de color blanco.

select nombre,apellido from clientes where dni in (select dni from ventas where color like '%rojo%' 
and codcoche in (select codcoche from coches where modelo like '%GTI%'));

#14. Obtener el nombre y el apellido de los clientes cuyo dni es menor que el de los
#clientes que son de Barcelona.

select nombre,apellido from clientes where dni in (select min(dni) from clientes where ciudad like '%Barcelona%');

#. Obtener el nombre y el apellido de los clientes cuyo nombre empieza por ‘A’ y
#cuyo dni es mayor que el de ¡ALGUNO! de los clientes que son de Madrid.
 
 select nombre,apellido from clientes where nombre like 'a%' and dni in 
 (select max(dni) from clientes where ciudad like '%Madrid%');
 
 #. Obtener el dni de los clientes cuya ciudad sea la última de la lista alfabética de
#las ciudades donde hay concesionarios.

select dni from clientes where dni in (select dni from ventas where cicf in  
(select cifc from concesionario where ciudad > 'z'));
