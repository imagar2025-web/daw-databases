-- CREACIÓN DE BASE DE DATOS Y TABLAS
CREATE DATABASE IF NOT EXISTS prueba_procedimientos_handler;
USE prueba_procedimientos_handler;

-- Tabla principal con clave primaria
CREATE TABLE IF NOT EXISTS usuarios (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL
);

-- Tabla con clave foránea
CREATE TABLE IF NOT EXISTS pedidos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    usuario_id INT,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE RESTRICT
);

-- 1️⃣ ERROR 1062 - Clave primaria duplicada
DELIMITER //
drop procedure InsertarUsuarioDuplicado;//
CREATE PROCEDURE InsertarUsuarioDuplicado()
BEGIN
    
    INSERT INTO usuarios (id, nombre) VALUES (1, 'Juan');
    INSERT INTO usuarios (id, nombre) VALUES (1, 'Pedro'); -- ERROR 1062 CAPTURADO
END;
//
DELIMITER ;
CALL InsertarUsuarioDuplicado();


-- 2️⃣ ERROR 1452 - Violación de clave foránea
DELIMITER //
CREATE PROCEDURE InsertarPedidoSinUsuario()
BEGIN
    

    INSERT INTO pedidos (usuario_id) VALUES (999); -- ERROR 1452 CAPTURADO
END;
//
DELIMITER ;
CALL InsertarPedidoSinUsuario();


-- 3️⃣ ERROR 1451 - No se puede eliminar usuario con pedidos
DELIMITER //
CREATE PROCEDURE EliminarUsuarioConPedidos(IN user_id INT)
BEGIN
    DELETE FROM usuarios WHERE id = user_id;
END;
//
DELIMITER ;
CALL EliminarUsuarioConPedidos(1); -- ERROR 1451 CAPTURADO
-- 8️⃣ ERROR 1048 - Insertar NULL en NOT NULL
DELIMITER //
CREATE PROCEDURE InsertarUsuarioNulo()
BEGIN
    DECLARE CONTINUE HANDLER FOR SQLSTATE '23000' -- Error de NULL en NOT NULL (1048)
    BEGIN
        SELECT '⚠️ Error 1048: No se puede insertar un usuario con nombre NULL' AS Mensaje;
    END;

    INSERT INTO usuarios (nombre) VALUES (NULL); -- ERROR 1048 CAPTURADO
END;
//
DELIMITER ;
CALL InsertarUsuarioNulo();


-- 9️⃣ ERROR 1339 - Variable no declarada
DELIMITER //
CREATE PROCEDURE VariableNoDeclarada()
BEGIN
    DECLARE CONTINUE HANDLER FOR SQLSTATE '42000' -- Error de variable no declarada (1339)
    BEGIN
        SELECT '⚠️ Error 1339: Intentaste usar una variable no declarada' AS Mensaje;
    END;

    SET mi_variable = 10; -- ERROR 1339 CAPTURADO
END;
//
DELIMITER ;
CALL VariableNoDeclarada();
