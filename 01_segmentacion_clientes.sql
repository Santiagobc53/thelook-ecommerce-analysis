WITH segmentacion_clientes AS (
  SELECT
    user_id,
    COUNT(*) AS total_pedidos,
    CASE
      WHEN COUNT(*) >= 3 THEN 'Frecuente'
      WHEN COUNT(*) = 2 THEN 'Recurrente'
      ELSE 'Ocasional'
    END AS categoria_cliente
  FROM
    `bigquery-public-data.thelook_ecommerce.orders`
  WHERE
    status = 'Complete'
  GROUP BY
    user_id
)

SELECT
  categoria_cliente,
  COUNT(*) AS total_clientes,
  ROUND(
    COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2
  ) AS porcentaje_clientes
FROM
  segmentacion_clientes
GROUP BY
  categoria_cliente
ORDER BY
  total_clientes DESC;
