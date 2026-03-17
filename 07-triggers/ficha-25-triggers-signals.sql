
alter table empleados2 add column departamento integer;


delimiter //

create trigger salarioTotalDep
before insert on empleados2
for each row
begin 
	declare totDep integer;
    set totDep=(select sum(salario) from empleados2 where departamento=new.departamento);
	
    if (totDep+new.salario > 10000) then 
			signal sqlstate '15000' set message_text='La suma total del salario de cada departamento no puede superar los 10000';
    end if;
end; //

drop trigger salarioTotalDeptUpdat;//
create trigger salarioTotalDeptUpdat
before update on empleados2
for each row
begin 
	declare totDep integer;
    set totDep=(select sum(salario) from empleados2 where departamento=new.departamento);
    
    if(totDep+(new.salario-old.salario)> 10000) then 
		signal sqlstate '15000' set message_text="No puede realizar una actualizacion del salario del nuevo empleado, debido a que supera el limite del total de su departamento";
    end if;

end; //
delimiter ;
	insert into empleados2 values()

delimiter //

create trigger SalarioTotalDepUpdate
after update on empleados2
for each row
begin 
	declare totalDept integer;
    
    set totalDept=(select sum(salario) from empledos2 where departamento=new.departamento);
	
end;//

delimiter ;

delimiter //
drop trigger jefeInconcruente;//
create trigger jefeInconcruente
before insert on emple
for each row
begin 
	declare deptJefe integer;
    
    set deptJefe=(select dir from emple where EMP_NO = new.DIR);

	if new.DIR is not null then 
		if new.DEPT_NO <> deptJefe then
			signal SQLSTATE '15000' 
			set message_text = 'Estas intentando inserta un empleado en un departamento distinto a su jefe';
		end if;
    end if;
end; //

delimiter ;

insert into emple values(3333,'Delgado','Analista',7369,curdate(),1000,21,30);

delimiter //
drop procedure fechaAlta;//
create procedure fechaAlta()
begin 
	declare apel varchar(10);
    declare alta date;
    declare fin boolean;
    declare miCursor cursor for
		select APELLIDO,FECHA_ALT from emple order by APELLIDO;
    declare continue handler for not found set fin=true;
    
    open miCursor;
    mibucle:loop 
		fetch miCursor into apel,alta;
        if fin=true then leave mibucle; end if;
        select concat(apel,alta);
    end loop mibucle; 
    close miCursor;
end;//

delimiter ;

call fechaAlta();

delimiter //
drop procedure numEmpleDept;//
create procedure numEmpleDept()
begin
	declare cant,terminado integer;
    declare nomDept varchar(14);
   declare miCursor cursor for select d.DNOMBRE,count(*) from emple e inner join depart d
    on d.DEPT_NO = e.DEPT_NO group by d.DNOMBRE;
    declare continue handler for not found set terminado=1;
    
    open miCursor;
    mibucle:loop
		fetch miCursor into nomDept,cant;
        if terminado=1 then leave miBucle; end if;
        select concat('El departamento ',nomDept,' dispone de estos empleados',cant);
    end loop miBucle;
	close miCursor;
end;//
delimiter ;


call numEmpleDept();

delimiter //
drop procedure empleadosDepart;
create procedure empleadosDepart()
begin 
	select concat('El departamento ',d.DNOMBRE,' dispone de estos empleados: ',count(*)) from emple e inner join depart d
    on d.DEPT_NO = e.DEPT_NO group by d.DNOMBRE;

end;//

delimiter ;

call empleadosDepart();
delimiter //

create procedure altaSinCursor()
begin 
	select concat('El empleado ',APELLIDO,' lleva dado de alta desde ',FECHA_ALT) as info from emple order by APELLIDO;
end;//

delimiter ;

delimiter //
call altaSinCursor();

create procedure buscaEmpleados(in apellidoBuscado varchar(10))
begin
	declare ApellidoEncontrado integer;
    select count(*) from emple where APELLIDO like apellidoBuscado into ApellidoEncontrado;
    
    select ApellidoEncontrado;
    
end; //

delimiter ;

call buscaEmpleados('gil');

delimiter //

create procedure empleEspecificos(in departNuevo varchar(14), in localidad varchar(14))
begin 
	declare codDepat,deptcoincidente,terminado integer;
    declare deptActual varchar(14);
    declare miCursor cursor for select DNOMBRE from depart;
    
    declare continue handler for not found set terminado=1;
    
    open miCursor;
    miBucle:loop
		fetch miCursor into deptActual;
        if	(terminado=1) then leave miBucle; end if;
        if (deptActual like departNuevo) then 
			set deptcoincidente=1;
            leave miBucle;
		end if;
    end loop miBucle;
    close miCursor;
    if	deptcoincidente <> 1 then
		select max(DEPT_NO)+12 from depart into codDepat;
        insert into depart values (codDepat,departNuevo,localidad);
    end if;
end;//

delimiter ;

call empleEspecificos('MEDIA set','San Francisco');

delimiter ;

create table ActualizacionLimiteCredito(
	Fecha date,
    CodigoCliente int,
    incremento int
);

delimiter //
drop procedure aunmetLimiteCredito;//
create procedure aunmetLimiteCredito(in porcentaje decimal(4,2))
begin 
	declare codClient,terminado,numSalarioMax int;
    declare limite decimal(15,2);
    declare miCursor cursor for select CodigoCliente,LimiteCredito from clientes;
    declare continue handler for not found set terminado =1;                            
    
    open miCursor;
    miBucle:loop
		fetch miCursor into codClient,limite;
        if	terminado=1 then leave miBucle; end if; 
        select sum(cantidad*PrecioUnidad) into subida from detallepedidos dp inner join pedidos p
        on dp.CodigoPedido = p.CodigoPedido
        where dp.CodigoCliente=codCLient and dp.FechaPedido between year(2008) and year(2010);
        update clientes set LimiteCredito=LimiteCredito*(porcentaje/100)
        where CodigoCliente=codClient;
        insert into ActualizacionLimiteCredito values (curdate,codClient,numSalarioMax);
    end loop miBucle;
    close miCursor;
end;//

delimiter ;
select CodigoCliente,LimiteCredito from clientes 
								where CodigoCliente in (select distinct CodigoCliente from pedidos where FechaPedido between year(2008) and year(2010));

call aunmetLimiteCredito(15);

delimiter //

create trigger controlCambios before update on practicas.emple
for each row
begin 
	declare diasemana integer;
    select dayofweek(current_date()) into diasemana;
    if hour(now()) not between 8 and 18 then
		signal SQLSTATE '45000' set text_message='Fuera de horario';
    elseif diasemana=7 or diaseman=1  then
		signal SQLSTATE '1500' set 
    end if;
end;//

delimiter ;

select hour(now());