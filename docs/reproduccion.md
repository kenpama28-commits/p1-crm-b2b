# Reproducción local y contrato de ejecución

## Entorno de referencia

- Windows; Python 3.14.2 y dependencias exactas en `requirements.lock.txt`.
- PostgreSQL 18 para notebooks 06–08. El script de infraestructura usa ejecutables Windows; no constituye una implementación multiplataforma.
- VS Code con soporte Jupyter u otro cliente conectado al kernel del entorno.
- Power BI Desktop para PBIX/PBIP. La compatibilidad de PBIR depende de la versión de Desktop instalada.

## Entorno Python

Copia local del repositorio público:

```powershell
git clone https://github.com/kenpama28-commits/p1-crm-b2b.git
cd p1-crm-b2b
```

Comandos desde la raíz de esa copia:

```powershell
py -3.14 -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.lock.txt
.\.venv\Scripts\python.exe -m ipykernel install --user --name p1-crm-b2b --display-name "Python (p1-crm-b2b)"
```

El kernel seleccionado para los notebooks debe corresponder a `.venv`. No se requiere una URL de servidor externo para una ejecución local en VS Code.

Alternativa con uv:

```powershell
uv venv --python 3.14.2 .venv
uv pip sync --python .venv\Scripts\python.exe requirements.lock.txt
```

## Orden y efectos

| Notebook | Entrada | Efecto principal |
|---|---|---|
| 01 | `data/raw` | Perfilado en memoria |
| 02 | Originales y diccionario | Validación de estructura, claves y ausencias por etapa |
| 03 | Originales | Validación de tipos, fechas y referencias |
| 04 | Originales | Ensayo en memoria de reglas R01/R02 |
| 05 | Originales | Genera/revalida la capa CSV depurada y sus evidencias |
| 06 | Capa depurada | Inicializa la instancia privada y carga `crm_p1` transaccionalmente |
| 07 | Snapshot PostgreSQL del 06 | Ejecuta ocho consultas de solo lectura y exporta resultados |
| 08 | Snapshot y evidencias 06–07 | Crea/recrea seis vistas `bi_p1` y exporta la capa dimensional |
| 09 | Archivos dimensionales, SQL exportado y PBIR/TMDL | Recalcula controles del informe y contrasta la observación registrada |

Cada notebook se ejecuta desde su primera celda en un kernel nuevo. No necesita variables de otro notebook; los pasos 06–09 sí dependen de los archivos o la base generados previamente. Los resultados exportados se incluyen para permitir revisión sin ejecutar PostgreSQL.

La versión `crm_b2b_v1` bloquea diferencias de contenido inesperadas. No se deben sustituir los CSV originales para forzar la regeneración de una versión existente. La configuración de Git conserva los bytes de CSV y manifiestos para evitar diferencias de SHA-256 por conversión de fin de línea.

## PostgreSQL aislado

El script presupone los binarios en `C:/Program Files/PostgreSQL/18/bin`. Para otra ubicación, la variable se configura en el mismo proceso que inicia el kernel:

```powershell
$env:P1_PG_BIN = 'D:/PostgreSQL/18/bin'
.\.venv\Scripts\python.exe scripts/postgres_p1.py start
```

Servidor: `127.0.0.1`, puerto `55433`, base `p1_crm_b2b`. Se crean roles propios y contraseñas aleatorias en `.local/postgres_config.json`; el directorio no se versiona. El script no instala un servicio de Windows ni requiere usar otra base existente.

El notebook 06 reemplaza el snapshot de la instancia privada después de validar la identidad del esquema. Si el puerto está ocupado o aparecen objetos ajenos, la ejecución se bloquea. El notebook 07 usa `p1_lectura`; 08 utiliza el propietario para las vistas y el lector para su consulta.

```powershell
.\.venv\Scripts\python.exe scripts/postgres_p1.py status
.\.venv\Scripts\python.exe scripts/postgres_p1.py stop
```

`stop` conserva los datos. La publicación del repositorio no incluye configuración privada ni archivos del servidor.

## Power BI

- **Revisión sin actualizar:** abrir `reports/P1_Control_Comercial_B2B.pbix`; contiene el snapshot importado y dos páginas.
- **Revisión de código:** abrir las definiciones PBIR/TMDL de `powerbi`. La carpeta `.pbi` se genera localmente y está excluida de Git.
- **Reconstrucción desde PBIP:** ejecutar 05–08, abrir `powerbi/P1_Control_Comercial_B2B.pbip`, configurar la conexión PostgreSQL con el rol local `p1_lectura` y actualizar. La copia pública no incluye caché ni credenciales.

La exportación PDF y las imágenes de presentación son vistas estáticas del estado sin filtros. Las referencias «sin filtros» dentro del tablero describen el total y no cambian al segmentar.

## Límites de la verificación de portabilidad

La evidencia en `reports/repositorio_v1` identifica qué notebooks se probaron en una copia sin `.local`, `.venv` ni `.pbi`. Una prueba sobre archivos no acredita que PostgreSQL o Power BI estén instalados en otra máquina. Las observaciones de Desktop son registros de casos inspeccionados, no una automatización de renderizado al ejecutar el notebook 09.
