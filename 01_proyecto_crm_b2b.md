# P1 · Control comercial B2B

## Alcance implementado

Análisis reproducible de oportunidades comerciales de una empresa ficticia, desde la fuente CSV hasta PostgreSQL y Power BI. La entrega incluye nueve notebooks ejecutados, reglas de normalización trazables, modelo relacional, consultas comerciales, modelo dimensional y dos páginas de presentación.

| Componente | Entregable |
|---|---|
| Perfilado y calidad | Notebooks 01–04 |
| Depuración R01/R02 | Notebook 05; `data/processed/crm_b2b_v1` |
| Carga e integridad relacional | Notebook 06; `sql/01_modelo_relacional.sql` |
| Indicadores comerciales SQL | Notebook 07; `sql/02_indicadores_comerciales.sql` |
| Modelo dimensional | Notebook 08; `sql/03_modelo_dimensional.sql` |
| Tablero y validación | PBIX, PBIP y notebook 09 |
| Presentación del repositorio | `README.md`; índice `reports/README.md` |

## Fuente y población

CRM Sales Opportunities, distribuido por Maven Analytics, con origen indicado en data.world. La fuente representa una empresa ficticia. El snapshot examinado contiene 8.800 oportunidades, 85 cuentas, siete productos y 35 asesores. El diccionario fuente tiene 21 definiciones.

Inicio observado: 20-oct-2016 a 27-dic-2017. Cierre observado: 1-mar-2017 a 31-dic-2017. La moneda comercial de cierre y precio no está confirmada; `accounts.revenue` se expresa en millones de USD.

## Decisiones y límites

Se normalizan 1.480 valores de producto y 12 sectores de cuenta. Se mantienen las ausencias y los registros originales. Los resultados son descriptivos del snapshot: no representan facturación, recaudo, rentabilidad ni productividad ajustada.

Facturación, comisiones, tickets, ANS, VBA y Access no forman parte de la implementación de esta entrega. La base no fue localizada a Colombia ni se añadieron identificadores empresariales o importes sintéticos.

La descripción completa y la navegación de resultados se mantienen en el [README](README.md). La procedencia se documenta en [fuente y atribución](docs/fuente_y_atribucion.md).
