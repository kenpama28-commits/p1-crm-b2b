# Competencias demostradas y trazabilidad

## Síntesis de portafolio

**Control comercial B2B con Python, PostgreSQL y Power BI.** Desarrollo de un flujo reproducible sobre 8.800 oportunidades de una empresa ficticia, con depuración trazable, modelo relacional, indicadores SQL, modelo dimensional y tablero de dos páginas. Conciliación entre CSV, PostgreSQL y DAX, con resultados y límites documentados.

## Evidencias por competencia

| Competencia | Evidencia verificable |
|---|---|
| Python y pandas | [Notebooks](../notebooks/): perfilado, contratos de tipos, fechas, reglas, exportación y conciliación |
| Calidad y trazabilidad | [R01/R02, bitácora y controles](../reports/crm_b2b_v1/): 1.492 cambios de celda, conservación e idempotencia |
| PostgreSQL y modelado | [DDL relacional](../sql/01_modelo_relacional.sql), [carga y restricciones](../notebooks/06_modelo_relacional_y_carga_postgresql.ipynb) |
| SQL analítico | [Ocho consultas](../sql/02_indicadores_comerciales.sql), CTE, uniones, agregación y funciones de ventana |
| Modelo dimensional | [Vistas bi_p1](../sql/03_modelo_dimensional.sql), grano de oportunidad, dimensiones y roles de fecha |
| Power BI y DAX | [PBIX](../reports/P1_Control_Comercial_B2B.pbix), [fuente PBIP](../powerbi/P1_Control_Comercial_B2B.pbip) y nueve medidas |
| Interpretación comercial | [Resultados y límites](../reports/comercial_v1/informe_comercial.md): denominadores, contribución y cobertura |
| Reproducibilidad documental | [Reproducción](reproduccion.md), manifiestos, notebooks ejecutados y revisión del paquete público |

## Afirmación breve para CV

> Desarrollé un proyecto de análisis comercial B2B con Python, PostgreSQL y Power BI sobre 8.800 oportunidades ficticias; implementé depuración trazable, ocho consultas SQL, un modelo dimensional y un tablero con nueve medidas DAX, conciliando los indicadores entre archivos, base de datos y presentación.

## Alcance de las afirmaciones

La evidencia demuestra una implementación local de portafolio. No acredita experiencia productiva con datos de empleadores, administración empresarial de CRM, trabajo en equipo mediante pull requests, despliegue en la nube, certificación normativa ni operación con grandes volúmenes. Repositorio público: [kenpama28-commits/p1-crm-b2b](https://github.com/kenpama28-commits/p1-crm-b2b). La grabación de una demostración continúa pendiente.
