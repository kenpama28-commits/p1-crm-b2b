# Capa depurada CRM B2B · Versión 1

## Alcance

La entrega `crm_b2b_v1` aplica dos reglas de nomenclatura sobre la fuente pública ficticia: R01 v1.0.0, GTXPro → GTX Pro; y R02 v1.0.0, technolgy → technology. La primera modifica 1.480 valores de producto en oportunidades; la segunda, 12 sectores de cuenta. La bitácora contiene 1.492 cambios de celda en dos tablas.

La normalización conserva columnas, registros, claves, ausencias y valores económicos. La moneda de cierre/precio y la obligatoriedad definitiva de cuenta en abiertas permanecen pendientes. La capa CSV no incluye el modelo SQL ni extensiones de facturación, tickets o comisiones.

## Archivos

- `data/processed/crm_b2b_v1/accounts.csv`: 85 cuentas.
- `data/processed/crm_b2b_v1/products.csv`: 7 productos, sin cambios de contenido respecto a la fuente.
- `data/processed/crm_b2b_v1/sales_teams.csv`: 35 asesores, sin cambios de contenido respecto a la fuente.
- `data/processed/crm_b2b_v1/sales_pipeline.csv`: 8.800 oportunidades.
- `data/processed/crm_b2b_v1/data_dictionary.csv`: 21 definiciones de referencia; no representa un contrato técnico completo.
- `data/processed/crm_b2b_v1/manifest.json`: versión, reglas, identidad de entrega, hashes de entrada/salida y límites.
- `reports/crm_b2b_v1/reglas_aplicadas.csv`: catálogo y versiones.
- `reports/crm_b2b_v1/bitacora_cambios.csv`: diferencias por entidad, identificador y campo.
- `reports/crm_b2b_v1/controles.csv`: 55 controles y sus resultados.
- `reports/crm_b2b_v1/resumen_validacion.json`: impacto, conciliación e integridad referencial.

## Evidencia de validación

Los 55 controles resultaron satisfactorios. Se conservaron las 8.800 oportunidades y el valor de cierre Won de 10.005.534 unidades de la fuente. Las referencias informadas de producto quedan resueltas y se mantienen las 1.425 oportunidades sin cuenta. Cada valor económico individual coincide con el original.

El notebook 05 se ejecutó dos veces en kernels nuevos. La segunda ejecución produjo los mismos archivos y hashes; reaplicar R01/R02 sobre la capa normalizada no generó cambios adicionales. La recarga de los CSV exportados coincidió con las tablas validadas en memoria. Los originales y los notebooks anteriores permanecieron íntegros.

## Reproducción y protección de versión

El notebook `notebooks/05_generar_capa_depurada.ipynb` es independiente y genera la entrega desde `data/raw`. El entorno requiere pandas e ipykernel. Las salidas usan UTF-8, delimitador coma y fin de línea LF; CSV no almacena tipos nativos.

La identidad de entrega depende de hashes de entrada, reglas y versión del proceso. Los archivos existentes se reutilizan únicamente si su contenido coincide. Una diferencia bloquea la exportación y requiere una nueva versión o revisión explícita. El manifiesto se escribe al final; no se afirma atomicidad del conjunto de archivos.
