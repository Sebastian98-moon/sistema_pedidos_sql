-- =================================
-- Consultas principales
-- =================================

-- Producto por su categoria 
select productos.nombre as Producto,
categorias.nombre as Categoria
from productos
join categorias on productos.id_categoria = categorias.id_categoria;

-- Pedidos con cliente
select 
pedidos.id_pedido,
pedidos.fecha,
clientes.nombre as Cliente
from pedidos
join clientes on clientes.id_cliente = pedidos.id_cliente;

-- Ventas detalladas
select 
pedidos.id_pedido as Pedido,
pedidos.fecha as Fecha,
clientes.nombre as Cliente,
productos.nombre as Producto,
categorias.nombre as Categoria,
pedido_producto.cantidad as Cantidad,
(pedido_producto.cantidad * productos.precio) as subtotal
from pedidos
join clientes on clientes.id_cliente = pedidos.id_cliente
join pedido_producto on pedido_producto.id_pedido = pedidos.id_pedido
join productos on productos.id_producto = pedido_producto.id_producto
join categorias on categorias.id_categoria = productos.id_categoria;