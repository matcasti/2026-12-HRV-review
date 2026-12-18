# Bitácora de búsqueda

| Fecha | Corriente | Qué se hizo | Resultado |
| --- | --- | --- | --- |
| 2026-12-07 | 1 | Búsqueda y extracción de estudios de bloqueo y denervación | 3 estudios muscarínicos con datos extraíbles; 18 no recuperables |
| 2026-12-07 | 2 | Búsqueda y extracción de correlaciones con medidas directas | 6 estudios con coeficiente; sin meta-análisis previo de la pregunta |
| 2026-12-07 | 3 | Cinética del nodo SA y medidas directas | Cifras de corte obtenidas de fuente secundaria; primario inaccesible |
| 2026-12-07 | 4 | Auditoría de prevalencia 2020–2026 | 21 ejemplos verificados; conteos de PubMed sin triangulación |
| 2026-12-07 | Novedad | Verificación adversarial con 51 consultas | Reclamo parcialmente erosionado; ver `queries-novelty.txt` |

## Pendientes de acceso institucional

Ver `data/raw/unretrieved_studies.csv`, ordenado por prioridad. Los cuatro primeros pueden cambiar conclusiones.

## Actualización del 2026-12-18

| Fecha | Corriente | Qué se hizo | Resultado |
| --- | --- | --- | --- |
| 2026-12-18 | 1 y 2 | Nuevo intento de acceso a los cuatro estudios de prioridad máxima | Ninguno abierto: Jokkel 1995, Zaza y Lombardi 2001 y Berntson 1997 sin versión accesible; Tygesen 2001 confirmado tras muro de pago, sin resumen |
| 2026-12-18 | 1 | Hallazgo lateral al buscar Berntson 1997 | Cacioppo et al. 1994 (*Psychophysiology* 31:586) está en abierto y trae datos de bloqueo. Candidato a cuarto estudio muscarínico independiente. Cifras **sin verificar** |
| 2026-12-18 | 2 y 4 | Actualización de la búsqueda desde el 7 de diciembre | Sin estudios nuevos con HRV en reposo y medida directa simultánea. Un artículo de 2026 revisado y descartado como ejemplo de prevalencia: interpreta lo simpático en bipedestación, no en reposo |

### Cacioppo et al. 1994: qué falta para usarlo

*Psychophysiology* 31:586-598, PDF en abierto en el sitio del laboratorio. Diez sujetos, sentados, atropina 2 mg, metoprolol 14 mg y bloqueo doble. El desenlace es el logaritmo natural de la varianza de la banda respiratoria, no potencia espectral, de modo que la razón post/pre sale como `exp(HF_post - HF_pre)` y no entra en la columna `outcome` actual sin declarar esa transformación. La dispersión es EEM.

Las cifras se leyeron de una extracción automática de texto del PDF que advirtió columnas desalineadas en una de las dos tablas. Por la regla de trazabilidad no entran a `blockade_extraction.csv` hasta leerlas en el PDF. Si se confirman, serían el cuarto estudio muscarínico independiente, con el umbral de síntesis fijado en cinco.
