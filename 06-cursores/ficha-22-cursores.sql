-- Crear la tabla notas
CREATE TABLE notas (
    idAlumno INT PRIMARY KEY,
    curso INT NOT NULL,
    nota1 DECIMAL(5,2) NOT NULL,
    nota2 DECIMAL(5,2) NOT NULL,
    nota3 DECIMAL(5,2) NOT NULL,
    final DECIMAL(5,2) DEFAULT NULL
);
delimiter |
create procedure media(in cur int)
begin
	declare notamedia,n1,n2,n3 decimal(5,2) default 0.0;
    declare terminado boolean default false;
    declare id int;
    
    declare c1 cursor for select idAlumno,nota1,nota2,nota3 from notas where curso =cur;
    declare continue handler for not found set terminado=true;
    
    open c1;
    f1:loop
		fetch c1 into id,n1,n2,n3;
        if terminado =true then leave f1; end if;
        update notas set final= (n1+n2+n3)/3
        where idAlumno = id;
		
	end loop f1;   
end ; |
delimiter ;

call media(2);

create table empleados(
	idEmpleado int primary key auto_increment,
    nombre varchar(50)
)auto_increment=1;

create table registros(
	idRegistro int primary key auto_increment,
    fecha date not null,
    hora time not null,
    idEmpleado int,
    constraint fk_re foreign key (idEmpleado) references empleados(idEmpleado)
);

insert into empleados values (1,'Jorge Pérez García');
insert into empleados values(2,'Roberto Carlos Hernández Alamillo');
insert into empleados values(3,'Francisco Argona Luis');

delimiter |

create procedure registraEntradasSalidas(in idE tinyint, in FechaE date,in horaE time,out TIPOR varchar(10))
begin 
	declare registro int;
    
    select count(*)from empleados where diEmpleado=id into registro;

	insert into registro values(null,FechaE,horaE,idE);
		if (registro%2)=0
			
			
        end if;
end; |