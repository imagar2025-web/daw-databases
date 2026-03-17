-- -------------------------LOS PROCEDIMIENTOS ALMACENADOS-------------------------
-- conjunto de comandos SQL que sin usarse a la vez sería imposible realizar algunos procesos.
-- el resultado de una tarea/ consulta se necesita para la siguiente ejecución.
# puede ser procedimientos o funciones 
-- son procedimientos que no tienen ningun return 
-- SINTAXIS:

CREATE PROCEDURE nombre([parámetro[....]]) || [IN|OUT|INOUT] nombre tipo
[opciones]
bloque de ejecuciones

CREATE PROCEDURE biblioteca.obtener_titulo(IN id INT)
BEGIN 
	SELECT titulo,subtitulo,nombreEdit
    FROM titulos,editoriales
    WHERE 	titulos.tituloID=id
    AND titulos.editD=editoriales.editID
	
END ;
-- -------------------------FUNCIONES-------------------------
#si que tienen return.
-- Las funciones solo reciben parametros de tipos in por que ya tienen el reutrn para devulver información
-- SINTAXIS:

CREATE FUNCTION nombreDeLaFuncion([parametros]) nombre_parámetro
returns tipo_de_dato //es lo que da la función
[opciones de MySQL]
bloques de ejecuciones.
al final hay un RETURN sin s 

-- EJEMPLO:
delimiter pedroSanchez
CREATE FUNCTION asteriscos(n int) RETURNS TEXT
BEGIN 
	DECLARE i INT DEFAULT 0;
    DECLARE S TEXT DEFAULT'';
    bucle1:REPEAT 
		SET i=i+1;
        SET s=CONCAT(s,'o');
	UNTIL i>=n END REPEAT; 
    RETURN s;
END;pedroSanchez
-- A la hora de invocar una funcion al devolver un tipo de dato estas solo se pueden emplear en expresiones deberemos guardarla en variables para usarlas y devolverlas 
-- luego ese dato se emplea como un metodo con un return en una funcion 

select asteriscos(4);
-- -------------------------TRIGGERS-------------------------
-- los triggers son reglas de integridad sobre los datos de la base de datos como las primary key y las foreign key.

-- tablas de la  de los procedimientos almacenados
-- los procedimientos se guardan en las propias tablas accediendo así a una tabla concreta.
-- monitorización de los cambios sobre una tabla 
-- La finalidad de los triggers es controlar las reglas de integridad, teniendo un solo camino de ejecucion los condicionales solo para cuando incumplen estas reglas de integridad
-- En una misma tabla no se puede controlar mas de un evento de la misma categoria, es decir si se quieren comprobar dos eventos de una misma tabla se ha de implementar en el mismo trigger
-- 	EJEMPLOS:

DELIMITER // 
CREATE TRIGGER tr_AuditEmple_Delete
AFTER DELETE ON emple
FOR EACH ROW
BEGIN
    DECLARE audit VARCHAR(200);
    SET audit = CONCAT(
        NOW(), ' - BORRADO: numemp=', OLD.EMP_NO,
        ', apellido=', /*La clausula old nos permite observar el valor antiguo que se encontraba antes de realizar la actualizacion*/OLD.apellido
        -- La clausula new. observara el ultimo cambio, es decir el actual por el que se saltado el evento especificado en el trigger
        -- signal -> son las excepciones de java es decir el throw, para lanzarlo lo haremos de la siguiente manera:
        if condicion then 
			signal tipoDeExcepcion -> la operacion a realizar
            signal SQLEXCEPTION select 'Error insesperado';
        end if;
        -- Forma de conseguir de que si no se cumplen las condiciones asignadas esto hace que se revertan los cambios efectuados
    );
    INSERT INTO auditaremple (auditlog) VALUES (audit);
END;
//
DELIMITER ;

-- Para programar el trigger RECOMENDABLE poner un ejemplo del comando que va controlar el trigger
-- -------------------------ESTRUCTURAS DE CONTROL-------------------------
IF-THEN-ELSE | CASE 

IF condicion THEN
	instruciones;
[ELSE IF condicion THEN 
	instrucciones;]
[ELSE condicion THEN 
	instrucciones;]
end if;
    
CASE exprexion
	WHEN valor1 THEN 
		instrucciones;
    [WHEN valor2 THEN 
		instrucciones;]
    [ELSE 
		instrucciones];
END CASE;
-- BUCLES:

-- en MySQL no hay bloques for como en java.

[nombre_bucle] REPEAT 
	instrucciones;
UNTIL condicion1
END REPEAT[nombre_bucle];

-- Bucle WHILE DO
[nombre_bcucle] WHILE condición DO
	instrucciones 
END WHILE [nombre_bucle];

-- LOOP : se sale con un leave como el uso del break de java 
	nombre_bucle: LOOP
		instrucciones;
	END LOOP nombre_bucle;
    
-- LEAVE e ITERATE
-- van acompañados con el nombre de donde se quiera salir con leave
-- iterate para dar x vueltas más 

-- Gestión de Errores (handlers)
	DECLARE tipo HANDLER FOR condi1,condi2.... instrucciones;

-- -------------------------HANDLERS-------------------------
-- =============================================================
-- HANDLERS en MySQL: Explicación y Casos Prácticos
-- =============================================================

-- Un HANDLER en MySQL se usa dentro de un procedimiento almacenado para manejar errores o condiciones específicas.
-- Se puede usar en dos modos principales:
-- 1️⃣ CONTINUE HANDLER: Continúa la ejecución del procedimiento después de manejar el error.
-- 2️⃣ EXIT HANDLER: Termina la ejecución del procedimiento cuando ocurre un error.

-- =============================================================
-- 1️⃣ CREAR UNA TABLA DE LOGS PARA REGISTRAR ERRORES
-- =============================================================
CREATE TABLE IF NOT EXISTS logs_errores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    mensaje VARCHAR(255),
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =============================================================
-- 2️⃣ EJEMPLO BÁSICO: CAPTURAR UN ERROR GENERAL CON SQLEXCEPTION
-- =============================================================
DELIMITER $$

CREATE PROCEDURE ManejoErrorBasico()
BEGIN
    -- Declarar un HANDLER para manejar cualquier error
    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION 
    INSERT INTO logs_errores (mensaje) VALUES ('Se produjo un error general');
    
    -- Intentar eliminar una tabla que no existe
    DROP TABLE tabla_inexistente;
    
    -- Si no hay error, se ejecuta este mensaje
    SELECT 'Operación completada' AS Resultado;
END$$

DELIMITER ;

-- =============================================================
-- 3️⃣ EJEMPLO CON SQLSTATE: CAPTURAR UN ERROR ESPECÍFICO
-- =============================================================
DELIMITER $$

CREATE PROCEDURE InsertarCliente(IN nombre_cliente VARCHAR(100))
BEGIN
    -- Capturar error de clave duplicada (SQLSTATE '23000')
    DECLARE CONTINUE HANDLER FOR sqlstate '23000'
    INSERT INTO logs_errores (mensaje) VALUES (CONCAT('Error: Cliente "', nombre_cliente, '" ya existe'));
    
    -- Intentar insertar el cliente
    INSERT INTO clientes (nombre) VALUES (nombre_cliente);
END$$

DELIMITER ;

-- =============================================================
-- 4️⃣ EJEMPLO CON CURSOR Y HANDLER PARA FINAL DE DATOS (NOT FOUND)
-- =============================================================
DELIMITER $$

CREATE PROCEDURE ListarClientes()
BEGIN
    DECLARE fin INT DEFAULT 0;
    DECLARE nombre_cliente VARCHAR(100);
    
    -- Definir un HANDLER para cuando no haya más registros en el cursor
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET fin = 1;
    
    -- Declarar cursor para recorrer clientes
    DECLARE cursor_clientes CURSOR FOR SELECT nombre FROM clientes;
    
    -- Abrir cursor
    OPEN cursor_clientes;
    
    bucle: LOOP
        FETCH cursor_clientes INTO nombre_cliente;
        
        -- Si no hay más registros, salir del bucle
        IF fin = 1 THEN 
            LEAVE bucle;
        END IF;
        
        -- Mostrar el nombre del cliente
        SELECT nombre_cliente;
    END LOOP;
    
    -- Cerrar cursor
    CLOSE cursor_clientes;
END$$

DELIMITER ;

-- =============================================================
-- 5️⃣ EJEMPLO CON EXIT HANDLER: DETENER EJECUCIÓN AL ERROR
-- =============================================================
DELIMITER $$

CREATE PROCEDURE EliminarCliente(IN cliente_id INT)
BEGIN
    -- Si hay un error, se detiene la ejecución del procedimiento
    DECLARE EXIT HANDLER FOR SQLEXCEPTION 
    BEGIN
        INSERT INTO logs_errores (mensaje) VALUES ('Error al eliminar cliente');
        SELECT 'Operación fallida' AS Resultado;
    END;
    
    -- Intentar eliminar el cliente
    DELETE FROM clientes WHERE id = cliente_id;
    
    -- Si no hubo error, mensaje de éxito
    SELECT 'Cliente eliminado correctamente' AS Resultado;
END$$

DELIMITER ;

-- =============================================================
-- 🔹 USO DE LOS PROCEDIMIENTOS PARA PRUEBA
-- =============================================================
CALL ManejoErrorBasico();
CALL InsertarCliente('Juan');
CALL InsertarCliente('Juan'); -- Intento de clave duplicada
CALL ListarClientes();
CALL EliminarCliente(999); -- Intento de eliminar un cliente inexistente

-- -------------------------CURSORES-------------------------
-- Elementos que sirven para acceder a todos los datos de una fila
-- Leen fila a fila el resultado de una consulta para poder procesar esos datos
-- El cursor se representa como una variable que al declararse el bloque de ejecuciones dentro de este ira recorriendo las filas de la consulta
-- SINTAXIS: 
DECLARE nombre_cursor CURSOR FOR select...; /*Esta es la consulta en la que se ejecutara el cursor*/
-- Luego las usamos con:

OPEN nombre_cursor;
-- Con lo siguiente recorremos cada fila, esto va a ir sobre escribiendo los datos en cada una de las filas de la consulta a la que mira el cursor declarado anteriormente
-- Se tiene que tener tantas variables como campos que hay en el select del cursor
FETCH nombre_cursor into var1,var2
-- Cuando esten todos los datos leidos el close lo que indica es que libere el espacio de la ram que ocupa la lecturas del cursor
CLOSE nombre_cursor;
-- EJEMPLO
delimiter |
CREATE PROCEDURE biblioteca.testCursor(out longitud_media DOUBLE)
BEGIN 
	DECLARE t,sub VARCHAR(100);
    DECLARE terminado INT DEFAULT 0;
    DECLARE miCursor CURSOR FOR 
		SELECT titulo,subtitulo FROM titulos;
	DECLARE CONTINUE HANDLER FOR NOT FOUND SET terminado=1;
    SELECT COUNT(*) FROM titulos INTO cnt;
    OPEN miCursor;
    miBucle:LOOP
		FETCH miCrusor INTO t,sub;
        IF terminado=1 THEN LEAVE miBucle; END IF;
        SET n=n+ char_length(sub);
        IF NOT ISNULL(sub) THEN 
			SET n=n+char_length(sub);
        END IF;
	END LOOP miBucle;
	SET longitud_media=n/cnt;
END;|
delimiter ;
-- -------------------------DATOS EXTRAS-------------------------

-- FUNCION FUNDAMENTAL:
-- antes de realizar un codigo hay que usar el delimiter | para que omita los ; para las funciones

-- HAY QUE AÑADIR SIEMPRE deterministic esto significa que todas las veces que se ejecute esta función devolvera siempre el mismo resultado

-- CAMBIO O ELIMINACIÓN DE LOS PROGRAMAS 
-- a la hora de realizar un cambio en la defición de los programas realizaremos el siguiente comando aun que tambien se puede usar el comando alter pero usaremos lo siguiente
-- SINTAXIS
DROP FUNCTION|PROCEDURE|TRIGGER nombre;
-- DECLARACIÓN DE LAS VARIABLES 
DECLARE nombre,nombe2 int [DEFAULT 0];

-- ASIGNACIÓN DE VALORES 
SET nombre=2,nombre2=34;

-- select into se empleara para cuando el valor de una variable procede de una consulta previa, además de que estas solo podran devolver un valor
SELECT 2*7 into nombre_variable;

-- PRO TIPS 
-- nunca poner los mismos nombre que las columnas para evitar errores y problemas futuro de depuración de codigo.


