create database Programacion character set utf8mb4 collate utf8mb4_0900_as_ci;
drop database programacion;

drop table Empleados2;

create table Empleados2(
nif varchar(4),
nomEmple varchar(20),
codJefe varchar(4),
primary key(nif),
constraint fk_ee foreign key (codJefe) references Empleados2(nif) on update cascade
on delete cascade 
 );
INSERT INTO Empleados2 (nif, nomEmple, codJefe) VALUES
('0001', 'Juan Pérez', NULL), -- Primer jefe, sin jefe
('0002', 'Ana López', '0001'), -- Subordinado de Juan Pérez
('0003', 'Luis García', '0001'), -- Subordinado de Juan Pérez
('0004', 'Carlos Sánchez', '0001'), -- Subordinado de Juan Pérez
('0005', 'Marta Fernández', NULL), -- Segundo jefe, sin jefe
('0006', 'David Martínez', '0005'), -- Subordinado de Marta Fernández
('0007', 'Laura Gómez', '0005'), -- Subordinado de Marta Fernández
('0008', 'Javier Romero', NULL), -- Tercer jefe, sin jefe
('0009', 'Sofía Ruiz', '0008'), -- Subordinado de Javier Romero
('0010', 'Pedro Díaz', '0008'), -- Subordinado de Javier Romero
('0011', 'Elena Álvarez', NULL), -- Cuarto jefe, sin jefe
('0012', 'Mario Torres', '0011'), -- Subordinado de Elena Álvarez
('0013', 'Rosa Pérez', '0011'), -- Subordinado de Elena Álvarez
('0014', 'Fernando Martín', '0011'), -- Subordinado de Elena Álvarez
('0015', 'Isabel Rodríguez', '0001'), -- Subordinado de Juan Pérez
('0016', 'José García', '0005'), -- Subordinado de Marta Fernández
('0017', 'Carmen Hernández', '0005'), -- Subordinado de Marta Fernández
('0018', 'Ricardo Jiménez', '0008'), -- Subordinado de Javier Romero
('0019', 'Patricia Martínez', '0011'); -- Subordinado de Elena Álvarez


 delimiter // 
 create trigger tr_jefesInsercion
 before insert on Empleados2
 for each row 
 begin
	declare nsuborn int;
    set nsuborn = (select count(*) from Empleados2 where codJefe=new.codJefe);
    if nsuborn > 4 then 
		signal sqlstate '45000' 
        Set message_text='El empleado no puede tener mas de cinco empleados';
    end if;
    
 end; //
 delimiter ;
 
 delimiter // 
 create trigger tr_jefesInsercion2_0
 after insert on Empleados2
 for each row 
 begin
	declare nsuborn int;
    set nsuborn = (select count(*) from Empleados2 where codJefe=new.codJefe);
    if nsuborn > 5 then 
		signal sqlstate '45000' 
        Set message_text='El empleado no puede tener mas de cinco empleados';
    end if;
    
 end; //
 delimiter ;
 
 delimiter // 
 
 create trigger tr_JefesInsercionUpdates
 before update on Empleados2
 for each row
 begin 
 
	declare recuento int;
    
    set recuneto=(select count(*) from Empleados2 where codJefe=new.codJefe);
    
    if new.codJefe is not null then
		if	recuento > 4 then 
			signal sqlstate '45000'
			set message_text='El jefe x no puede recibir mas empleados';
		end if;
    end if;
    
 end;
 delimiter ;
 
 alter table Empleados2 add column salario integer default 1000;
 
 delimiter //
 
 create trigger tr_salario
 before update on Empleados2
 for each row
 begin 
	
    if (old.salario*1.2) < new.salario then
		signal sqlstate '45000' 
        set message_text='No se le puede subir el salario a un empleado mas del 20% del salario';
    end if;
 
 end; //
 
 delimiter ; 
 
 update Empleados2 set salario=salario*1.20
 where nif like '0015';
 
 drop table empleados2_baja;
 create table empleados2_baja(
	nif varchar(4),
	nomEmple varchar(20),
	codJefe varchar(4),
	usuario varchar(20),
    salario integer,
	fecha date,
	primary key(nif),
	constraint fk_ee2 foreign key (codJefe) references Empleados2(nif) on update cascade
	on delete cascade 
 );
 delimiter ;
 
 
 drop trigger tr_controlBajas;
 
 delimiter //
 create trigger tr_controlBajas
 before delete on empleados2 
 for each row
 begin 
	insert into empleados2 values (old.nif,old.nomEmple,old.codJefe,'User',old.salario,date(now()));
 end; //
 delimiter ;
 
 
 delete from programacion.empleados2 
 where nif like '0019';
 
 show tables;