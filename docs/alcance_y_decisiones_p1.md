# Alcance y decisiones de P1

## Delimitación del alcance

P1 se centra en análisis y control comercial B2B.

## Etapa actual

Notebooks 01–03: comprensión y validación de la fuente. Notebook 04: ensayo de reglas. Notebook 05: aplicación de R01/R02 y generación de la capa versionada `data/processed/crm_b2b_v1`, con evidencias en `reports/crm_b2b_v1`. El notebook 06 define el modelo relacional y carga esa entrega en PostgreSQL con conciliación, repetición y pruebas de restricciones. El notebook 07 analiza el snapshot mediante ocho consultas SQL de solo lectura, con indicadores y validación independiente. El notebook 08 implementa seis vistas dimensionales. Power BI incorpora cinco relaciones, nueve medidas DAX y dos páginas; el notebook 09 registra la validación de la presentación. Los originales permanecen íntegros.

## Reglas aplicadas y decisiones pendientes

- R01 v1.0.0 aplicada: GTXPro → GTX Pro en product de oportunidades de la capa depurada. Evidencia: catálogo y discrepancia exacta. Alcance: equivalencia documentada para este snapshot; 1.480 cambios trazables.
- R02 v1.0.0 aplicada: technolgy → technology en sector de cuentas de la capa depurada. Corrección ortográfica limitada a 12 cuentas; sin fusión de categorías adicionales.
- Obligación de identificar cuenta en Prospecting/Engaging: por definir. Se preservan ausencias y registros.
- Tipos y dominios del notebook 03: contratos técnicos documentados en el DDL y en `docs/diccionario_tecnico.md`.
- Moneda de close_value y sales_price: sin confirmación expresa en el diccionario; no atribuir COP ni propagar USD de accounts.revenue.

## Evidencia y continuación

El notebook 04 conserva resultados del ensayo, bitácora mostrada, conteos antes/después, conservación de cada columna original, totales Decimal e idempotencia. El notebook 05 genera cinco CSV normalizados, catálogo de reglas, bitácora, controles y manifiesto de hashes. La capa CSV alimenta el modelo relacional implementado en el notebook 06; el modelo dimensional fuente está implementado en el notebook 08 y su configuración en Power BI está implementada. Las dos ejecuciones desde kernels nuevos produjeron hashes idénticos y los 55 controles fueron satisfactorios. Facturación, comisiones y tickets no forman parte de esta entrega; cualquier extensión futura requerirá un alcance y evidencias propios.
