-- =========================================
-- Views
-- =========================================

create or replace view venta_categoria as 
select 
clientes.nombre as Nombre,
productos.nombre as Producto,
pedidos.fecha as Fecha,
pedido_producto.cantidad as Cantidad,
categorias.nombre as Categoria,
(pedido_producto.cantidad * productos.precio) as subtotal
from clientes
join pedidos on pedidos.id_cliente = clientes.id_cliente
join pedido_producto on pedido_producto.id_pedido = pedidos.id_pedido
join productos on productos.id_producto = pedido_producto.id_producto
join categorias on categorias.id_categoria = productos.id_categoria;

select * from venta_Categoria;

select 
Categoria, 
sum(subtotal) as SubTotal
from venta_categoria
group by Categoria;
