# Fuente, atribución y naturaleza de los datos

## Procedencia

**CRM Sales Opportunities**, distribuido por [Maven Analytics](https://mavenanalytics.io/data-playground/crm-sales-opportunities). La ficha declara origen en **data.world**, licencia **Public Domain** y una empresa ficticia de hardware informático. La atribución reproduce la declaración del distribuidor; no atribuye a Maven la autoría de esta implementación.

Los cinco CSV de `data/raw` constituyen la copia examinada: `accounts.csv`, `products.csv`, `sales_teams.csv`, `sales_pipeline.csv` y `data_dictionary.csv`. Sus SHA-256 se registran en [hashes_originales.csv](hashes_originales.csv). Los volúmenes se verifican directamente sobre los archivos, no se infieren de los contadores del sitio web.

## Transformaciones y derivados

Las normalizaciones R01/R02 pertenecen a esta implementación y se documentan en [capa depurada](capa_depurada.md). Las dimensiones de fecha y el miembro «Sin cuenta identificada» son construcciones técnicas documentadas; no representan cuentas empresariales o fechas comerciales inventadas.

No se generaron facturas, tickets, metas, comisiones ni identificadores empresariales sintéticos. Los nombres comerciales y de asesores forman parte de una base declarada ficticia por la fuente.

## Unidades y cobertura

`accounts.revenue` se documenta en millones de USD. El diccionario no confirma expresamente moneda para `close_value` y `sales_price`; esa unidad no se propaga desde otra tabla. No se convierte el conjunto a COP.

La fuente contiene comienzos observados entre 20-oct-2016 y 27-dic-2017, y cierres entre 1-mar-2017 y 31-dic-2017. El estado del snapshot no equivale al historial de cambios de una oportunidad.

## Código y archivos de terceros

La declaración Public Domain se refiere al dataset según su distribuidor. No constituye una licencia de software para el código original de este repositorio, al que aún no se ha asignado una licencia expresa.

El tema base compartido de Power BI se conserva como recurso generado por Desktop para reproducir la presentación. El tema personalizado, las consultas, los notebooks, los controles y las definiciones de modelo forman parte de la entrega del proyecto. La publicación no incluye los archivos privados de caché o autenticación de Power BI.
