# Modelo dimensional para Power BI · Versión 1

## Estado y alcance

Seis vistas de bi_p1 implementadas y validadas sobre crm_p1. Notebook: `notebooks/08_modelo_dimensional_power_bi.ipynb`. DDL: `sql/03_modelo_dimensional.sql`. CSV: `data/processed/modelo_dimensional_v1`. Evidencias: `reports/dimensional_v1`.

El modelo fuente y su contrato de consumo están implementados. El modelo semántico incorpora las cinco relaciones comerciales y temporales previstas y nueve medidas DAX. El diseño y la validación de la presentación se documentan en `docs/informe_power_bi.md` y en el notebook `09_validacion_informe_power_bi.ipynb`. Las vistas son una proyección del snapshot actual, sin historificación de dimensiones.

## Grano, tablas y relaciones

| Tabla | Filas | Clave | Tipo de clave |
|---|---:|---|---|
| fact_oportunidades | 8.800 | oportunidad_id | Texto |
| dim_cuenta | 86 | cuenta_key | Texto |
| dim_producto | 7 | producto_key | Texto |
| dim_asesor | 35 | asesor_key | Texto |
| dim_fecha_inicio | 731 | fecha_key | Entero |
| dim_fecha_cierre | 731 | fecha_key | Entero |

```mermaid
erDiagram
    dim_cuenta ||--o{ fact_oportunidades : cuenta_key
    dim_producto ||--o{ fact_oportunidades : producto_key
    dim_asesor ||--o{ fact_oportunidades : asesor_key
    dim_fecha_inicio o|--o{ fact_oportunidades : fecha_inicio_key
    dim_fecha_cierre o|--o{ fact_oportunidades : fecha_cierre_key
```

Contrato: cinco relaciones activas 1:* con dirección única desde dimensión hacia hecho. Los roles de inicio y cierre se mantienen separados, sin relaciones entre dimensiones ni filtros bidireccionales.

Las claves comerciales permanecen textuales para el snapshot validado. Su estabilidad ante nombres modificados o nuevas fuentes no está garantizada. oportunidad_id conserva una fila por oportunidad y no se usa como medida agregable.

## Cuenta desconocida

El miembro __CUENTA_NO_IDENTIFICADA__ identifica ausencia de cuenta, con etiqueta Sin cuenta identificada y cuenta_identificada=false. Sus atributos empresariales son NULL. Las 85 cuentas de origen y sus claves se conservan; 1.425 oportunidades se relacionan con el miembro técnico.

La clave reservada se comprueba contra el maestro para evitar colisiones. No se inventa una empresa ni se modifica la cuenta NULL del modelo relacional. La clasificación sectorial puede mostrar un grupo de ausencia y el total conserva todas las oportunidades.

## Calendarios y filtros

Los calendarios cubren 1-ene-2016 a 31-dic-2017, con 731 días únicos, continuos y no nulos por rol. La fecha_key representa AAAAMMDD. Las claves desconocidas en el hecho permanecen NULL: 500 para inicio y 2.089 para cierre. No se añade una fecha ficticia a las dimensiones.

Cada rol usa su columna fecha de tipo Date como calendario explícito. Claves, año, trimestre, mes y día requieren número entero. mes_nombre se ordena por mes; anio_mes por anio_mes_key. La configuración propuesta evita calendarios automáticos adicionales.

Un filtro por inicio excluye registros sin inicio; un filtro por cierre excluye abiertas sin fecha de cierre. Aplicar ambos filtra la intersección de periodos. Una página de pipeline que necesite abiertas no debe imponer un cierre obligatorio. Los indicadores de cierre deben utilizar el rol de cierre.

Los días sin registros en el calendario no acreditan ausencia de actividad comercial. La cobertura incompleta del primer trimestre de cierres, documentada en el notebook 07, sigue aplicando.

## Contrato de consumo en Power BI

Origen preferido: seis vistas bi_p1 de PostgreSQL, conexión 127.0.0.1:55433, base p1_crm_b2b, rol p1_lectura, modo Importar. La alternativa CSV contiene las mismas tablas y su manifiesto; no almacena tipos ni relaciones nativas.

Tipos: claves comerciales e identificadores como texto; claves de fecha como entero nullable en el hecho; fechas como Date; indicadores booleanos como True/False; valor_cierre y atributos monetarios como decimal fijo, sin símbolo de moneda no confirmada. Los importes reales de esta copia caben en esa representación; no se generaliza la precisión del tipo Power BI a todo NUMERIC(20,2).

Los identificadores, precio_referencia, año_fundacion y atributos numéricos de dimensión requieren agregación predeterminada No resumir. ingreso_anual_cuenta_millones_usd es un atributo de la cuenta, no ingreso ganado por el vendedor. Las cinco relaciones deben establecerse explícitamente; la detección automática no forma parte de la validación ejecutada.

## Medidas comerciales

Definiciones implementadas en el modelo semántico local. Los resultados de las páginas se contrastaron con el snapshot dimensional y con los indicadores relacionales. Las expresiones respetan el filtro de etapa mediante KEEPFILTERS; seleccionar una sola etapa modifica el universo de la tasa.

```dax
Oportunidades = COALESCE(COUNTROWS(fact_oportunidades), 0)
```

```dax
Ganadas = CALCULATE([Oportunidades], KEEPFILTERS(fact_oportunidades[etapa] = "Won"))
```

```dax
Perdidas = CALCULATE([Oportunidades], KEEPFILTERS(fact_oportunidades[etapa] = "Lost"))
```

```dax
Cerradas = [Ganadas] + [Perdidas]
```

```dax
Valor Ganado = COALESCE(
    CALCULATE(SUM(fact_oportunidades[valor_cierre]), KEEPFILTERS(fact_oportunidades[etapa] = "Won")),
    0
)
```

```dax
Tasa Ganancia Cerradas = DIVIDE([Ganadas], [Cerradas])
```

```dax
Valor Medio Ganado = DIVIDE([Valor Ganado], [Ganadas])
```

La tasa se formatea como porcentaje sin multiplicarla por 100 en DAX. DIVIDE conserva BLANK cuando el denominador es cero. Valor Ganado presenta cero cuando no hay casos Won en el contexto; esto no modifica ni imputa valores NULL del hecho. El valor medio permanece no aplicable sin ganadas.

## Validación ejecutada

286 controles satisfactorios: claves, referencias, miembro técnico, calendarios, grano, conservación de atributos e importes, equivalencia de vistas recreadas, contexto de filtros y conciliación con los indicadores del notebook 07.

Se conservan 8.800 oportunidades, valor ganado de 10.005.534 unidades de la fuente y tasa entre cerradas del 63,15%. Las segmentaciones por producto, asesor, oficina, sector y trimestre coinciden. El origen relacional, datos de entrada y notebooks anteriores permanecen intactos.

## Referencias de diseño

La separación de hechos y dimensiones sigue la [guía de esquema estrella de Microsoft](https://learn.microsoft.com/en-us/power-bi/guidance/star-schema). Los dos roles temporales con relaciones activas separadas se apoyan en la [guía de relaciones activas e inactivas](https://learn.microsoft.com/en-us/power-bi/guidance/relationships-active-inactive). La cobertura de años completos y continuidad se contrasta con los [requisitos de tablas de fecha](https://learn.microsoft.com/en-us/power-bi/guidance/model-date-tables). Las decisiones concretas, claves y controles son propios de P1.
