SELECT DISTINCT
  country,
  CASE
    WHEN country = 'España' THEN 'Spain'
    ELSE country
  END AS pais_estandarizado
FROM
  `bigquery-public-data.thelook_ecommerce.users`
ORDER BY
  country;
