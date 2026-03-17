#COMANDO SELECT 

/*
SINTAXIS: 
SELECT [DISTINCT , FUERZA A QUITAR LAS REPETICIONES] EXPRESION[COLUMNAS,OPERACIONES,...]
*/

#FILTRO, PALABRA RESERVADA WHERE

/*
 Operandos:
 Constantes: 3, 3.2, ‘España’, ‘2011-11-22’
	 Variables
	 Otras expresiones…
	 Operadores aritméticos:
	 +, -, *, /, %
Operadores relacionales:
	 >, <, <>, >=, <=, =
	 Devuelven 1 para cierto y 0 para falso
Operadores lógicos:
	 AND, OR, NOT
	 Toman como operandos los valores lógicos cierto (1) y
falso (0), además del valor nulo (null) (tabla pág 139)
*/

/*
 Operador de pertenencia a conjuntos: IN
 Operador de rango: BETWEEN… AND
 Test de valor nulo: IS null , IS NOT null
 Test de patrón: LIKE
 Límite de número de registros: LIMIT
*/

#OPERADOR IN indica que si alguno de los valores coniciden es decir tienen las mismas pertenencias a grupos

#ORDER BY 
/*
Pueden ser por varios criterios de ordenacion 
...order by dni asc,nombre desc;
*/

#Consultas resuminas
/*
count():numero de filas; *, incluye los nulos; nombreCampo, no los incluye
max()
min()
avg():valor medio
*/

/*
Las agrupaciones necesitan de un calculo resumido para funcionar en las consultas
Agrupaciones
SELECT [DISTINCT] select_expr
[,select_expr] ...
	[FROM tabla]
	[WHERE filtro]
		[GROUP BY expr [, expr].... ] HAVING expr calculoresumido
			[ORDER BY {nombre_columna | expr |
				posición} [ASC | DESC] , ...]
*/

#SUBCONSULTAS: se pueden anidar subconsultas 
select nombre from ejemploTablas 
where dni in (select colegiado from colegiados 
				where colegiado<5);

#operadores de las subconsultas 
/*
Exists: 
*/

#Consultas multitablas 

inner join 
right join 
left join 
natural join 
full join 