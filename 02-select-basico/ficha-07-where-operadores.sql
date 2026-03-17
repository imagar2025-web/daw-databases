use practicas;
select * from libreria where tema like '%Labores';
select apellido from emple where dept_no = 30 or 20;
#Consulta los apellidos de la tabla EMPLE cuyo número de departamento no sea
#ni 10 ni 30.
select apellido from emple where dept_no not in (30,20);
# Consulta los apellidos de la tabla EMPLE cuyo ofcio sea ‘VENDEDOR’,
select apellido from emple where oficio like '%Vendedor' or '%analista' or '%empleado';
#‘ANALISTA’ o ‘EMPLEADO’.
# Consulta los apellidos de la tabla EMPLE cuyo ofcio no sea ni ‘VENDEDOR’ ni
#‘ANALISTA’ ni ‘EMPLEADO’.
select apellido from emple where oficio not like  ('%Vendedor%','%analista%','%empleado%');
# A partr de la tabla EMPLE, obtén el apellido y el salario de los empleados cuyo
#salario esté comprendido entre 1500 y 2000.
select apellido,salario from emple where salario between 1500 and 2000;
# A partr de la tabla EMPLE, obtener el apellido y el salario de los empleados
#cuyo SALARIO no esté comprendido entre 1500 y 2000.
select apellido,salario from emple where salario not between 1500 and 2000;
#A partr de la tabla EMPLE, obtén el APELLIDO, SALARIO y DEPT_NO de los
#empleados cuyo salario sea mayor de 2000 en los departamentos 10 o 20.
select apellido,salario,dept_no from emple where salario > 2000 and dept_no like 10 or 20;
# Consulta el DNI, NOMBRE, APELLIDOS, CURSO, NIVEL y CLASE de todos los
#alumnos ordenado por APELLIDOS y NOMBRE ascendentemente.

# Obtén el salario medio de los empleados del departamento 10 de la tabla
#EMPLE
select avg(salario) as salariomedio from emple where dept_no = 10;
# Obtén el número de flas de la tabla EMPLE.
select count(*) as total_filas from emple;
# Calcula el número de empleados de la tabla EMPLE donde la COMISIÓN no es
#nula.
select count(emp_no) from emple where comision is not null;
# Obtén el máximo salario de la tabla EMPLE.
select max(salario) as Max_salario from emple;
# Obtén el apellido máximo (alfabétcamentee de la tabla EMPLE.
#Obtén el mínimo salario de la tabla EMPLE.
select min(salario) from emple; 
# Obtén la suma de todos los salarios de la tabla EMPLE.
select sum(salario) from emple;
# Obtén la media de todos los salarios de la tabla EMPLE
select avg(salario) from emple;
#Calcula el número de ofcios ue hay en la tabla EMPLE (sin repetcionese.
select count(distinct oficio) as num_oficios from emple;
#Visualizar a partr de la tabla EMPLE el número de empleados ue hay en cada
#departamento.
select count(emp_no) from emple group by dept_no;
# Visualiza el código de departamento de los departamentos con más de 4
#empleados.

# Obtén la suma de salarios, el salario máximo y el salario mínimo por cada
#departamento de la tabla EMPLE.
select sum(salario),max(salario),min(salario) from emple group by dept_no;
# Calcula el número de empleados ue realizan cada OFICIO en cada
#DEPARTAMENTO. Los datos ue se iisualizan son: departamento, ofcio y
#número de empleados.
select count(emp_no),oficio,dept_no,emp_no from emple group by dept_no;
#Busca el número máximo de empleados ue hay en algún departamento
select max(emp_no) from emple group by Dept_no;

