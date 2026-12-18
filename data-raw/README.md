# Tablas de extracción

`data-raw/` es la capa de solo lectura. Ningún script escribe en ella. Cada cifra es trazable a una tabla o sección de un artículo mediante la columna `source_location` y el `doi`.

`search/` guarda cómo se obtuvieron esas filas: el protocolo de búsqueda, las consultas y el registro de lo que se corrió y cuándo.

## blockade_extraction.csv

Una fila por comparación pre/post dentro de un estudio.

| Columna | Qué contiene |
| --- | --- |
| `study_id` | Clave única: estudio, banda e intervención |
| `author`, `year`, `n`, `species`, `posture` | Identificación y diseño |
| `stratum` | `pharmacological`, `surgical_denervation` o `denervated_then_blocked`. Solo el primero entra en la síntesis principal |
| `intervention` | `muscarinic`, `beta`, `double`, `ganglionic`, `bilateral_vagotomy`, `ganglionated_plexi_ablation`, `placebo`, `central_sympatholytic` (clonidina: reduce la descarga simpática aguas arriba en lugar de bloquear el efector, así que no es un bloqueo comparable y se describe aparte) |
| `drug_dose` | Fármaco y dosis tal como los reporta el artículo |
| `outcome`, `band`, `units` | Desenlace, banda espectral y unidades. `undeclared` donde el artículo no las da. `ln_ms2` marca potencia publicada como logaritmo natural de la varianza |
| `scale` | Escala en la que están `mean_*` y `disp_*`: `identity` (la cifra es la potencia) o `log` (la cifra ya es su logaritmo). Decide cómo se calcula el tamaño de efecto; ver `R/02-effect-sizes.R` |
| `center` | Estadístico de centro que publica el artículo: `mean` o `median`. Una fila con `median` conserva la razón como descripción, pero queda fuera de toda estimación agrupada y marcada como `delta_unreliable`, porque el método delta necesita una desviación estándar alrededor de una media |
| `mean_pre`, `mean_post` | Centro publicado antes y después del bloqueo, del tipo que declare `center` |
| `disp_pre`, `disp_post`, `disp_type` | Dispersión y su tipo: `SD`, `SEM`, `SE_median`, `IQR` o `undeclared`. El código homogeneiza a DE con `sd = sem * sqrt(n)`; los demás quedan en `NA`, de modo que esas filas no aportan varianza. Con `IQR` la cifra guardada es el ancho del rango intercuartil, Q3 menos Q1 |
| `source_location` | Tabla o sección exacta del artículo |
| `flag` | Advertencias separadas por `;`: dispersión cero, unidades no declaradas, bloqueo incompleto, grupo control no pareado, cifra leída solo de la capa de texto del PDF |

## correlations_extraction.csv

Una fila por correlación reportada. Las filas sin coeficiente se conservan con `r_reported = FALSE` y nunca se imputan.

| Columna | Qué contiene |
| --- | --- |
| `reference_class` | `sympathetic_direct` o `baroreflex`. Define los dos grupos de la comparación |
| `reference_measure` | La medida concreta: MSNA, spillover, PET, MIBG, pendiente barorrefleja |
| `meets_rest_criterion` | `TRUE`, `FALSE` o `UNCLEAR`. Las filas `FALSE` se excluyen de la síntesis y se reportan aparte |
| `cluster_id` | Agrupa filas no independientes: misma muestra, mismo laboratorio o cohortes solapadas |

## sa_node_kinetics.csv

| Columna | Qué contiene |
| --- | --- |
| `verified_in` | Fuente donde se leyó la cifra |
| `primary_source_attributed` | Fuente a la que esa fuente la atribuye |
| `verification_status` | `primary` o `secondary`. Las cifras de corte del filtro son `secondary`: el artículo original no fue accesible |

## prevalence_counts.csv y prevalence_examples.csv

Conteos brutos de resultados de búsqueda con la consulta literal y la fecha, y los artículos verificados con DOI comprobado en la página del artículo. Los conteos **no** son registros cribados.

## risk_of_bias.csv

Cinco dominios preespecificados, elegidos porque pueden invertir la conclusión: control respiratorio, control postural, aleatorización del orden del bloqueo, verificación de la completitud y reporte selectivo de bandas.

## unretrieved_studies.csv

Estudios que cumplen criterios pero cuyos datos no se pudieron obtener, con la razón del bloqueo y la prioridad. Es la lista de trabajo para quien tenga acceso institucional.
