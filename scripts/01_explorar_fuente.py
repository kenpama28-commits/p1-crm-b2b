from pathlib import Path
import pandas as pd

raiz = Path(__file__).resolve().parents[1]
carpeta = raiz / "data" / "raw"

for archivo in sorted(carpeta.glob("*.csv")):
    tabla = pd.read_csv(
        archivo,
        dtype="string",
        keep_default_na=False,
    )

    print(f"\nARCHIVO: {archivo.name}")
    print(f"Filas: {len(tabla)}")
    print(f"Columnas: {len(tabla.columns)}")
    print("Nombres:", list(tabla.columns))
    print("Filas completamente duplicadas:", tabla.duplicated().sum())

    print("\nVacíos por columna:")
    vacios = tabla.apply(
        lambda columna: columna.str.strip().eq("").sum()
    )
    print(vacios.to_string())

    print("\nPrimeras tres filas:")
    print(tabla.head(3).to_string(index=False))