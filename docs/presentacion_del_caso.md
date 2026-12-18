# Presentación del caso

## Resumen ejecutivo

El proyecto aborda una necesidad de control comercial: convertir archivos CRM en indicadores comparables sin perder registros ni ocultar problemas de calidad. Parte de 8.800 oportunidades de una empresa ficticia y mantiene una cadena de evidencia desde los CSV originales hasta PostgreSQL y Power BI.

La implementación identifica diferencias de nomenclatura, aplica dos reglas con 1.492 cambios trazables y conserva importes y ausencias. El modelo relacional controla integridad y la capa dimensional facilita el análisis por producto, oficina, sector y fecha.

Los resultados muestran 4.238 oportunidades ganadas, valor ganado de 10.005.534 unidades y tasa del 63,15 % entre cerradas. El tablero distingue el universo completo del contexto de cierre y declara las limitaciones de cobertura y moneda.

## Secuencia de demostración de cinco minutos

| Tiempo | Evidencia | Mensaje |
|---|---|---|
| 0:00–0:40 | README y fuente | Problema, datos ficticios, alcance y herramientas |
| 0:40–1:30 | Notebooks 02–05 y bitácora | Ausencias por etapa, diferencia de producto y corrección trazable |
| 1:30–2:20 | Modelo relacional y consultas | Claves, transacción, controles negativos y definición de tasas |
| 2:20–3:40 | Resumen comercial del PBIX | Totales; selección de GTX Pro; contribución por oficina |
| 3:40–4:30 | Cierres y evolución | Filtro de junio; matriz; límite del primer trimestre |
| 4:30–5:00 | Notebook 09 e índice de evidencias | Conciliación independiente, reproducibilidad y conclusiones |

Casos de referencia: GTX Pro tiene 1.480 oportunidades y valor ganado de 3.510.578. Junio de 2017 tiene 531 ganadas, 110 perdidas y valor ganado de 1.338.466. Las selecciones se restablecen al finalizar la demostración.

## Estado de los materiales

El PBIX, la exportación PDF y las imágenes son entregables del repositorio. Este documento es un guion profesional; no acredita una grabación realizada ni contiene enlaces a videos inexistentes.
