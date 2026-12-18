-- name: resumen
SELECT count(*) AS oportunidades,
 count(*) FILTER(WHERE deal_stage='Won') AS ganadas,
 count(*) FILTER(WHERE deal_stage='Lost') AS perdidas,
 count(*) FILTER(WHERE deal_stage IN('Prospecting','Engaging')) AS abiertas,
 coalesce(sum(close_value) FILTER(WHERE deal_stage='Won'),0) AS valor_ganado,
 round(100.0*count(*) FILTER(WHERE deal_stage='Won')/nullif(count(*) FILTER(WHERE deal_stage IN('Won','Lost')),0),2) AS tasa_ganancia_cerradas_pct,
 round(100.0*count(*) FILTER(WHERE deal_stage='Won')/nullif(count(*),0),2) AS ganadas_sobre_total_pct,
 round(avg(close_value) FILTER(WHERE deal_stage='Won'),2) AS valor_medio_ganado,
 count(*) FILTER(WHERE account IS NULL) AS sin_cuenta,
 count(*) FILTER(WHERE account IS NULL AND deal_stage IN('Prospecting','Engaging')) AS abiertas_sin_cuenta,
 round(100.0*count(*) FILTER(WHERE account IS NULL AND deal_stage IN('Prospecting','Engaging'))/nullif(count(*) FILTER(WHERE deal_stage IN('Prospecting','Engaging')),0),2) AS sin_cuenta_sobre_abiertas_pct,
 min(engage_date) AS primer_inicio,max(engage_date) AS ultimo_inicio,
 min(close_date) AS primer_cierre,max(close_date) AS ultimo_cierre
FROM crm_p1.opportunities;

-- name: etapas
SELECT deal_stage AS etapa,count(*) AS oportunidades,
 round(100.0*count(*)/sum(count(*)) OVER(),2) AS participacion_pct,
 count(*) FILTER(WHERE account IS NULL) AS sin_cuenta,
 count(*) FILTER(WHERE close_date IS NULL) AS sin_fecha_cierre,
 count(*) FILTER(WHERE close_value IS NULL) AS sin_valor_cierre
FROM crm_p1.opportunities GROUP BY deal_stage ORDER BY deal_stage;

-- name: productos
WITH base AS (
 SELECT p.product,p.series,count(o.opportunity_id) AS oportunidades,
 count(*) FILTER(WHERE o.deal_stage='Won') AS ganadas,
 count(*) FILTER(WHERE o.deal_stage='Lost') AS perdidas,
 count(*) FILTER(WHERE o.deal_stage IN('Prospecting','Engaging')) AS abiertas,
 coalesce(sum(o.close_value) FILTER(WHERE o.deal_stage='Won'),0) AS valor_ganado,
 round(avg(o.close_value) FILTER(WHERE o.deal_stage='Won'),2) AS valor_medio_ganado
 FROM crm_p1.products p LEFT JOIN crm_p1.opportunities o ON o.product=p.product
 GROUP BY p.product,p.series)
SELECT *,round(100.0*ganadas/nullif(ganadas+perdidas,0),2) AS tasa_ganancia_cerradas_pct,
 round(100.0*valor_ganado/nullif(sum(valor_ganado) OVER(),0),2) AS participacion_valor_pct,
 dense_rank() OVER(ORDER BY valor_ganado DESC) AS posicion_valor
FROM base ORDER BY valor_ganado DESC,product;

-- name: asesores
WITH base AS (
 SELECT s.sales_agent,s.manager,s.regional_office,count(o.opportunity_id) AS oportunidades,
 count(*) FILTER(WHERE o.deal_stage='Won') AS ganadas,
 count(*) FILTER(WHERE o.deal_stage='Lost') AS perdidas,
 count(*) FILTER(WHERE o.deal_stage IN('Prospecting','Engaging')) AS abiertas,
 coalesce(sum(o.close_value) FILTER(WHERE o.deal_stage='Won'),0) AS valor_ganado
 FROM crm_p1.sales_teams s LEFT JOIN crm_p1.opportunities o ON o.sales_agent=s.sales_agent
 GROUP BY s.sales_agent,s.manager,s.regional_office)
SELECT *,round(100.0*ganadas/nullif(ganadas+perdidas,0),2) AS tasa_ganancia_cerradas_pct,
 dense_rank() OVER(ORDER BY valor_ganado DESC) AS posicion_valor
FROM base ORDER BY valor_ganado DESC,sales_agent;

-- name: oficinas
SELECT s.regional_office,count(o.opportunity_id) AS oportunidades,
 count(*) FILTER(WHERE o.deal_stage='Won') AS ganadas,
 count(*) FILTER(WHERE o.deal_stage='Lost') AS perdidas,
 count(*) FILTER(WHERE o.deal_stage IN('Prospecting','Engaging')) AS abiertas,
 coalesce(sum(o.close_value) FILTER(WHERE o.deal_stage='Won'),0) AS valor_ganado,
 round(100.0*count(*) FILTER(WHERE o.deal_stage='Won')/nullif(count(*) FILTER(WHERE o.deal_stage IN('Won','Lost')),0),2) AS tasa_ganancia_cerradas_pct
FROM crm_p1.sales_teams s LEFT JOIN crm_p1.opportunities o ON o.sales_agent=s.sales_agent
GROUP BY s.regional_office ORDER BY valor_ganado DESC,s.regional_office;

-- name: cierres_trimestrales
WITH base AS (
 SELECT date_trunc('quarter',close_date)::date AS trimestre,
 count(*) AS cerradas,count(*) FILTER(WHERE deal_stage='Won') AS ganadas,
 count(*) FILTER(WHERE deal_stage='Lost') AS perdidas,
 coalesce(sum(close_value) FILTER(WHERE deal_stage='Won'),0) AS valor_ganado,
 min(close_date) AS primer_cierre_observado,max(close_date) AS ultimo_cierre_observado
 FROM crm_p1.opportunities WHERE deal_stage IN('Won','Lost') AND close_date IS NOT NULL
 GROUP BY date_trunc('quarter',close_date)::date),
comparacion AS (SELECT *,lag(valor_ganado) OVER(ORDER BY trimestre) AS valor_anterior,
 lag(trimestre) OVER(ORDER BY trimestre) AS trimestre_anterior FROM base)
SELECT *,round(100.0*ganadas/nullif(cerradas,0),2) AS tasa_ganancia_cerradas_pct,
 CASE WHEN trimestre_anterior=(trimestre-interval '3 months')::date
 THEN round(100.0*(valor_ganado-valor_anterior)/nullif(valor_anterior,0),2) END AS variacion_trimestral_pct
FROM comparacion ORDER BY trimestre;

-- name: sectores
SELECT a.sector,(o.account IS NULL) AS cuenta_no_identificada,
 count(*) AS oportunidades,count(*) FILTER(WHERE o.deal_stage='Won') AS ganadas,
 count(*) FILTER(WHERE o.deal_stage='Lost') AS perdidas,
 count(*) FILTER(WHERE o.deal_stage IN('Prospecting','Engaging')) AS abiertas,
 coalesce(sum(o.close_value) FILTER(WHERE o.deal_stage='Won'),0) AS valor_ganado,
 round(100.0*count(*) FILTER(WHERE o.deal_stage='Won')/nullif(count(*) FILTER(WHERE o.deal_stage IN('Won','Lost')),0),2) AS tasa_ganancia_cerradas_pct
FROM crm_p1.opportunities o LEFT JOIN crm_p1.accounts a ON o.account=a.account
GROUP BY a.sector,(o.account IS NULL) ORDER BY valor_ganado DESC,a.sector NULLS LAST;

-- name: ciclo_cierre
SELECT deal_stage AS etapa,count(*) AS casos_evaluables,
 min(close_date-engage_date) AS minimo_dias,
 round(avg(close_date-engage_date),2) AS promedio_dias,
 percentile_disc(0.5) WITHIN GROUP(ORDER BY close_date-engage_date) AS mediana_discreta_dias,
 max(close_date-engage_date) AS maximo_dias
FROM crm_p1.opportunities WHERE deal_stage IN('Won','Lost') AND engage_date IS NOT NULL
 AND close_date IS NOT NULL AND close_date>=engage_date
GROUP BY deal_stage ORDER BY deal_stage;
