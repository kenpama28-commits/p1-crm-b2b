# Índice de resultados y evidencias

## Presentación

- [Tablero interactivo PBIX](P1_Control_Comercial_B2B.pbix).
- [Exportación estática PDF](presentacion/P1_Control_Comercial_B2B.pdf).
- [Resumen comercial en imagen](../docs/imagenes/01_resumen_comercial.png) y [cierres y evolución](../docs/imagenes/02_cierres_evolucion.png).
- [Fuente editable PBIP](../powerbi/P1_Control_Comercial_B2B.pbip).

## Resultados comerciales

| Archivo | Contenido |
|---|---|
| [Informe comercial](comercial_v1/informe_comercial.md) | Interpretación, concentración y límites |
| [Resumen](comercial_v1/resumen.csv) | Totales, tasas, ausencias y cobertura |
| [Etapas](comercial_v1/etapas.csv) | Composición por estado |
| [Productos](comercial_v1/productos.csv) | Valor, volumen, tasas y ranking |
| [Asesores](comercial_v1/asesores.csv) | Maestro completo, incluidos casos sin oportunidades |
| [Oficinas](comercial_v1/oficinas.csv) | Agregación por oficina del asesor |
| [Trimestres](comercial_v1/cierres_trimestrales.csv) | Cierres por trimestre y cobertura |
| [Sectores](comercial_v1/sectores.csv) | Atribución por cuenta y grupo no identificado |
| [Ciclo de cierre](comercial_v1/ciclo_cierre.csv) | Duración de casos cerrados con fechas válidas |

## Trazabilidad y controles

| Carpeta | Tipo de evidencia | Alcance |
|---|---|---|
| [crm_b2b_v1](crm_b2b_v1/) | Cálculo y ejecución | R01/R02, 1.492 cambios, 55 controles y manifiesto de la capa depurada |
| [postgresql_v1](postgresql_v1/) | Ejecución sobre PostgreSQL local | Conciliación completa, restricciones, repetición y rollback |
| [comercial_v1](comercial_v1/) | SQL y conciliación independiente | Ocho consultas y 466 verificaciones |
| [dimensional_v1](dimensional_v1/) | Ejecución y contrato de vistas | 286 controles de claves, relaciones, calendario e importes |
| [powerbi_v1](powerbi_v1/) | Estructura y observación local | 260 controles, 35 archivos PBIR conformes y cinco casos observados en Desktop |
| [repositorio_v1](repositorio_v1/) | Revisión del paquete público | Enlaces, integridad, portabilidad y exclusiones del repositorio |

`observaciones_power_bi.json` registra inspecciones nativas, no pruebas automáticas de toda interacción posible. La conformidad con un esquema JSON no garantiza por sí sola corrección comercial ni legibilidad.

Las evidencias versionadas describen el estado de su propia capa. Una referencia histórica a un componente pendiente dentro de un manifiesto previo no redefine el alcance final de la entrega. El [README principal](../README.md) y el [alcance actual](../01_proyecto_crm_b2b.md) describen la implementación vigente.

Las tasas sin denominador se conservan como no aplicables. Los importes mantienen las unidades de la fuente y las comparaciones temporales respetan la cobertura observada.
