# El simpático no vive en la varianza

Revisión crítica sobre la interpretación simpática de la variabilidad de la frecuencia cardíaca medida en reposo, con todo el material para reproducirla.

**Tesis.** En reposo la influencia simpática sobre el intervalo RR reside en el primer momento de la serie —su nivel— y no en el segundo —su dispersión—. Como todo índice de HRV es invariante a la locación, el error no es de interpretación de bandas sino de especificación del modelo.

## Requisitos

- R ≥ 4.3
- Quarto ≥ 1.4
- Paquetes R: `data.table`, `ggplot2`, `ragg`, `here`, `knitr`. Opcional: `metafor`.

```r
install.packages(c("data.table", "ggplot2", "ragg", "here", "knitr"))
```

## Reproducir

```bash
quarto render          # HTML y PDF en _output/
quarto preview         # vista en vivo mientras se edita
scripts/render.sh      # render completo más verificación de datos
```

El primer render tarda; a partir del segundo, `freeze: auto` reutiliza los resultados de los chunks que no cambiaron.

## Estructura

```
.
├── _quarto.yml              Configuración del libro y formatos de salida
├── index.qmd                Portada y reglas del proyecto
├── manuscript/              Una sección del artículo por archivo
├── analysis/                Las dos síntesis cuantitativas, con el código visible
├── R/                       Módulos: setup, carga, tamaños de efecto, figuras
├── data/raw/                Tablas de extracción. Solo lectura
├── data/derived/            Salidas calculadas. Regenerables
├── search/                  Protocolo, consultas literales, bitácora
├── bib/references.bib       Bibliografía con marcador de verificación
├── figures/                 Figuras generadas. No se versionan
└── scripts/                 Utilidades de render y verificación
```

## Reglas que sostienen la reproducibilidad

1. **`data/raw/` es de solo lectura.** Ningún script escribe ahí. Una corrección se hace editando el CSV a mano, con la fuente en `source_location`.
2. **Ninguna cifra se lee de una figura.** Un estudio con valores solo en gráficos va a `unretrieved_studies.csv`.
3. **Los porcentajes se calculan en el código**, nunca se copian de un artículo que no los enuncia.
4. **Las banderas son columnas, no filtros.** Una fila problemática se marca y se conserva.
5. **Ningún estimador combinado sin cinco estudios independientes.** Umbral fijado en el protocolo antes de buscar.

## Para coautores

Trabajo por ramas, una por sección o por tarea:

```bash
git checkout -b seccion/discusion
# editar manuscript/10-discussion.qmd
quarto render manuscript/10-discussion.qmd
git commit -am "Discusión: confrontar Castiglioni 2025"
```

Antes de abrir un pull request, correr `scripts/check-data.R`: valida que cada fila de extracción tenga fuente y DOI, y que no haya claves de cita rotas.

Si corriges una cifra de una tabla de extracción, indícalo en el mensaje del commit con el DOI y la tabla del artículo original. Esa trazabilidad es el activo del proyecto.

## Estado

Borrador de trabajo. Lo que falta antes de someter está en `data/raw/unretrieved_studies.csv`, ordenado por prioridad: los cuatro primeros pueden cambiar conclusiones.

## Licencia

Texto y datos bajo CC BY 4.0. Código bajo MIT.
