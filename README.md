# Sistema de Pedidos - MySQL

Proyecto de base de datos relacional desarrollado en MySQL para practicar
modelado de datos, relaciones entre tablas, consultas SQL, vistas y agregaciones.

El sistema simula un **flujo real de pedidos**, donde:
- Un cliente realiza uno o más pedidos
- Cada pedido puede tener varios productos
- Los productos pertenecen a categorías
- Se pueden obtener reportes de ventas y subtotales

---

## 🛠️ Tecnologías utilizadas

- MySQL
- MySQL Workbench
- SQL estándar

---

## 📐 Modelo de datos

### Tablas principales

- **categorias**
- **productos**
- **clientes**
- **pedidos**
- **pedido_producto** (tabla intermedia)

### Relaciones

- Un cliente puede tener muchos pedidos
- Un pedido puede tener muchos productos
- Un producto pertenece a una categoría
- Relación muchos a muchos entre pedidos y productos

---

## 📁 Estructura del proyecto

📂 sistema_pedidos

01_schema.sql # Creación de la base de datos y tablas
02_data.sql # Inserción de datos de prueba
03_queries.sql # Consultas SQL (JOIN, GROUP BY, HAVING, etc.)
04_views.sql # Vistas para reportes

## Cómo ejecutar el proyecto

Abrir MySQL Workbench

Ejecutar en orden:

01_schema.sql

02_data.sql

03_queries.sql

04_views.sql

Consultar las vistas y queries para ver los resultados

### Archivo adicional

- **sistema_pedidos.sql**  
  Export completo de la base de datos (estructura + datos + vistas), 
  generado desde MySQL Workbench.

## Autor

Sebastian Luna