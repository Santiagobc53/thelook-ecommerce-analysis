SELECT
  CASE
    WHEN users.country = 'España' THEN 'Spain'
    ELSE users.country
  END AS pais,
  COUNT(DISTINCT users.id) AS total_usuarios,
  COUNT(DISTINCT CASE
    WHEN orders.order_id IS NULL THEN users.id
  END) AS usuarios_sin_pedidos,
  ROUND(
    COUNT(DISTINCT CASE
      WHEN orders.order_id IS NULL THEN users.id
    END) * 100.0 / COUNT(DISTINCT users.id), 2
  ) AS porcentaje_sin_pedidos
FROM
  `bigquery-public-data.thelook_ecommerce.users` AS users
LEFT JOIN
  `bigquery-public-data.thelook_ecommerce.orders` AS orders
ON
  users.id = orders.user_id
GROUP BY
  pais
ORDER BY
  usuarios_sin_pedidos DESC;
