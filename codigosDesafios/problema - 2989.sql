SELECT
    dep.nome AS departamento,
    div.nome AS divisao,
    ROUND(AVG(COALESCE(v.total_vencimentos, 0) - COALESCE(d.total_descontos, 0)), 2) AS media,
    ROUND(MAX(COALESCE(v.total_vencimentos, 0) - COALESCE(d.total_descontos, 0)), 2) AS maior
FROM departamento dep
         INNER JOIN divisao div ON dep.cod_dep = div.cod_dep
         INNER JOIN empregado emp ON div.cod_divisao = emp.lotacao_div

         LEFT JOIN (
    SELECT ev.matr, SUM(venc.valor) AS total_vencimentos
    FROM emp_venc ev
             INNER JOIN vencimento venc ON ev.cod_venc = venc.cod_venc
    GROUP BY ev.matr
) v ON emp.matr = v.matr

         LEFT JOIN (
    SELECT ed.matr, SUM(des.valor) AS total_descontos
    FROM emp_desc ed
             INNER JOIN desconto des ON ed.cod_desc = des.cod_desc
    GROUP BY ed.matr
) d ON emp.matr = d.matr

GROUP BY
    dep.cod_dep, dep.nome,
    div.cod_divisao, div.nome
ORDER BY
    media DESC;