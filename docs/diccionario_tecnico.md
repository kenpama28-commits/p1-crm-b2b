# Diccionario técnico del modelo comercial

El [catálogo completo CSV](diccionario_tecnico.csv) describe todos los campos de las seis vistas dimensionales: tipo del modelo Power BI, función, origen, descripción, unidad y vacíos observados. Los conteos describen el snapshot y no sustituyen reglas de obligatoriedad.

## Grano y claves

| Objeto | Filas | Grano y clave |
|---|---:|---|
| `crm_p1.accounts` | 85 | Cuenta; PK `account` |
| `crm_p1.products` | 7 | Producto; PK `product` |
| `crm_p1.sales_teams` | 35 | Asesor; PK `sales_agent` |
| `crm_p1.opportunities` | 8.800 | Oportunidad; PK `opportunity_id` |
| `crm_p1.source_fields` | 21 | Campo fuente; PK compuesta `table_name, field_name` |
| `crm_p1.load_registry` | 1 | Entrega; PK `delivery_id` |
| `bi_p1.dim_cuenta` | 86 | Cuenta, incluido un miembro técnico; `cuenta_key` |
| `bi_p1.dim_producto` | 7 | Producto; `producto_key` |
| `bi_p1.dim_asesor` | 35 | Asesor; `asesor_key` |
| `bi_p1.dim_fecha_inicio` | 731 | Día de 2016–2017; `fecha_key` |
| `bi_p1.dim_fecha_cierre` | 731 | Día de 2016–2017; `fecha_key`, rol separado |
| `bi_p1.fact_oportunidades` | 8.800 | Oportunidad; `oportunidad_id` |

## Contrato relacional

El [DDL](../sql/01_modelo_relacional.sql) es la referencia de tipos y restricciones ejecutables. Importes: `NUMERIC(20,2)`; fechas: `DATE`; empleados: `BIGINT`; año de fundación: `SMALLINT`; identificadores comerciales: texto. `source_fields` conserva las descripciones originales; `load_registry` incorpora versión y manifiesto JSONB.

- Toda oportunidad exige identificador, asesor, producto y una etapa entre Prospecting, Engaging, Won y Lost.
- Engaging, Won y Lost requieren fecha de inicio. Won y Lost requieren cuenta, fecha de cierre y valor informado.
- Los importes no pueden ser negativos y el precio sugerido debe ser positivo. El cierre informado no puede preceder al inicio informado.
- Las cuentas de abiertas pueden ser NULL. La obligatoriedad definitiva de identificación en esas etapas no se infiere de la ausencia observada.
- Las referencias informadas de cuenta, producto y asesor deben existir en los maestros. La relación de matriz es diferida y evita autorreferencia directa; no detecta todos los ciclos entre varias cuentas.

## Contrato dimensional y presentación

El [DDL de vistas](../sql/03_modelo_dimensional.sql) fija la correspondencia entre origen y nombres analíticos. La cuenta desconocida utiliza `__CUENTA_NO_IDENTIFICADA__`; sus atributos empresariales son NULL y `cuenta_identificada` es falso. No se inventa una empresa ni se modifica la ausencia en el modelo relacional.

Las claves temporales son enteros YYYYMMDD. En Power BI, las fechas se representan como `dateTime` con semántica de fecha sin hora. Los calendarios mantienen roles separados; el filtro de cierre excluye abiertas sin fecha. Las claves y los atributos numéricos de dimensión no se suman de forma predeterminada.

`valor_cierre` y `precio_referencia` son decimales de fuente; en la copia Power BI se representan como número decimal (`double`) y las medidas se muestran a dos decimales. El control exacto de importes se realiza en PostgreSQL/Decimal y mediante conciliación; no se afirma equivalencia general de `double` con `NUMERIC(20,2)` para cualquier magnitud.

## Metadatos de origen

El [diccionario original](../data/raw/data_dictionary.csv) contiene 21 descripciones. La unidad «millones de USD» corresponde únicamente a ingresos anuales de cuenta. La moneda de precios y cierres no está confirmada expresamente.
