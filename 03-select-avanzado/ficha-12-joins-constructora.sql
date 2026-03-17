use constructora;
#1. ♦Obtener el nombre de los conductores con categoría 15.
select nombre from conductores where categoria =15;

#♦Obtener la descripción de los proyectos en los que se haya realizado trabajos
#durante los días 11 al 15 de septembre de 200002. 
select descrip from proyectos 
where codP in (select codP from trabajos
					where tiempo between '2002-09-11' and '2002-09-15');
# 3. ♦Obtener el nombre de los conductores que hayan trabajado con una
# hormigoneras ordenados descendentemente.

select nombre from conductores 
where codc in (select codc from trabajos 
				where codm in (select codm from maquinas 
									where nombre like '%Hormigoneras%' )) 
									order by nombre desc; 
#♦Obtener el nombre de los conductores que hayan trabajado con una
#Hormigonera en proyectos de Arganda.
select nombre from conductores 
where codc in (select codc from trabajos 
				where  codm in (select codm from maquinas 
									where nombre like '%Hormigoneras%' )
                                    and codp in (select codP from proyectos where localidad like '%Arganda%'));
# 5. Obtener el nombre de los conductores y descripción del proyectos para aquellos
# conductores que hayan trabajado con una Hormigonera en proyectos de Arganda
# durante los días 12 al 17 de Septembre

select conductores.nombre, proyectos.descrip from conductores inner join trabajos
on conductores.codc= trabajos.codc inner join proyectos 
	on trabajos.codp= proyectos.codp 
    where trabajos.codm in (select maquinas.codm from maquinas
							where maquinas.nombre like '%Hormigoneras%') and
                            proyectos.localidad like '%Arganda%' and
                            (trabajos.tiempo between '%09-12%' and '%09-17') ;
 
/*
6. Obtener los conductores que trabajan en los proyectos de José Pérez.
*/ 
select nombre as constructor 
from conductores c inner join trabajos t on c.codc = t.codc 
inner join proyectos p on p.codp = t.codc
where 
p.cliente like '%Jose perez%';

/*
7 ♦Obtener el nombre y localidad de los conductores que NO trabajan en los
proyectos de José Pérez.
*/

select c.nombre,c.localidad
from conductores c inner join trabajos t on c.codc = t.codc 
inner join proyectos p on p.codp = t.codc
where p.cliente not like 'Jose perez';

/*
 ♦Obtener todos los datos de los proyectos realizados en Rivas o que sean de un
cliente llamado José.
*/

select * 
from proyectos 
where localidad like 'Rivas' or cliente like 'Jose';

/*
♦Obtener los conductores que habiendo trabajado en algún proyectos fguren sin
horas trabajadas.
*/

select c.nombre 
from conductores c inner join trabajos t on c.codc = t.codc 
inner join proyectos p on p.codp = t.codc
where p.codp is not null and t.tiempo =0;

/*
100. ♦Obtener los empleados que tengan como apellido Pérez y hayan trabajado en
proyectos de localidades diferentes a las suyas.
*/

select nombre from conductores
where localidad not in (select localidad from proyectos) and nombre like 'Perez';

/*
Obtener el nombre de los conductores y la localidad del proyectos para aquellos
conductores que hayan trabajado con máquinas con precio hora comprendido
entre 100000000 y 15000000 ptas.
*/
select c.nombre,p.localidad
from conductores c inner join trabajos t on c.codc = t.codc
inner join proyectos p on p.codp = t.codp
where t.codm in (select codm from maquinas 
					where precioHora between 100000000 and 150000000);
;
/*
12. Obtener el nombre y localidad de los conductoress y la localidad del proyecto para
aquellos proyectos que sean de Rivas y en los que no se haya utlizado una
máquina de tpo Excavadora o una máquina de tpo Hormigonera.
*/

select c.nombre,c.localidad,p.localidad
from conductores c inner join trabajos t on c.codc = t.codc 
inner join proyectos p on p.codp = t.codc
where p.localidad like '%Rivas%' and t.codm not in (select codm from maquinas
														where nombre like 'Hormigonera');
/*
13. Obtener todos los datos de los proyectoss y para aquellos proyectos realizados el
día 15 de Septembres además incluir el nombre y localidad de los conductores que
hayan trabajado en dicho proyecto
*/
select p.*, c.nombre,c.localidad
from conductores c inner join trabajos t on c.codc = t.codc 
	inner join proyectos p on p.codp = t.codc
where t.fecha like date('%09-15');

/*
14. Obtener el nombre de los conductores y el nombre y localidad de los clientess en
los que se haya utlizado la máquina con precio hora más elevado.
*/

select c.nombre,p.cliente,p.localidad 
from conductores c inner join trabajos t on c.codc = t.codc 
	inner join proyectos p on p.codp = t.codc
where t.codm = (select codm from maquinas as d
					order by precioHora desc limit 1);
                    
/*
♦Obtener todos los datos de los proyectos que siempre han utlizado la máquina
de precio más bajo.
*/

select * from proyectos 
where codp in (select codp from trabajos 
				where codm > (select min(preciohora) from maquinas)); 
                
/*
16. ♦Obtener los proyectos en los que haya trabajado el conductor de categoría más
alta menos dos puntoss con la máquina de precio/hora más bajo
*/                

select * from proyectos 
where codp in (select codp from trabajos inner join conductores c1 on trabajos.codc = c1.codc 
				where c1.codC = ((select max(c2.codc) from conductores c2)-2)) and trabajos.codm in (select codm from maquinas m2 where m2.precioHora = (select min(m1.precioHora) from maquinas m1)) ;

/*
17. ♦Obtener por cada uno de los clientes el tempo total empleado en sus proyectos.
*/
select sum(tiempo) as tiempoInvertido from trabajos group by codc;

/*
18. Obtener por cada uno de los proyectos existentes en la BDs la descripción del
proyectos el cliente y el total a facturar en ptas y en euros. Ordenar el resultado por
uno de los totales y por cliente.
*/
select sum((maquinas.precioHora*trabajos.tiempo)),codc from maquinas inner join trabajos on maquinas.codm = trabajos.codm group by codc;

/*
19. Obtener para el proyecto que más se vaya a facturar la descripción del proyectos el
cliente y el total a facturar en Ptas. y en euros.
*/

/*
200. ♦Obtener los conductores que hayan trabajado en todos los proyectos de la
localidad de Arganda.
*/

/*
24. ♦Subir el precio por hora en un 100% del precio por hora más bajo para todas las
máquinas excepto para aquella que tenga el valor más alto
*/

create table m2 (select * from maquinas);
update maquinas set precioHora=precioHora*2
where precioHora in (select min(m2.precioHora)from  m2);
;

update maquinas set m2.precioHora= m2.precioHora + (select min(preciohora)*0.1 from m2)
where ;
/*
25. ♦Subir la categoría un 15% a los conductores que no hayan trabajado con
Volquete y hayan trabajado en más de un proyecto distnto
*/
create temporary table conductores2 (select * from conductores);
update conductores set categoria=categoria*1.15
where conductores.codc in (select conductores2.codC from conductores2 inner join trabajos on conductores2.codc= trabajos.codc
							where trabajos.codc in (select proyectos.codp from proyectos where codm not in(select codm from maquinas where nombre like '%Volquete%')) 
																						and conductores2.codc in (select codc from trabajos natural join proyectos 
																														group by codC having count(codc)>2)); 
							
/*
26. ♦Eliminar el proyecto Solado de José Pérez.
*/
create temporary table proyectos2 (select * from proyectos);
delete from trabajos 
where codp='P02';

select codp from trabajos where codp='P02';
delete from proyectos 
where proyectos.codp in (select proyectos2.codp from proyectos2 where proyectos2.cliente like '%José Pérez%' and proyectos2.descrip like '%Solado%');

/*
27 ♦Modifcar la estructura de la base de datoss añadiendo las claves foráneass sin
ninguna opción de integridad referencia
*/

/*
28. ♦Insertar en la tabla trabajos la fla ‘C001’s ‘M004’s’P007’s’19/009/002’s10000.
*/

insert into trabajos values ('C001','M004','P007','2002-09-02',10000);

/*
29. ♦Eliminar el conductor ‘C001’ de la tabla conductores.
*/
create temporary table conductores2 (select * from conductores);
delete from conductores
where codc = 'C001' ;

/*
300. ♦Modifcar el código del conductor ‘C001’ de la tabla conductoress por el código
‘C005’.
*/
update conductores set codc = 'C005'
where codc='C001';

/*
31. ♦Modifcar el código del conductor ‘C001’ de la tabla conductoress por el código
‘C007’
*/
update conductores set codc = 'C007'
where codc='C001';

/*
32. ♦Modifcar la estructura de la base de datoss para que las claves foráneas tengan
condiciones de integridad referencial en borrado y modifcación. Especifcar todas
las opciones de integridad referencials y ejecutar sentencias de actualización para
comprobar su funcionamiento.
*/

/*
33. Crear una vista que contenga el nombre del conductors la descripción del proyecto
y la media aritmétca del tempo trabajado
*/
create view trabajoConductores (nombre,descripcion,media)
as select conductores.nombre,proyectos.descrip,avg(tiempo)
	from trabajos inner join conductores on conductores.codc=trabajos.codc
	inner join proyectos on trabajos.codP=proyectos.codP
group by conductores.codC,proyectos.codP;

select conductores.nombre,proyectos.descrip,avg(tiempo)
	from trabajos inner join conductores on conductores.codc=trabajos.codc
	inner join proyectos on trabajos.codP=proyectos.codP
group by conductores.codC,proyectos.codP;
/*
34. Crear una vista sobre la tabla trabajoss para los trabajos realizados después del 15
de septembre de 200002. Crearla sin la cláusula “With Check Optonn y sin ellas
comprobando su funcionamiento.
*/

drop view if exists trabajosRealizados;
create view trabajosRealizados (codificacionDelConductor,codificacionDeLaMaquina,CodificacionDelProyecto,PeriodoDeEjecucion,timepoDeRealizacion)
as select * from trabajos 
where fecha > '2002-09-15';

 select * from trabajos 
where fecha > '2002-09-15';
