delimiter //

create function Depositos(nmeroCuenta tinyint)
returns decimal(10,2)
deterministic 
begin 
	declare exit handler for not found insert into errorLogs values('peneeeeeee');
    signal SqlState '15000' set message_text='España peto';
	return 10.2;
end; //

create trigger españa after delete on empleados
for each row
begin
	signal SQLSTATE '15000' set message_text='Esapaña';
end; //