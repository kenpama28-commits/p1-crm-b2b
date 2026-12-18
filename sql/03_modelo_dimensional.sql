-- P1: capa dimensional de vistas, versión 1.
CREATE SCHEMA IF NOT EXISTS bi_p1 AUTHORIZATION p1_owner;
CREATE OR REPLACE VIEW bi_p1.dim_cuenta AS
SELECT account AS cuenta_key,account AS cuenta,sector,
 year_established AS anio_fundacion,revenue AS ingreso_anual_cuenta_millones_usd,
 employees AS empleados,office_location AS sede_cuenta,subsidiary_of AS matriz,
 true AS cuenta_identificada
FROM crm_p1.accounts
UNION ALL
SELECT '__CUENTA_NO_IDENTIFICADA__'::text,'Sin cuenta identificada'::text,NULL::text,
 NULL::smallint,NULL::numeric(20,2),NULL::bigint,NULL::text,NULL::text,false;
CREATE OR REPLACE VIEW bi_p1.dim_producto AS
SELECT product AS producto_key,product AS producto,series AS serie,
 sales_price AS precio_referencia FROM crm_p1.products;
CREATE OR REPLACE VIEW bi_p1.dim_asesor AS
SELECT sales_agent AS asesor_key,sales_agent AS asesor,manager AS gerente,
 regional_office AS oficina FROM crm_p1.sales_teams;
CREATE OR REPLACE VIEW bi_p1.dim_fecha_inicio AS
WITH fechas AS (
 SELECT engage_date AS fecha FROM crm_p1.opportunities WHERE engage_date IS NOT NULL
 UNION ALL SELECT close_date FROM crm_p1.opportunities WHERE close_date IS NOT NULL
),limites AS (
 SELECT date_trunc('year',min(fecha))::timestamp AS inicio,
 (date_trunc('year',max(fecha))+interval '1 year'-interval '1 day')::timestamp AS fin FROM fechas
),calendario AS (
 SELECT generate_series(inicio,fin,interval '1 day')::date AS fecha FROM limites
)
SELECT to_char(fecha,'YYYYMMDD')::integer AS fecha_key,fecha,
 extract(year FROM fecha)::integer AS anio,extract(quarter FROM fecha)::integer AS trimestre,
 extract(month FROM fecha)::integer AS mes,extract(day FROM fecha)::integer AS dia,
 (ARRAY['Enero','Febrero','Marzo','Abril','Mayo','Junio','Julio','Agosto','Septiembre','Octubre','Noviembre','Diciembre'])[extract(month FROM fecha)::integer] AS mes_nombre,
 to_char(fecha,'YYYY-MM') AS anio_mes,
 (extract(year FROM fecha)::integer*100+extract(month FROM fecha)::integer) AS anio_mes_key
FROM calendario;
CREATE OR REPLACE VIEW bi_p1.dim_fecha_cierre AS SELECT * FROM bi_p1.dim_fecha_inicio;
CREATE OR REPLACE VIEW bi_p1.fact_oportunidades AS
SELECT opportunity_id AS oportunidad_id,
 coalesce(account,'__CUENTA_NO_IDENTIFICADA__') AS cuenta_key,
 product AS producto_key,sales_agent AS asesor_key,deal_stage AS etapa,
 CASE WHEN engage_date IS NOT NULL THEN to_char(engage_date,'YYYYMMDD')::integer END AS fecha_inicio_key,
 CASE WHEN close_date IS NOT NULL THEN to_char(close_date,'YYYYMMDD')::integer END AS fecha_cierre_key,
 engage_date AS fecha_inicio,close_date AS fecha_cierre,close_value AS valor_cierre,
 (deal_stage='Won') AS es_ganada,(deal_stage IN('Won','Lost')) AS es_cerrada,
 (deal_stage IN('Prospecting','Engaging')) AS es_abierta
FROM crm_p1.opportunities;
COMMENT ON SCHEMA bi_p1 IS 'P1 CRM B2B dimensional views v1';
COMMENT ON VIEW bi_p1.dim_cuenta IS 'Includes one technical unknown member; not a fictitious customer imputation';
COMMENT ON VIEW bi_p1.fact_oportunidades IS 'One row per opportunity; source close-value currency not explicitly confirmed';
GRANT USAGE ON SCHEMA bi_p1 TO p1_lectura;
GRANT SELECT ON ALL TABLES IN SCHEMA bi_p1 TO p1_lectura;
