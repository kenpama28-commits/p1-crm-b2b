# Modelo relacional P1 · Versión 1

## Entidades

| Tabla | Clave primaria | Grano |
|---|---|---|
| crm_p1.accounts | account | Una cuenta |
| crm_p1.products | product | Un producto |
| crm_p1.sales_teams | sales_agent | Un asesor |
| crm_p1.opportunities | opportunity_id | Una oportunidad |
| crm_p1.source_fields | table_name, field_name | Un campo de origen |
| crm_p1.load_registry | delivery_id | Una entrega cargada |

```mermaid
erDiagram
    accounts o|--o{ opportunities : account
    products ||--o{ opportunities : product
    sales_teams ||--o{ opportunities : sales_agent
    accounts o|--o{ accounts : subsidiary_of
```

Las claves naturales de los maestros se validaron en el snapshot de origen. Los nombres no garantizan estabilidad en una integración multifuente; esa fase requeriría identificadores técnicos y correspondencias versionadas. Gerente y oficina permanecen como atributos del maestro de asesores.

## Contrato técnico

DDL: `sql/01_modelo_relacional.sql`. Tipos DATE, BIGINT, SMALLINT y NUMERIC(20,2); claves textuales. PK, FK, NOT NULL y CHECK controlan integridad, dominios, etapas y cronología. La precisión se verifica antes de cargar, sin aceptar redondeo implícito. El diccionario source_fields conserva definiciones de la fuente, no sustituye el contrato técnico del DDL.

La cuenta admite NULL en abiertas y es obligatoria en Won/Lost. Engaging y cerradas requieren engage_date. Cerradas requieren close_date y close_value. Los ceros informados se conservan; vacíos opcionales pasan a NULL. La política definitiva de cuenta en abiertas permanece pendiente.

subsidiary_of tiene FK diferida y rechazo de autorreferencia directa; no se detectan ciclos de varias cuentas. accounts.revenue está expresado en millones de USD; la moneda de cierre y precio continúa sin confirmación expresa.

## Estrategia de carga

Notebook: `notebooks/06_modelo_relacional_y_carga_postgresql.ipynb`. Carga de la entrega crm_b2b_v1, validada mediante hashes. El esquema crm_p1 tiene marca de identidad y versión, inventario controlado y bloqueo de cargas concurrentes. El reemplazo del snapshot y la validación completa se ejecutan en la misma transacción antes de commit.

Una entrega se registra una sola vez en load_registry. Repetir la carga sustituye los datos del snapshot sin acumular registros comerciales. Los cambios de estructura requieren migración; CREATE TABLE IF NOT EXISTS no actualiza contratos existentes.

## Validación observada

| Entidad | Filas conciliadas |
|---|---:|
| Cuentas | 85 |
| Productos | 7 |
| Asesores | 35 |
| Oportunidades | 8.800 |
| Definiciones de origen | 21 |

La comparación completa de filas y columnas tipadas coincide con los CSV. Dos cargas produjeron la misma huella de snapshot y un único registro de entrega. Total Won: 10.005.534 unidades de la fuente, sin diferencias.

Las ausencias originales de cuenta, inicio, cierre y valor se preservaron como 1.425, 500, 2.089 y 2.089 NULL respectivamente. Cero referencias informadas huérfanas de cuenta, producto o asesor.

Las pruebas negativas verificaron rechazo de PK duplicada, producto inexistente, cronología inválida, importe negativo y matriz inexistente en FK diferida. La prueba de rollback preservó el snapshot tras un reemplazo fallido. El rol de consulta lee oportunidades sin privilegio INSERT.

Evidencia: `reports/postgresql_v1/validacion_carga.json`. Las pruebas sintéticas se revirtieron y no forman parte de las tablas comerciales.

## Infraestructura y reproducción

PostgreSQL 18, instancia exclusiva local, servidor 127.0.0.1:55433 y base p1_crm_b2b. Propietario p1_owner; lector p1_lectura. `scripts/postgres_p1.py` admite start, stop y status; P1_PG_BIN parametriza el directorio de binarios. La inicialización no instala un servicio Windows ni reutiliza bases de otros proyectos.

Credenciales y archivos del servidor se almacenan en .local, excluido de Git. La entrega pública incluye notebook, DDL y reporte; no incluye secretos ni el directorio del servidor. El notebook usa el entorno .venv con pandas, psycopg e ipykernel y se ejecuta desde un kernel nuevo.

## Estado y límites

El modelo relacional está implementado para la capa normalizada. Esta capa es relacional. La capa dimensional implementada por separado se documenta en `docs/modelo_dimensional_power_bi.md`; no se incorporan facturas, comisiones o tickets. Los manifiestos de versiones previas conservan el estado y alcance de su propia entrega; la evidencia SQL se registra por separado. Las conclusiones se limitan a la empresa ficticia y a los controles ejecutados.
