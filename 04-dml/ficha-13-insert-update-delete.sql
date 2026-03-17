# 1 Dadas las tablas ALUM y NUEVOS, insertar en la tabla ALUM los nueios alumnos.
insert into alum (nombre,edad,LOCALIDAD) select nombre,edad,localidad from nuevos;

# 2 Borrar de la tabla ALUM los ANTIGUOS alumnos.
delete alum 
where dni in ()
# 3 Insertar un empleado de apellido ‘SAAVEDRA’ con número 2000. La fecha de alta
# será la actual, el SALARIO será el mismo salario del empleado ’SALA’ más el 20 por
# ciento y el resto de datos serán los mismos que los datos de ‘SALA
insert into emple
select 2000,'Saavedra','Empleado',dir,date(now()),salario*1.2,comision,dept_no 
from emple 
where apellido  like 'Sala';

/* 4 Modificar el número de departamento de ‘SAAVEDRA’. El nueio departamento
será el departamento donde hay más empleados cuyo oficio sea ‘EMPLEADO’. */
create temporary table emple2 select * from emple;
update emple set dept_no = (select dept_no from emple2 
								where oficio like 'Empleado' 
								group by dept_no 
								order by count(*) desc 
                                limit 1)
where apellido like 'Saavedra';

/* 5 Borrar todos los departamentos de la tabla DEPART para los cuales no existan
empleados en EMPLE.*/

delete from depart 
where DEPT_NO not in (select dept_no from emple);

#Comprobar lo que va a eliminar el delete 
select dept_no from depart 
where dept_no not in (select dept_no from emple);
#Comprobacion de que lo ha borrado 
select dept_no from depart;

/* 6 Modificar el número de plazas con un ialor igual a la mitad en aquellos centros con
menos de dos profesores.
*/
update centros 
set num_plazas=num_plazas/2
where cod_centro in (select cod_centro from profesores 
						group by cod_centro 
							having count(*)<2);

/*Eliminar los centros que no tengan personal.*/
delete from centros 
where cod_centro not in (select distinct cod_centro from profesores );

/*
Añadir un nueio profesor con DNI 8790055 y de nombre ‘Clara Salas’ en el centro
o en los centros cuyo número de administratios sea 1 en la especialidad de
‘IDIOMA’
*/
insert into profesores select cod_centro,'8790055','Clara Salas','IDIOMA' from personal 
where funcion like 'Administrativo'
	group by cod_centro
		having count(*)=1;

/*Borrar al personal que esté en centros de menos de 300 plazas y con menos de dos
profesores*/
create table personal2 select * from personal;
delete from personal 
where COD_CENTRO in (select cod_centro from  centros 
						where funcion like 'Profesor'
							group by COD_CENTRO having count(*)<2)
       and cod_centro in (select cod_centro from centros 
							where NUM_PLAZAS < 300);

/*

*/

delete from profesores where dni not in(select dni from personal);                             
                            
