# Control comercial B2B: de datos CRM a decisiones en Power BI

**Python · pandas · PostgreSQL · SQL · Power BI · DAX · Jupyter Notebook**

[Repositorio en GitHub](https://github.com/kenpama28-commits/p1-crm-b2b)

Proyecto de portafolio de **Kevin Emir Palacio Martínez**. Construye una cadena verificable desde cinco CSV de oportunidades comerciales hasta un tablero interactivo, con controles de calidad, normalización trazable y conciliación entre archivos, base de datos e indicadores.

**Caso de negocio:** conocer la composición de oportunidades, identificar productos y oficinas que aportan al valor ganado y evaluar resultados por periodo sin confundir ausencias, oportunidades abiertas y cierres.

> Datos históricos de una empresa ficticia. Los importes comerciales se presentan en unidades de la fuente; no se atribuyen a COP o USD ni se interpretan como facturación o recaudo.

## Revisar el proyecto en tres minutos

1. **Presentación:** [tablero PDF](reports/presentacion/P1_Control_Comercial_B2B.pdf) o [PBIX interactivo](reports/P1_Control_Comercial_B2B.pbix).
2. **Resultados:** [informe comercial](reports/comercial_v1/informe_comercial.md), [indicadores exportados](reports/comercial_v1/) y [definiciones de KPI](docs/indicadores_comerciales.md).
3. **Evidencia técnica:** [consultas SQL](sql/02_indicadores_comerciales.sql), [modelo dimensional](docs/modelo_dimensional_power_bi.md) y [notebook de validación del tablero](notebooks/09_validacion_informe_power_bi.ipynb).

## Vista del tablero

### Resumen comercial

![Resumen comercial del tablero Power BI](docs/imagenes/01_resumen_comercial.png)

### Cierres y evolución

![Evolución mensual y resultados trimestrales en Power BI](docs/imagenes/02_cierres_evolucion.png)

Las imágenes proceden de la exportación nativa del PBIX, sin reconstruir los gráficos. El resumen conserva abiertas; la segunda página utiliza fecha de cierre. [Diseño y validación](docs/informe_power_bi.md).

## Resultados principales

| Indicador | Resultado | Universo |
|---|---:|---|
| Oportunidades | 8.800 | Todas las oportunidades |
| Ganadas / perdidas / abiertas | 4.238 / 2.473 / 2.089 | Estado del snapshot |
| Valor ganado | 10.005.534 | Suma de valor de oportunidades Won |
| Tasa de ganancia entre cerradas | 63,15 % | Won / (Won + Lost) |
| Valor medio ganado | 2.360,91 | Valor ganado / oportunidades Won |

- **GTX Pro aporta el 35,09 % del valor ganado:** 3.510.578 unidades. Es una medida de contribución, no una prueba causal de mejor desempeño.
- **West lidera el valor agregado por oficina:** 3.568.647 unidades. La comparación no controla metas, tamaño de equipo o mezcla de cartera.
- **El segundo trimestre de 2017 registra 3.086.111 unidades.** El primer trimestre solo tiene cierres observados desde marzo; no se presenta una comparación de crecimiento homogénea.
- **1.425 abiertas carecen de cuenta identificada**, equivalentes al 68,21 % de las abiertas. Se conservan en el análisis y se distingue su atribución desconocida.

## Qué aporta la implementación

- Normalización de `GTXPro → GTX Pro` y `technolgy → technology`: **1.492 cambios de celda**, con bitácora, versión y conservación de registros e importes.
- Modelo PostgreSQL con claves primarias y foráneas, restricciones, carga transaccional, repetición controlada y pruebas de rollback.
- Ocho consultas comerciales con uniones, agregaciones, CTE y funciones de ventana, contrastadas con cálculos independientes sobre CSV.
- Modelo estrella con cinco dimensiones, dos roles de fecha y una fila de hechos por oportunidad.
- Tablero con nueve medidas DAX, filtros por contexto y dos páginas con límites de interpretación explícitos.
- Fuente editable **PBIP/PBIR/TMDL**, junto al PBIX de presentación y resultados de validación legibles.

```mermaid
flowchart LR
    A[CSV originales] --> B[Perfilado y controles]
    B --> C[Normalización R01 y R02]
    C --> D[PostgreSQL: crm_p1]
    D --> E[Indicadores SQL]
    D --> F[Vistas dimensionales: bi_p1]
    F --> G[Power BI y DAX]
    C --> H[Bitácora y manifiestos]
    E --> I[Conciliación independiente]
    G --> I
```

## Evidencias de calidad

| Capa | Evidencia | Resultado registrado |
|---|---|---:|
| Depuración | [Controles y bitácora](reports/crm_b2b_v1/) | 55 controles satisfactorios |
| PostgreSQL | [Conciliación, restricciones y rollback](reports/postgresql_v1/validacion_carga.json) | Snapshot coincidente y seis pruebas negativas/rollback correctas |
| Indicadores SQL | [Validación comercial](reports/comercial_v1/validacion_indicadores.json) | 466 verificaciones satisfactorias |
| Modelo dimensional | [Validación de vistas](reports/dimensional_v1/validacion_modelo.json) | 286 controles satisfactorios |
| Informe Power BI | [Validación de presentación](reports/powerbi_v1/validacion_informe.json) | 260 controles satisfactorios |
| PBIR | [Esquemas públicos de Microsoft](reports/powerbi_v1/validacion_esquemas_pbir.json) | 35 archivos conformes |

Los conteos corresponden a verificaciones de naturaleza distinta y no se suman como una cobertura global. La observación nativa de Power BI abarca [cinco casos registrados](reports/powerbi_v1/observaciones_power_bi.json). El [índice de evidencias](reports/README.md) distingue resultados calculados, registros de ejecución y observación visual.

## Estructura

```text
p1-crm-b2b/
├── README.md
├── CHANGELOG.md
├── requirements.in / requirements.lock.txt
├── data/
│   ├── raw/                 # Cinco CSV originales
│   └── processed/           # Capas depurada y dimensional versionadas
├── notebooks/               # Nueve notebooks con resultados
├── sql/                     # Modelo relacional, indicadores y vistas
├── powerbi/                 # Fuente editable PBIP, PBIR, TMDL y tema
├── reports/                 # PBIX, PDF, resultados y controles
├── docs/                    # Modelos, diccionario, metodología y presentación
└── scripts/                 # Infraestructura local y perfilado auxiliar
```

## Reproducción y revisión técnica

El entorno de referencia es **Python 3.14.2, PostgreSQL 18 y Power BI Desktop en Windows**. Los notebooks 01–05 y 09 permiten revisar los cálculos sobre archivos; 06–08 requieren la instancia PostgreSQL local del proyecto.

[Configuración y orden de ejecución](docs/reproduccion.md) · [Diccionario técnico](docs/diccionario_tecnico.md) · [Metodología y calidad](docs/metodologia_y_calidad.md) · [Fuente editable Power BI](powerbi/P1_Control_Comercial_B2B.pbip).

La [prueba de portabilidad](reports/repositorio_v1/portabilidad_notebooks.json) ejecutó los notebooks 01–05 y 09 en kernels nuevos: 42 celdas sin errores sobre una copia de archivos públicos. No constituye una prueba de reinstalación en otra máquina.

Los directorios `.local`, `.venv` y `.pbi` no se publican. La reproducción crea credenciales propias; no requiere contraseñas del autor.

## Alcance y limitaciones

Análisis descriptivo de un snapshot pequeño y multitabla. No incluye predicción, datos de empleadores, facturas, cobros, comisiones, tickets ni ANS. Los estados no reconstruyen transiciones históricas del pipeline. No se declara certificación de normas, escalabilidad de producción ni validación en Power BI Service.

## Autoría y fuente

**Autor:** Kevin Emir Palacio Martínez. [Competencias y evidencias](docs/cv_evidencias.md) · [Presentación del caso](docs/presentacion_del_caso.md).

**Datos base:** [CRM Sales Opportunities, Maven Analytics](https://mavenanalytics.io/data-playground/crm-sales-opportunities), con origen indicado en data.world y licencia declarada **Public Domain**. Las reglas, el modelo, los controles y el tablero son la implementación de este repositorio. [Procedencia y atribución](docs/fuente_y_atribucion.md).
