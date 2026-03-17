#Creacion de usuarios y permisos

/*
Creacion:
create user nombreUsuario identified by 'Contraseña';
Privilegios;
grant (permisos) on BD || BD.tabla  to nombreUsuario;
*/

create user ivan identified by 'Ivan23Domenico220717?';

grant select,insert,delete,update on * to ivan;

