drop database Practicas;
create database if not exists Practicas;
create table practicas.ejemplo(
nif varchar(9) not null,
nombre varchar(50) not null 
); 
create table Practicas.ejemplo1(
dni varchar (9),
nombre varchar(50),
fecha date default '2024-10-04'
);
create table practicas.ejemplo2(
dni varchar (9),
nombre varchar (50) default 'No definido',
usuario varchar (50)
);
create table practicas.ejemplo3(
dni varchar(9) not null primary key,
nombre varchar(30) not null,
#el rago hay que dividir las condiciones para que sea capac de coger la edad 
edad tinyint(2) check(edad>5 and edad<20),
curso enum('1','2','3')
);
create table practicas.fabricantes(
cod_fabri tinyint(2) not null primary key,
nombre varchar(15) unique,
pais varchar(15)
);
create table practicas.articulos(
articulo varchar (20),
cod_fabri tinyint (3),
peso decimal (3,2),
categoria enum ('primera','segunda','tercera'),
precio_venta decimal (6,2) default('100'),
precio_costo decimal (6,2) default('100'),
existencias int(5),
primary key (articulo,cod_fabri,peso,categoria),
constraint fk_p_t foreign key (nif) references tiendas(nif) on delete cascade on update cascade
);
drop table practicas.tiendas;
create table practicas.tiendas(
nif varchar(10),
nombre varchar(20),
direccion varchar(20),
poblacion varchar (20),
provincia varchar (20),
codpostal varchar(5)
);
create table practicas.pedidos(
nif int(10),
articulo varchar(20),
cod_fabri tinyint(3),
peso decimal (3,2),
categoria varchar(10),
fecha_pedido date,
unidades_pedidas int(4)
);
create table practicas.ventas(
nif int(10),
articulo varchar(20),
cod_fabri tinyint(3),
peso decimal (3,2),
categoria varchar(10),
fecha_pedido date,
unidades_vendidas int(4),
primary key (nif, articulo, cod_fabri, peso, categoria, fecha_pedido),
constraint fk_p_t foreign key (nif) references tiendas(nif) on delete cascade on update cascade,
constraint fk_pa foreign key (articulo, cod_fabri,peso,categoria) references articulos(articulos,cod_fabri,peso,categoria)
on delete cascade on update cascade,
constraint fk_pf foreign key (cod_fabri) references fabricantes(cod_fabri)
);
