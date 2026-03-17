use practicas;
#1
select count(emp_no) as ApeA from emple where apellido like 'A%';
#2 
select 
avg(salario) as valorMedio,
count(comision) As Comisiones,
max(salario) as VMAX,
min(salario) as VMIN
from emple where dept_no like '30';
#3
select count(Emp_no) as NEmple,DEPT_NO from emple where oficio like '%Empleado%' group by Dept_no;
#4
select count(dept_no),oficio,dept_no from emple group by dept_no, oficio
having count(*) > 2;
#5
select distinct count(dept_no) as NºDept from emple;
#6
select  count(dept_no) as NºDept from depart where emp_no is not null;
#7
select count(oficio)from emple where dept_no = 10 and oficio like '%Analista%';
#8
select max(salario), min(salario),oficio from emple where oficio not like '%Analista%' group by oficio ;
#9
select cod,count(Dni) as CantAlumn from notas group by cod having count(Dni) > 2;
#10
select dni, nota from notas where nota > 5;
#11
select count(dni) as Aprobados,cod from notas where nota > 5 group by cod;
#12
select dni,nota from notas where nota between 5 and 7;
#13
select avg(nota) as NotaMedia,cod from notas group by cod;
#14
select cod,count(dni) as CantidadAlum from notas group by cod having count(dni) = 1;

