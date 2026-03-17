use practicas;
#1  Visualizar los departamentos en los que el salario medio es mayor o igual que la
#media de todos los salarios.
 SELECT DEPT_NO, AVG(SALARIO) AS SALARIO_MEDIO FROM EMPLE GROUP BY DEPT_NO
HAVING AVG(SALARIO) >= (SELECT AVG(SALARIO) FROM emple WHERE SALARIO IS NOT NULL);

#2 A partir de la tabla EMPLE, visualizar el número de vendedores del departamento ‘VENTAS’. 
select count(oficio) as NVendedores from emple where oficio like '%Vendedor%' group by dept_no in 
(Select dept_no from depart where DNOMBRE like '%Ventas%');
 
#3 Partiendo de la tabla EMPLE, visualizar por cada oficio de los empleados del departamento ‘VENTAS’ la suma de salarios.
select sum(salario) from emple group by oficio having (select DEPT_NO from depart where DNOmbre like '%Ventas%');

#4 Seleccionar aquellos apellidos de la tabla EMPLE cuyo salario sea igual a la  media del salario en su departamento.
select apellido from emple e1 where salario = (select avg(salario) from emple e2 where  e1.dept_no=e2.dept_no );

#5 A partir de la tabla EMPLE, visualizar el número de empleados de cada departamento cuyo oficio sea ‘EMPLEADO’.
select count(EMP_NO),dept_no from emple where OFICIO like '%Empleado%' group by DEPT_NO;

#6 Desde la tabla EMPLE, visualizar el departamento que tenga más empleados cuyo oficio sea ‘EMPLEADO’.
select count(oficio) from emple group by DEPT_NO having max(oficio like '%Empleado%');

#7 Dada la tabla LIBRERÍA, visualizar por cada estante la suma de los ejemplares.
select sum(ejemplares),estante from libreria group by estante;

#8
select estante from libreria where ejemplares =
 (select max(ejemplares) from libreria group by  estante order by estante asc limit 1);
#9
select nombre from nuevos where nombre in (select nombre from antiguos);
#10
select oficio,count(emp_no) from emple group by oficio having min(emp_no) order by count(emp_no) asc limit 1;
#11
select estante from libreria where ejemplares =
 (select max(ejemplares) from libreria group by  estante order by estante desc limit 1);
#12
select distinct count(tema) as temas,estante from libreria group by estante; 
#13
select distinct count(tema) as temas,estante from libreria group by estante having count(tema)  ;
#14

#15
select Dnombre from depart group by DNombre having (select count(emp_no) from emple where oficio);
#16 Obtener el número de departamento, el nombre de departamento [y el número de empleados] del departamento con más empleados. (Dificultad Alta)

select count(emp_no),dept_no,(select Dnombre from depart d where e.dept_no = d.dept_no  ) as noFunciona
from emple e group by dept_no order by count(emp_no) desc limit 1;

select dept_no,count(*) from emple group by dept_no 
having count(*) = (Select count(*) from emple group by dept_no order by count(*) desc limit 1);
#7
select max(dept_no),Dnombre from depart where Dept_no in 
(select dept_no from emple where oficio like '%Empleado%') 
group by Dnombre order by max(dept_no) asc limit 1;

#correcion de carmen 
select dept_no,Dnombre from depart 
where dept_no in (select dept_no from emple 
	where oficio like '%Empleado%' group by dept_no 
		having count(*) = (select count(*) from emple where oficio like '%Empleado%' group by dept_no order by count(*) desc limit 1));
#18
select dept_no,oficio ,count(*) from emple group by dept_no,oficio having count(*) > 2;
#19
select Dnombre from depart where dept_no in (select dept_no from emple group by dept_no having count(*)>4);

#20
