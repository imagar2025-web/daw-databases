insert into cervezas values ('3hf','Barril',100.500,'500');

insert into reparto
select codem,codb,'3hf',date(now()),10
from  reparto inner join bares 
	on reparto.CODB=bares.CODB inner join empleados
    on reparto.CODEM=empleados.CODEM
where localidad like 'Villa Botijo' and empleados.nombre like 'Valentin';

select reparto.CODEM,reparto.CODB,'3hf',date(now()),10
from  reparto inner join bares 
	on reparto.CODB=bares.CODB inner join empleados
    on reparto.CODEM=empleados.CODEM
where localidad like 'Villa Botijo' and empleados.NOMBRE like '%valentín%';

update cervezas set capacidad =70
where capacidad = 60;
drop temporary table if exists reparto1;
create table reparto1 (select * from reparto);
delete from reparto 
where codb not in (select codb from reparto1  where FECHA = (select max(fecha) from reparto1));

select codb from bares 
where codb not in (select codb from reparto where FECHA = (select max(fecha) from reparto));

create table cervezas2 (select * from cervezas);


delete from cervezas
where codc in (select codc from reparto 
				group by codc  );
                
select codc,sum(cantidad) from reparto 
group by codc having sum(CANTIDAD) 
> any (select avg(stock) from cervezas where cervezas.codc=reparto.codc);

update empleados set sueldo=sueldo*1.05
where codem in (select codem from reparto group by CODEM having count(*) = (select count(*) from reparto group by codem order by count(*) desc limit 1 ));

create user 'Usuario2'@'localhost' identified by 'Gustavo'; 

grant select (nif) on almacen.pedidos  to 'Usuario2'@'localhost';