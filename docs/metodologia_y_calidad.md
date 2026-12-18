# Metodología y criterios de calidad

## Aplicación de referencias

La documentación utiliza conceptos de CRISP-DM, gestión de datos y calidad de producto de datos como referencias de organización. La matriz identifica prácticas concretas y su evidencia; no constituye una declaración de cumplimiento integral ni una certificación.

| Referencia o fase | Aplicación | Evidencia |
|---|---|---|
| Comprensión del negocio | Preguntas comerciales, denominadores y alcance | README, definiciones de indicadores |
| Comprensión de los datos | Inventario, diccionario, vacíos y anomalías | Notebooks 01–03 |
| Preparación | Normalización limitada, bitácora, versiones y conservación | Notebooks 04–05 |
| Modelado de la solución analítica | Modelo relacional y dimensional; sin modelo predictivo | Notebooks 06 y 08, DDL |
| Evaluación | Conciliación independiente y restricciones | Notebooks 06–09 y reportes de control |
| Entrega | Tablero local, fuente editable y evidencia estática | PBIX, PBIP, PDF y README |
| Gestión de datos: metadatos e integración | Diccionario, claves, contratos de unidades y relaciones | Diccionario técnico, DDL y manifiestos |
| Gestión de datos: calidad y trazabilidad | Reglas R01/R02, registro de cambios y huellas | Bitácora y resultados versionados |
| Calidad: completitud | Ausencias por campo y etapa; obligatoriedad diferenciada | Notebook 02 |
| Calidad: consistencia | Nomenclaturas, dominios, cronología y referencias | Notebooks 03–06 |
| Calidad: trazabilidad | Fuente, versión de regla, entidad y campo cambiado | Notebook 05 y manifiestos |
| Calidad: precisión y comprensibilidad | Decimales, unidades y denominadores explícitos | SQL, DAX y documentación comercial |

La referencia a ISO/IEC 25012 se limita a características seleccionadas. La ausencia de una fuente comercial externa impide acreditar exactitud respecto de ventas reales; que un valor cumpla un formato o una FK no demuestra esa exactitud. No se evalúan todas las características de la norma. DAMA-DMBOK se utiliza como marco conceptual de metadatos, integración y calidad, sin afirmar un programa empresarial completo de gobierno.

## Contexto colombiano

La comunicación profesional se presenta en español y la instancia local usa la zona `America/Bogota`. Las fechas comerciales de origen son fechas sin hora: no se convierten artificialmente por zona horaria.

La fuente mantiene países y empresas de su contexto original. No se inventan NIT, domicilios colombianos, monedas, reglas tributarias ni requisitos locales de facturación. La lectura comercial evita presentar USD o COP cuando la unidad no está expresamente confirmada. La base se declara ficticia y no contiene datos aportados por empleadores.

## Límites de evaluación

Los controles son verificaciones ejecutadas sobre una copia concreta. No equivalen a disponibilidad, seguridad, rendimiento o calidad certificados para producción. La observación visual de Desktop y la validación de esquemas se mantienen separadas de la conciliación numérica.

## Referencias

- [CRISP-DM: ciclo y adaptación del proceso, IBM](https://www.ibm.com/docs/en/spss-modeler/18.6.0?topic=projects-crisp-dm-view).
- [DAMA-DMBOK, DAMA International](https://dama.org/learning-resources/dama-data-management-body-of-knowledge-dmbok/).
- [ISO/IEC 25012:2008, ficha del modelo de calidad de datos](https://www.iso.org/standard/35736.html).

La correspondencia de esta matriz es una adaptación descriptiva al caso, no una reproducción del texto completo de las referencias.
