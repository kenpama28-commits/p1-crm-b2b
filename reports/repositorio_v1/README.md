# Revisión de la entrega pública

- [Portabilidad de notebooks](portabilidad_notebooks.json): seis notebooks ejecutados en kernels nuevos, desde una copia formada por archivos públicos. Se excluyeron `.local`, `.venv` y `.pbi`; el intérprete utilizado pertenece al entorno existente.
- [Revisión de publicación](revision_publicacion.json): enlaces locales, sintaxis de notebooks, resultados guardados, integridad de archivos, consistencia del PDF y exclusión de rutas privadas.
- [Presentación exportada](../presentacion/manifest.json): huellas del PBIX de origen, PDF nativo y las dos imágenes renderizadas.

La revisión no instala herramientas en otra máquina, no recrea PostgreSQL y no publica contenido en GitHub. La comprobación de secretos busca coincidencias exactas con las credenciales locales conocidas, incluidos los miembros descomprimidos del PBIX; no es una auditoría exhaustiva de seguridad.

El primer registro del hash SQL compara texto normalizado, de acuerdo con el notebook 07. Los CSV originales y procesados se verifican por sus bytes. No se modificaron archivos SQL ni datos para resolver diferencias de codificación.

El proyecto conserva una copia local anterior a la preparación en `.local/antes_github`, excluida del paquete público. No se ha elegido una licencia expresa para el código original ni se ha creado una release remota.
