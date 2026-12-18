# Indicadores comerciales SQL · Versión 1

## Alcance y trazabilidad

Análisis descriptivo del snapshot crm_b2b_v1 sobre crm_p1 en PostgreSQL. Notebook: `notebooks/07_analisis_sql_indicadores_comerciales.ipynb`. Consultas: `sql/02_indicadores_comerciales.sql`. Evidencias: `reports/comercial_v1`.

La identidad de entrega y la huella de datos se cotejan con la validación del notebook 06. Las consultas se ejecutan en una única transacción REPEATABLE READ, READ ONLY, con p1_lectura. No modifican las tablas. Los hashes de entrada, SQL y snapshot constan en validacion_indicadores.json.

## Definiciones y denominadores

| Indicador | Criterio |
|---|---|
| Tasa de ganancia entre cerradas | Won / (Won + Lost), mismo segmento y periodo |
| Ganadas sobre total | Won / todas, incluyendo abiertas |
| Valor ganado | Suma close_value en Won, unidades de fuente |
| Valor medio ganado | Valor ganado / número Won |
| Participación de valor | Valor ganado del segmento / total ganado |
| Duración de cierre | Días calendario entre engage_date y close_date de cerradas válidas |
| Mediana de duración | Mediana discreta de días observados |
| Variación trimestral | Cambio de valor ganado entre trimestres consecutivos, base no cero |

Denominadores cero producen NULL. Las tasas se calculan desde los conteos, no promediando tasas segmentadas. Los valores se agregan con precisión decimal. Las tasas y medias se presentan a dos decimales; las participaciones redondeadas pueden no sumar exactamente 100%.

## Cobertura de consultas

- resumen: universo, cierres, importes y ausencias de cuenta.
- etapas: composición actual del snapshot, sin inferir transiciones históricas.
- productos: catálogo completo, cobertura, tasa, participación y ranking de valor.
- asesores: maestro completo, con casos sin oportunidades y tasas no aplicables.
- oficinas: agregación por oficina del asesor, no ubicación de la cuenta.
- cierres_trimestrales: agrupación por close_date, con cobertura y variación observada.
- sectores: atribución por cuenta, preservando el grupo sin cuenta identificada.
- ciclo_cierre: cerradas con fechas válidas, sin extrapolar duración a abiertas.

## Validación

Los indicadores se contrastan con cálculos independientes sobre CSV: conteos, sumas decimales, medias, tasas, rankings, participación, periodos y duración. Las particiones concilian contra los totales. La cobertura incluye los siete productos y 35 asesores. El reporte contiene 466 verificaciones por indicador/segmento, todas satisfactorias.

Los ocho CSV de resultados conservan todos los segmentos. controles.csv y validacion_indicadores.json registran las comprobaciones. En los CSV, un vacío en una tasa representa NULL/no aplicable, no cero.

## Límites de interpretación

Empresa ficticia y datos históricos; moneda de cierre sin confirmación expresa. No existen metas, costes, cantidades, facturas o cobros para evaluar rentabilidad, productividad ajustada o descuentos.

La primera fecha de cierre observada es 1-mar-2017. El primer trimestre no presenta cierres observados en enero/febrero; las variaciones frente a él tienen cobertura desigual. No se atribuyen automáticamente a crecimiento comparable, estacionalidad ni causalidad.

Tasas y duraciones de cerradas tienen selección por maduración. El estado del snapshot no reconstruye un embudo histórico ni permite predecir el cierre de todas las abiertas.
