SELECT
  CASE
    WHEN users.country = 'España' THEN 'Spain'
    ELSE users.country
  END AS pais,
  COUNT(*) AS total_pedidos,
  COUNT(DISTINCT orders.user_id) AS total_clientes,
  ROUND(
    COUNT(*) / COUNT(DISTINCT orders.user_id), 2
  ) AS promedio_pedidos_cliente
FROM
  `bigquery-public-data.thelook_ecommerce.orders` AS orders
INNER JOIN
  `bigquery-public-data.thelook_ecommerce.users` AS users
ON
  orders.user_id = users.id
WHERE
  orders.status = 'Complete'
GROUP BY
  pais
ORDER BY
  total_pedidos DESC;
