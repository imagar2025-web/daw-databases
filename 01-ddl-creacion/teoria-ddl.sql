#COMANDOS DE LA SECCION: 
/*
❑CREATE tipo_objeto* Nombre Definición
❑ DROP tipo_objeto* Nombre
❑ ALTER tipo_objeto* Nombre Modificación
*/

#--------------------------------CREACIÓN DE BASES DE DATOS--------------------------------
#Ejemplo
create database if not exists ejemplo charset utf8mb4 collate utf8mb4_0900_ai_ci;

#--------------------------------CREACIÓN DE TABLAS--------------------------------

/*
CREATE [TEMPORARY] TABLE [IF NOT EXISTS][esquema.]nombre_tabla
	[(definición_create,...)]
	[opciones_tabla]
definición_create:
	definición_columna
	| [CONSTRAINT [símbolo]] PRIMARY KEY (nombre_columna,...)
	| [CONSTRAINT [símbolo]] FOREIGN KEY (nombre_columna,...)
	[definición_referencia]
definición_columna:
	nombre_columna tipo_datos [NOT NULL | NULL] [DEFAULT valor]
	[UNIQUE [KEY] | [PRIMARY] KEY]
	[definición_referencia]
definición_referencia:
	REFERENCES nombre_tabla [(nombre_columna,...)]
	[ON DELETE {CASCADE | SET NULL | NO ACTION} ]
	[ON UPDATE {CASCADE | SET NULL | NO ACTION} ]
*/
create table if not exists  ejemploTablas(
dni tinyint, 
nColegiado integer,
nombre varchar(25),
estado enum ('Aprobado','Suspenso'),
primary key (dni,nColegiado)
)engine=InnoDB;

#RESTRICCIONES A NIVEL DE COLUMNAS: han de ser del mismo tipo ademas del que las dos han de ser claves primarias de sus tablas.

create table if not exists ejemploRestricciones(
colegiado tinyint primary key,
 constraint fk_ee foreign key (colegiado/*,campo2,campo3,...*/) references ejemploTablas(dni)
	on delete cascade on update cascade
)engine=innoDB;

#--------------------------------COMANDO ALTER--------------------------------

/*
ALTER TABLE nombre_tabla
especificación_alter [, especificación_alter] ...
especificación_alter:
	ADD definición_columna [FIRST | AFTER nombre_columna ]
		| ADD (definición_columna,...)
		| ADD [CONSTRAINT [símbolo]]
			PRIMARY KEY (nombre_columna,...)
		| ADD [CONSTRAINT [símbolo]]
			UNIQUE (nombre_columna,...)
		| ADD [CONSTRAINT [símbolo]]
			FOREIGN KEY (nombre_columna,...)
	[definición_referencia]
		| CHANGE [COLUMN] anterior_nombre_columna definición_columna
			[FIRST|AFTER nombre_columna]
		| RENAME COLUMN anterior_nombre_columna TO nuevo_nombre_columna
		| MODIFY definición_columna [FIRST | AFTER nombre_columna]
		| DROP COLUMN nombre_columna
			| DROP PRIMARY KEY
			| DROP FOREIGN KEY fk_símbolo
		| opciones_tabla
*/

#EJEMPLOS

ALTER TABLE Mascotas ADD Especie VARCHAR(10) AFTER Raza;
ALTER TABLE Mascotas AUTO_INCREMENT=100;
ALTER TABLE Mascotas ADD UNIQUE (Raza);
ALTER TABLE Mascotas ADD CONSTRAINT fk_1
FOREIGN KEY (cliente) references clientes(dni) on delete cascade on
update cascade;
ALTER TABLE mascotas CHANGE Especie Especie VARCHAR(50)
BEFORE Raza;
ALTER TABLE Mascotas DROP COLUMN Especie;
ALTER TABLE Mascotas DROP FOREIGN KEY fk_1;
ALTER TABLE Mascotas DROP PRIMARY KEY;


