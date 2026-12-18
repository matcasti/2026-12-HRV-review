# Código

Los archivos corren en ese orden y cada uno hace una sola cosa.

| Archivo | Qué hace |
| --- | --- |
| `00-setup.R` | Paquetes, rutas del proyecto y tema de las figuras |
| `01-load-data.R` | Lee las tablas de `data-raw/`. Nada escribe en esa carpeta |
| `02-effect-sizes.R` | Razones logarítmicas, varianzas por método delta y Fisher z |
| `03-figures.R` | Constructores de figuras. Cada uno devuelve un objeto de ggplot |
| `04-check-data.R` | Integridad de las tablas de extracción y de las citas |
| `05-check-pii.R` | Busca datos personales en los archivos versionados |
| `utils.R` | Ayudas puras y pequeñas: dispersión, formato de razones, CV² |

El artículo carga los cinco primeros con `source()` al renderizar, así que no hay que correrlos a mano. Los dos de verificación se corren solos con `make check`.
