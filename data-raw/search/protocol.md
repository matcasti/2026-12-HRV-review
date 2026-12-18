# Protocolo de búsqueda

Fijado antes de ejecutar ninguna consulta. Fecha de ejecución: **2026-12-07**.

## Pregunta general

¿Puede la variabilidad de la frecuencia cardíaca medida en reposo estacionario indexar la actividad simpática cardíaca?

## Corrientes, con sus criterios

### Corriente 1 — Bloqueo autonómico y denervación

- **Pregunta.** ¿Qué fracción de la varianza o potencia espectral del RR en reposo sobrevive al bloqueo muscarínico, beta-adrenérgico, doble o ganglionar, y a la denervación cardíaca?
- **Inclusión.** Registro de intervalos RR latido a latido en reposo estacionario; intervención de bloqueo o denervación; desenlace de varianza o potencia espectral con media, medida de dispersión y n. Humanos y animales, cualquier año, inglés o español.
- **Exclusión.** Sin medición pre/post; solo frecuencia cardíaca media sin componente de variabilidad; revisiones sin datos primarios.
- **Exclusión dura de extracción.** Si el artículo no da media y dispersión numéricas, no entra al conjunto de datos. Se registra en `unretrieved_studies.csv` con la figura o tabla que contiene el dato. **Ninguna cifra se lee de una figura.**

### Corriente 2 — Validez concurrente

- **Pregunta.** ¿Correlacionan los índices de HRV en reposo con medidas directas de actividad simpática, y cómo se compara eso con su correlación con la ganancia barorrefleja?
- **Inclusión.** Humanos; HRV en reposo supino o sentado estacionario; al menos una medida de referencia simultánea (MSNA, spillover de noradrenalina cardíaca, PET con 18F-dopamina, MIBG, periodo preeyectivo) o ganancia barorrefleja.
- **Exclusión.** Medidas no simultáneas; Holter de 24 h sin segmento estacionario; estudios no humanos.
- **Regla.** Los resultados nulos son esenciales, no opcionales. Un estudio que reporta solo p se registra como tal y no se le imputa un coeficiente.

### Corriente 3 — Cinética del efector

- **Pregunta.** ¿Cuál es la respuesta en frecuencia del nodo sinoauricular a la entrada simpática frente a la vagal?
- **Inclusión.** Estudios de función de transferencia por estimulación nerviosa; modelos biofísicos del nodo SA; estudios de mecanismo molecular.
- **Regla.** Toda cifra se registra con la fuente en la que se verificó y con la fuente primaria a la que esa fuente la atribuye, en columnas separadas. Una cifra tomada de fuente secundaria se marca como tal.

### Corriente 4 — Auditoría de prevalencia

- **Pregunta.** ¿Sigue vigente entre 2020 y 2026 la interpretación simpática de la HRV en reposo?
- **Inclusión.** Artículos empíricos 2020–2026 que midan HRV en reposo e interpreten explícitamente algún índice como actividad, tono o drive simpático.
- **Exclusión.** Registros de 24 h sin segmento estacionario.
- **Regla.** Los conteos son resultados brutos de búsqueda, no registros cribados, y se reportan como tales con la consulta literal y la fecha.

### Verificación adversarial de novedad

- **Objetivo.** Refutar la afirmación de que el argumento de identificabilidad no ha sido formulado antes. El éxito consiste en encontrar el contraejemplo, no en confirmar la novedad.
- **Entregable.** Veredicto, tabla de proximidad y lista completa de consultas.

## Síntesis

Preespecificado: modelo de efectos aleatorios solo si se alcanzan **cinco estudios independientes** por subgrupo. Por debajo de ese umbral, presentación descriptiva con efectos individuales y sin estimador combinado.

## Desviaciones del protocolo

Ninguna hasta la fecha. Las desviaciones futuras se anotan aquí con su fecha y su razón.
