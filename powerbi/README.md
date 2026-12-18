# Fuente editable del informe

- [P1_Control_Comercial_B2B.pbip](P1_Control_Comercial_B2B.pbip): proyecto de Power BI Desktop.
- `P1_Control_Comercial_B2B.Report/definition`: páginas y visuales PBIR.
- `P1_Control_Comercial_B2B.SemanticModel/definition`: tablas, medidas y relaciones TMDL.
- [tema_crm_b2b.json](tema_crm_b2b.json): tema personalizado del proyecto.

La presentación lista para revisar se encuentra en el [PBIX](../reports/P1_Control_Comercial_B2B.pbix) y en el [PDF](../reports/presentacion/P1_Control_Comercial_B2B.pdf). Las carpetas `.pbi` son caché o configuración local y están excluidas de Git. Abrir la fuente sin esa caché requiere reconstruir la conexión y actualizar desde PostgreSQL según el [contrato de reproducción](../docs/reproduccion.md).

Las nueve medidas se encuentran en `fact_oportunidades.tmdl`. Los dos calendarios tienen roles distintos; el filtro de cierre pertenece a la página temporal y no al resumen completo.
