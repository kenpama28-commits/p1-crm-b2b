# Informe comercial en Power BI

## Entrega y contexto

El informe contiene dos páginas de 1.600 × 900 píxeles. La versión editable se conserva en `powerbi/P1_Control_Comercial_B2B.pbip`, con definiciones PBIR y TMDL aptas para control de versiones. El PBIX de presentación se guarda desde Power BI Desktop en `reports/P1_Control_Comercial_B2B.pbix`.

El origen es la copia importada de las seis vistas `bi_p1`. El diseño no implica una nueva actualización del origen. Los importes comerciales permanecen en unidades de la fuente: no se atribuyen a una moneda no confirmada ni se presentan como facturación o recaudo.

## Páginas y decisiones de diseño

**Resumen comercial.** Conserva las 8.800 oportunidades, incluidas las abiertas sin fecha de cierre. Presenta volumen por estado, valor ganado, tasa entre cerradas y valor medio ganado. Los segmentadores de producto, oficina y sector recalculan tarjetas y gráficos. Las barras ordenadas describen contribución por producto y oficina; su escala utiliza millones de unidades, mientras que las tarjetas muestran los importes completos.

**Cierres y evolución.** Usa exclusivamente el rol de fecha de cierre. La cobertura predeterminada es marzo–diciembre de 2017; la página excluye los casos sin cierre registrado. Incluye segmentadores de mes, producto y oficina, cuatro indicadores, evolución mensual y matriz trimestral. La tasa total se recalcula sobre los conteos agregados.

Las páginas mantienen contextos independientes. No se sincroniza el filtro mensual con el resumen. Las interpretaciones estáticas se identifican como «referencia sin filtros» y se distinguen del contexto interactivo. Los identificadores técnicos están ocultos en el modelo; los atributos de dimensión no se suman de forma predeterminada. Los meses se ordenan por su clave cronológica.

## Validación y evidencia

El notebook `notebooks/09_validacion_informe_power_bi.ipynb` registra 260 controles de conciliación, referencias y disposición de objetos. La validación contra esquemas públicos de Microsoft abarca los 35 archivos de definición JSON. Esa conformidad estructural se complementa con observación del informe renderizado en Power BI Desktop.

| Caso observado | Ganadas | Perdidas | Valor ganado | Tasa entre cerradas |
|---|---:|---:|---:|---:|
| Universo completo | 4.238 | 2.473 | 10.005.534 | 63,15 % |
| GTX Pro | 729 | 418 | 3.510.578 | 63,56 % |
| Junio de 2017 | 531 | 110 | 1.338.466 | 82,84 % |
| Segundo trimestre de 2017 | 1.254 | 778 | 3.086.111 | 61,71 % |

Evidencias locales: `reports/powerbi_v1/validacion_informe.json`, `validacion_esquemas_pbir.json` y `observaciones_power_bi.json`. La observación registrada corresponde a los casos inspeccionados; no sustituye nuevas comprobaciones después de cambios manuales ni acredita validación en Power BI Service.

## Interpretación y límites

El 63,15 % representa la tasa de ganancia entre 6.711 oportunidades cerradas. Las 2.089 abiertas permanecen en el resumen y constituyen un universo distinto del análisis de cierres. Las tasas sin denominador son no aplicables.

GTX Pro concentra el 35,09 % del valor ganado. Los rankings por producto y oficina describen contribución agregada y no controlan metas, exposición, tamaño del equipo o complejidad de la cartera; no permiten una atribución causal del desempeño.

El segundo trimestre registra el mayor valor ganado observado: 3.086.111 unidades. La cobertura del primer trimestre comienza en marzo. Las comparaciones no se presentan como crecimiento homogéneo y los meses sin registros no acreditan ausencia de actividad comercial.

El segmentador sectorial puede mostrar valores sin identificar para oportunidades cuya cuenta no está registrada. Ese grupo se conserva sin imputarle un sector ficticio.

## Reproducibilidad y control de versiones

Los archivos de caché y configuración local `.pbi` están excluidos de Git. El proyecto PBIP y sus definiciones de informe y modelo constituyen la fuente editable; el PBIX es el artefacto de presentación generado por Power BI Desktop. La copia previa al diseño se conserva únicamente en `.local`.

El tema y la planificación inicial se generaron con el plugin Power BI Desktop. Sus resultados se complementaron con validación de los esquemas oficiales, conciliación independiente y revisión nativa del informe. No se declara certificación normativa.

## Presentación estática

La [exportación PDF](../reports/presentacion/P1_Control_Comercial_B2B.pdf) procede de Power BI Desktop y contiene las dos páginas sin filtros de usuario activos. Las vistas [Resumen comercial](imagenes/01_resumen_comercial.png) y [Cierres y evolución](imagenes/02_cierres_evolucion.png) se renderizaron desde ese PDF; no son gráficos reconstruidos. El manifiesto de presentación registra sus huellas junto al PBIX de origen.
