#1. Consulta de Análisis: Seleccionar el nombre del producto, el stock actual y el
#nombre de la categoría, pero solo de aquellos productos que pertenecen a la
#categoría 'Hogar' y tienen un precio mayor a $50.000.

SELECT pr.nombre AS producto, pr.stock_actual, ca.nombre AS categoria
FROM productos pr 
JOIN categorias ca ON pr.categoria_id = ca.id
WHERE ca.nombre = 'Hogar' AND  pr.precio > 50000;

#2. Consulta de Agregación: Obtener el promedio de precios de productos por cada
#categoría.

SELECT ca.nombre AS categoria, AVG(pr.precio) AS prom_precios
FROM productos pr 
JOIN categorias ca ON pr.categoria_id = ca.id
GROUP BY ca.nombre;