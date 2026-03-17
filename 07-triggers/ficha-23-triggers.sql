/*TRIGGERS y SIGNALS*/

/*- Stored Procedure [Create procedure nombre(parámetros IN/OUT)]
  - Functions [Create function nombreFuncion (parámetro IN) returns valor 
				deterministic]
  - TRIGGERS -> Están asociados a instrucciones de INSERT, UPDATE y DELETE. Se ejecutará si se realiza x insert, update o delete. Regla de integridad
		Se puede añadir el nombre del usuario opcionalmente
        
        CREATE TRIGGER nombre tiempo_trigger(momento en el que se produce el trigger after/before) evento_Controlado_Trigger(Insert/Delete/Update)
        ON nombre_tabla FOR EACH ROW sentencia_trigger
			BEGIN 
				(señales, tareas que quiero que se produzcan cada vez)
                [SOLO USAR EN TRIGGERS!]
                señales:
                OLD.columna
                NEW.columna
            END; 
           
           Ejemplos:
           
            insert into empleados(idE, nombre, salario) 
            values (4, 'Maria', 1200); 
            *Para que hagamos un trigger con actualizacion tiene que haber habido una actualizacion anterior 
            
            new.idE = 4 -> mysql iniacializa en la memoria automaticamente:
            new.nombre ='Maria' 
            new.salario = 1200
            
            UPDATE empleados... -> OLD / NEW
            update empleados 				->		     	new.salario = 1500
            set salario = 1500							    new.nombre = 'Maria'
            where nombre like 'Maria';					    new.idE = 4
														    old.salario = 1200
            
            DELETE empleados... -> solo usar OLD
            SOLO los valores old. porque no hay nuevos datos con un delete
            
            
            insert into empleados -> Ejecución Trigger sobre empledos
            update empleados -> trigger sobre empleados
*/


/*					SIGNALS(throw de java) <-> TRIGGERS

	- Se establecen una serie de condiciones para que se lance la excepción.
	Sintaxis: 
		SIGNAL condicion (nombre, codigo de error)
		SET item (message_text (más usado) / TABLE_NAME / COLUMN_NAME) = 'Mensaje';
		
*/

create table PROFESORES2(
	idProfesor varchar(3) primary key,
    nombre varchar(50),
    mail varchar(100)
)engine=innodb;

insert into profesores2 values ('1', 'Goyo', 'goyo@domenico.es');
insert into profesores2 values ('2', 'Alejandro', 'alejandro@domenico.es');
insert into profesores2 values ('3', 'Sergio', 'sergio@domenico.es');


create table FaltasProfesores(
	idProfesor varchar(3),
    fecha date,
    hora time,
	primary key (idProfesor, fecha, hora),
    constraint fk_fpp foreign key(idProfesor) references Profesores2 (idProfesor) on delete cascade on update cascade
    )engine=innodb;
    
create table Mensajes(
idMensaje int auto_increment primary key,
nombre varchar(50),
mailDestino varchar(100),
texto varchar(50),
enviado boolean
)engine=inndob;

drop trigger monitorizaFaltas;

delimiter |
create trigger monitorizaFaltas after insert on practicas.faltasProfesores
for each row
begin
	declare nombreP varchar(50);
    select nombre, mail from profesores2 where idProfesor like new.idProfesor into nombreP, mailP;
	insert into mensajes values (null, nombreP, mailP, 'Falta justificada', false);
end; | 
delimiter ;

insert into faltasProfesores values ('2','2025-02-26','10:00');
/*new.idProfesor = 2
new.fecha = 2025-02-26
new.hora = 10:00*/

CREATE TABLE auditaremple (
    auditlog VARCHAR(200)
);

DELIMITER //
CREATE TRIGGER tr_AuditEmple_Insert
AFTER INSERT ON emple
FOR EACH ROW
BEGIN
    DECLARE audit VARCHAR(200);
    SET audit = CONCAT(
        NOW(), ' - INSERCIÓN: numemp=', NEW.EMP_NO,
        ', apellido=', NEW.apellido
    );
    INSERT INTO auditaremple (auditlog) VALUES (audit);
END;
//
DELIMITER ;

DELIMITER //
CREATE TRIGGER tr_AuditEmple_Delete
AFTER DELETE ON emple
FOR EACH ROW
BEGIN
    DECLARE audit VARCHAR(200);
    SET audit = CONCAT(
        NOW(), ' - BORRADO: numemp=', OLD.EMP_NO,
        ', apellido=', OLD.apellido
    );
    INSERT INTO auditaremple (auditlog) VALUES (audit);
END;
//
DELIMITER ;

DELIMITER //
CREATE TRIGGER tr_AuditEmple_Update
AFTER UPDATE ON emple
FOR EACH ROW
BEGIN
    DECLARE audit VARCHAR(200);
    SET audit = CONCAT(
        NOW(), ' - MODIFICACIÓN: numemp=', NEW.EMP_NO,
        ', apellido anterior=', OLD.apellido,
        ', apellido nuevo=', NEW.apellido
    );
    INSERT INTO auditaremple (auditlog) VALUES (audit);
END;
//
DELIMITER ;




/*Terminar hoja -> Martes*/