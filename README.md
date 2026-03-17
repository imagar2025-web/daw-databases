# 🗄️ Bases de Datos — DAW

> Repositorio con los ejercicios y scripts SQL del módulo de **Bases de Datos** del ciclo de Desarrollo de Aplicaciones Web (DAW 2024-2025).

---

## 🛠️ Tecnologías

![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=flat&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-336791?style=flat&logo=postgresql&logoColor=white)

---

## 📂 Estructura

```
daw-databases/
├── databases/                   ← Scripts de creación de todas las BD
├── 01-ddl-creacion/             ← CREATE DATABASE, CREATE TABLE, constraints
├── 02-select-basico/            ← WHERE, funciones de agregado, GROUP BY
├── 03-select-avanzado/          ← JOINs, subconsultas correlacionadas
├── 04-dml/                      ← INSERT, UPDATE, DELETE con subconsultas
├── 05-programacion-sql/         ← Procedimientos, funciones, handlers
├── 06-cursores/                 ← Cursores y recorrido fila a fila
├── 07-triggers/                 ← Triggers BEFORE/AFTER, SIGNAL
├── 08-usuarios-permisos/        ← CREATE USER, GRANT, seguridad
├── 09-examenes/                 ← Consultas complejas de examen
├── .gitignore
└── README.md
```

---

## 🗃️ Bases de Datos del módulo

| BD | Descripción | Temas donde se usa |
|----|-------------|-------------------|
| `practicas` | Departamentos, empleados, librería | SELECT, DML, DDL |
| `coches` | Marcas, concesionarios, ventas | SELECT, subconsultas |
| `constructora` | Proyectos, máquinas, conductores | JOINs, subconsultas |
| `jardineria` | Oficinas, empleados, pedidos, productos | DML avanzado, exámenes |
| `nba` | Equipos, jugadores, estadísticas | SELECT, agregados |
| `almacen` | Artículos, tiendas, fabricantes | DML complejo |
| `bares` | Bares, cervezas, repartos | DML, triggers |
| `club-deportivo` | Socios, deportes, inscripciones | DML, INSERT con SELECT |
| `world` | Países, ciudades, idiomas | SELECT |
| `sakila` | Videoclub (BD estándar MySQL) | Consultas avanzadas |

---

## 📈 Progresión

**Bloque 1** → DDL: Creación de BD y tablas con restricciones.

**Bloque 2-3** → SELECT: Desde consultas simples hasta JOINs y subconsultas correlacionadas.

**Bloque 4** → DML: INSERT, UPDATE y DELETE con subconsultas y tablas temporales.

**Bloque 5-7** → Programación: Procedimientos, funciones, cursores, triggers y signals.

**Bloque 8** → Seguridad: Usuarios y permisos.

---

## 🚀 Cómo usar

```bash
# Clonar el repositorio
git clone https://github.com/imagar2025-web/daw-databases.git

# Importar una BD en MySQL
mysql -u root -p < databases/jardineria.sql

# Ejecutar ejercicios
mysql -u root -p jardineria < 04-dml/ejercicios-dml-jardineria.sql
```

---

## 📝 Nota

Ejercicios realizados durante el curso 2024-2025 como parte del módulo de Bases de Datos del ciclo de DAW.
