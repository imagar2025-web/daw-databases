DELIMITER //


-- 1. Crear la tabla Categorías
CREATE TABLE IF NOT EXISTS Categorias (
    idCategoria INT PRIMARY KEY,
    nombre VARCHAR(50) UNIQUE NOT NULL,
    descripcion VARCHAR(100)
);

-- 2. Procedimiento para insertar una categoría
CREATE PROCEDURE InsertarCategoria(
    IN p_idCategoria INT,
    IN p_nombre VARCHAR(50),
    IN p_descripcion VARCHAR(100)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        SELECT 'Error al insertar la categoría' AS mensaje;
    END;
    
    INSERT INTO Categorias (idCategoria, nombre, descripcion)
    VALUES (p_idCategoria, p_nombre, p_descripcion);
END //

-- 3. Procedimiento para buscar una categoría por su nombre
CREATE PROCEDURE BuscarCategoria(IN p_nombre VARCHAR(50))
BEGIN
    SELECT * FROM Categorias WHERE nombre = p_nombre;
END //

-- 4. Procedimiento para eliminar una categoría por su ID
drop procedure EliminarCategoria;
CREATE PROCEDURE EliminarCategoria(IN p_idCategoria INT)
BEGIN
    declare contador tinyint default 0;
    select count(*)  from categorias where idCategoria = p_idCategoria into contador;
    if contador >0 then
		DELETE FROM Categorias WHERE idCategoria = p_idCategoria;
     else 
		select concat('La categoria ', p_idCategoria,' No se puede borrar por que no existe') as error;
	end if;  
END //
delimiter ;
call EliminarCategoria(3);
-- 5. Procedimiento para modificar nombre y descripción de una categoría
CREATE PROCEDURE ModificarCategoria(
    IN p_idCategoria INT,
    IN p_nombreNuevo VARCHAR(50),
    IN p_descripcionNueva VARCHAR(100)
)
BEGIN
    UPDATE Categorias SET nombre = p_nombreNuevo, descripcion = p_descripcionNueva
    WHERE idCategoria = p_idCategoria;
END; //
delimiter ;
delimiter |
-- 6. Procedimiento para mostrar películas con coste superior a un valor
create procedure PelisLowCots(in coste decimal(5,2))
begin 
	select title from flim where rereplacement_cost > coste;
    
end;|



CREATE PROCEDURE PeliculasPorCoste(IN p_coste DECIMAL(10,2))
BEGIN
    SELECT * FROM sakila.film WHERE replacement_cost > p_coste;
END //

-- 7. Procedimiento para mostrar películas en un rango de coste
CREATE PROCEDURE PeliculasPorRangoCoste(IN p_min DECIMAL(10,2), IN p_max DECIMAL(10,2))
BEGIN
    SELECT * FROM sakila.film WHERE replacement_cost BETWEEN p_min AND p_max;
END //

-- 8. Procedimiento para obtener países de un continente con un idioma dado
CREATE PROCEDURE PaisesPorContinenteIdioma(IN p_continente VARCHAR(50), IN p_idioma VARCHAR(50))
BEGIN
    SELECT country.Name FROM world.country 
    INNER JOIN world.countrylanguage ON country.Code = countrylanguage.CountryCode
    WHERE country.Continent = p_continente AND countrylanguage.Language = p_idioma;
END //

-- 9. Función para calcular volumen de una esfera sin POW o PI
CREATE FUNCTION VolumenEsfera(p_radio FLOAT) RETURNS FLOAT
DETERMINISTIC
BEGIN
    RETURN (4.0 / 3.0) * 3.1416 * p_radio * p_radio * p_radio;
END //

-- 10. Procedimiento para cambiar el email de un cliente
CREATE PROCEDURE CambiarMailCliente(IN p_customer_id INT, IN p_nuevo_mail VARCHAR(100))
BEGIN
    UPDATE sakila.customer SET email = p_nuevo_mail WHERE customer_id = p_customer_id;
END //

-- 11. Procedimiento para cambiar el email usando nombre y apellidos
CREATE PROCEDURE CambiarMailPorNombre(
    IN p_nombre VARCHAR(50), 
    IN p_apellido VARCHAR(50), 
    IN p_nuevo_mail VARCHAR(100)
)
BEGIN
    DECLARE p_customer_id INT;
    SELECT customer_id INTO p_customer_id FROM sakila.customer WHERE first_name = p_nombre AND last_name = p_apellido;
    CALL CambiarMailCliente(p_customer_id, p_nuevo_mail);
END //

-- 12. Función para obtener el número de actor
CREATE FUNCTION ObtenerNumeroActor(p_nombre VARCHAR(50), p_apellido VARCHAR(50)) RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE actor_id INT;
    SELECT actor_id INTO actor_id FROM sakila.actor WHERE first_name = p_nombre AND last_name = p_apellido;
    RETURN actor_id;
END //

-- 13. Procedimiento para obtener películas por categoría
CREATE PROCEDURE PeliculasPorCategoria(IN p_categoria VARCHAR(50))
BEGIN
    SELECT f.* FROM sakila.film f
    INNER JOIN sakila.film_category fc ON f.film_id = fc.film_id
    INNER JOIN sakila.category c ON fc.category_id = c.category_id
    WHERE c.name = p_categoria;
END //

-- 14. Procedimiento para obtener películas de un actor en una categoría
CREATE PROCEDURE PeliculasPorActorCategoria(IN p_actor_id INT, IN p_categoria_id INT)
BEGIN
    SELECT f.* FROM sakila.film f
    INNER JOIN sakila.film_category fc ON f.film_id = fc.film_id
    INNER JOIN sakila.film_actor fa ON f.film_id = fa.film_id
    WHERE fc.category_id = p_categoria_id AND fa.actor_id = p_actor_id;
END //

-- 15. Procedimiento para borrar un actor
CREATE PROCEDURE BorrarActor(IN p_actor_id INT)
BEGIN
    DECLARE CONTINUE HANDLER FOR NOT FOUND
    BEGIN
        SELECT 'Este actor no existe' AS mensaje;
    END;
    
    DELETE FROM sakila.actor WHERE actor_id = p_actor_id;
END //

DELIMITER ;
