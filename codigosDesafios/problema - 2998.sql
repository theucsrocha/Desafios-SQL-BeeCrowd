SELECT
    name,
    investment,
    month,
    return
FROM (
    SELECT
    c.name,
    c.investment,
    o.month,
    (SUM(o.profit) OVER (PARTITION BY c.id ORDER BY o.month) - c.investment) AS return,

    SUM(o.profit) OVER (PARTITION BY c.id ORDER BY o.month) AS total_acumulado
    FROM clients c
    JOIN operations o ON c.id = o.client_id
    ) AS query_principal
WHERE total_acumulado >= investment
  AND (
    name, month) IN (
    SELECT name, MIN(month)
    FROM (
    SELECT c.name, o.month, SUM(o.profit) OVER (PARTITION BY c.id ORDER BY o.month) as acc
    FROM clients c JOIN operations o ON c.id = o.client_id
    ) as sub
    WHERE acc >= investment
    GROUP BY name
    )
ORDER BY return DESC;