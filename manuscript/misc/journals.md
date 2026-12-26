# Where to send this review

Checked on 23 December 2026, against each journal's own guide for authors.

The manuscript stands at about 17,200 words of body text and 129 references,
plus a 23-page supplement. That length, not the subject, is what rules most
journals out.

## Takes it as it stands

**Neuroscience & Biobehavioral Reviews** (Elsevier, impact factor 8.5,
CiteScore 15.7). Publishes reviews only, and states no word count for Review
Articles, asking instead that they be in depth and comprehensive. New analyses
of already published, publicly available data are allowed where they are
essential to the narrative, which is what the two quantitative syntheses here
are. It refuses re-analyses that bring no new conceptual or theoretical
framework, and the specification-error argument is that framework. It takes no
pre-submission inquiries and asks authors to submit straight to Editorial
Manager. Hybrid, so the subscription route costs nothing. The scope is
brain-behaviour and biobehavioural health, so the framing has to say why the
field's reading of the band matters there.

**Frontiers in Physiology, Autonomic Neuroscience section**. Unsolicited
reviews, no hard length limit, but a Review costs 3,150 Swiss francs and Chile
is upper-middle income, so the fee-support discount does not apply.

## Takes it after trimming

**Autonomic Neuroscience** (Elsevier, impact factor 2.7, the journal of the
International Society for Autonomic Neuroscience). The best fit by scope: all
aspects of the autonomic nervous system, human and animal, including
physiology, pharmacology and interdisciplinary work. Review articles are
listed with no invitation required and are described as exhaustive reviews on a
topic in autonomic neuroscience, typically 8,000 words "but this is flexible".
Hybrid, with a free subscription route; optional open access is 3,650 US
dollars.

## Weaker fits

**Clinical Autonomic Research** (Springer, impact factor 3.4, the journal of
the American Autonomic Society and the European Federation of Autonomic
Societies). It says unsolicited review articles are welcome, but it prioritises
systematic reviews and meta-analyses following PRISMA, accepts traditional
narrative reviews from established experts in the field, and caps reviews at
10,000 words and 100 references. Its guide also says that contributions using
heart rate variability as the only or main outcome have very low priority
there.

**American Journal of Physiology, Heart and Circulatory Physiology**. This is
where Carter and colleagues published the 2026 guidelines on rigour and
reproducibility in HRV, which state that HRV is not appropriate as a specific
marker of cardiac sympathetic outflow, so the argument of this review is live
in that journal. But its Review, Mini-Review and Systematic Review types are
by invitation only. Perspectives is not marked that way, and is short. The way
in is a proposal to the editor, not a submission.

## Chosen, 23 December 2026

Neuroscience & Biobehavioral Reviews, as a Review Article. The submission
package is built by `make submission` from the sources in
`manuscript/submission/nbr/`, and its README lists every requirement of the
journal and what the author still has to supply. Three things about the writing
changed for it: the abstract came down to 249 words, the Word output now
numbers its sections, and the figures are also saved as vector PDFs. The
earlier 488-word structured abstract is in the history of
`manuscript/manuscript.qmd`.

## Triple review, 23 December 2026

Read whole, three times, before submission: as the journal's editor, as a
reviewer and as a reader of the journal. Eleven changes, all in
`manuscript/manuscript.qmd` unless said otherwise.

As editor, on fit and on what Elsevier asks for in the manuscript itself:

- A paragraph in section 1 saying where the practice actually lives, which is
  psychophysiology, affective and cognitive neuroscience, stress, sleep and
  exercise research and the wearables, and what a behavioural finding inherits
  from the index.
- A new discussion subsection, "What follows for the literatures that use the
  index", with the three consequences for that work.
- A paragraph in the cover letter on why this journal rather than a cardiology
  one.
- Funding (section 15) and Declaration of competing interest (section 16) now
  stand in the manuscript, before the acknowledgements. The funding sentence is
  the journal's "no specific grant" wording and is yours to confirm.

As reviewer, on what could be attacked:

- Pagani et al. 1986, the article that proposed the sympathetic reading of LF,
  tabulates supine RR variance of 4,097 at baseline against 8,255 under acute
  propranolol and 7,180 after six days of the oral drug. Those rows were in the
  data and not in the prose. They are now the opening of the asymmetry
  subsection, with the caveat that the baseline is the whole group of thirty.
- The prose list of studies that find power rising under beta blockade did not
  match the count of five, because Castiglioni publishes medians and Pagani was
  missing. The five are now named and Castiglioni is marked as medians.
- Taylor 1998's rise under atenolol is now a computed percentage, 193.5, so the
  abstract can quote the largest rise rather than the smallest.
- The methods now declare that not pooling is a departure from the protocol: the
  prespecified threshold of five studies was reached once the December full
  texts were in, and pooling is still refused, on commensurability.
- Section 8 now says that writing the diffusion as a function of the vagal input
  alone follows from the kinetics rather than standing as a free assumption, and
  what would falsify it.
- The clonidine result, the least favourable datum in the review, is no longer
  left unexplained. The limitations now give the one explanation the argument
  itself offers, that LF of the interval is the vagal transduction of a pressure
  oscillation and a central sympatholytic removes the oscillation, and name the
  test: the LF power of arterial pressure in that same recording.

As reader of the journal:

- The abstract drops "location invariant" for "computed about the mean"; 250
  words.
- A sixth keyword, sympathetic nervous system, in the manuscript and on the
  title page.
- A section that referred to itself now refers to the comparison it means.

## Cuarta lectura, 23 de diciembre de 2026

Lectura de un científico de otra área, para que el argumento se entienda sin trabajar con estas medidas.

1. El cuerpo del artículo nunca definía las bandas. Se añadieron dos párrafos al principio: qué es el intervalo RR y cómo se lee en el electrocardiograma, las dos familias de índices (SDNN y RMSSD por un lado, bandas HF 0,15 a 0,4 Hz, LF 0,04 a 0,15 Hz y VLF por debajo de 0,04 Hz por otro), las dos inervaciones del corazón, por qué *vagal* nombra a la parasimpática, y qué afirma el término balance simpático-vagal.
2. Se glosaron en su primer uso, dentro de la frase: SD2/SD1 y el gráfico de Poincaré, PRISMA, log response ratio, z de Fisher, método delta, antagonismo acentuado, unidades normalizadas, bloqueo ganglionar y trimetafán, plexos ganglionados, maniobra de Valsalva, microneurografía peronea, MSNA, MIBG, periodo preeyectivo, canales GIRK, la cascada beta, filtro pasabajos y frecuencia de corte, nodo sinoauricular, baroreflejo, arritmia sinusal respiratoria, inclinación pasiva, identificabilidad, estacionariedad, proceso de Ornstein-Uhlenbeck, proceso puntual e invarianza de localización.
3. Se añadió una traducción en palabras del modelo generativo, inmediatamente después de la ecuación.
4. La primera frase del cuerpo ya no abre con LF/HF a secas, y la lista de los cuatro métodos de referencia del mapa de ruta se acortó, porque su glosa vive ahora en la sección de validez.
5. Los *highlights* perdieron "location invariant" y "muscarinic blockade": quedan en palabras llanas y los cinco siguen bajo 85 caracteres.

## Revisión cuádruple final, 23 de diciembre de 2026

1. **Revisor.** El resumen decía que el bloqueo beta sube la potencia "hasta un 194 %", y el máximo humano de los datos es 269,6 % (Taylor 2001, banda respiratoria con volumen corriente creciente). Ahora el resumen atribuye el 194 % a la banda LF, que es donde ese valor vive y es la condición de reposo limpia.
2. **Revisor.** La frase de apertura de la sección 4 daba el rango muscarinico de LF y HF y después "y entre X y Y una vez incluida la VLF" con los mismos dos números, porque las filas de VLF caen dentro del rango. Ahora nombra las dos filas de VLF (94,7 % y 96,6 %) y dice que caen dentro.
3. **Editor.** La carta de presentación decía "I am happy to suggest reviewers"; quedó "I can suggest reviewers".
4. **Lector de la revista.** El resumen decía "Interrupting that supply" sin que "supply" apareciera antes; ahora dice "the cardiac sympathetic supply". La regla de extracción se leía "no figure was ever read for a number, estimated from, or deduced from"; ahora es una frase en orden.
5. **Lector de otra área.** Glosas nuevas: el canal HCN4 y la corriente de marcapasos, pNN50 y el coeficiente de variación, la tomografía por emisión de positrones, la isocapnia y el volumen corriente fijo de DeBeck, y la dimensión de correlación.
6. **Tipografía.** Los ms² sueltos pasaron a ms^2^ como el resto del artículo, y los intervalos RR de Koh llevan separador de miles. R-R pasó a RR.

El resumen sigue en 250 palabras exactas y los cinco highlights bajo 85 caracteres.

## Ronda cuádruple 1 de 3, 23 de diciembre de 2026

Cifras y afirmaciones del artículo y del suplemento contra las tablas de extracción.

- Sección 5: la triple condición de las asociaciones publicadas estaba escrita como conjunción, y las filas de MIBG en sujetos sanos (Asghar, r = 0,711 y 0,784) la rompen. Ahora dice que toda asociación publicada tiene al menos una de las tres características.
- Resumen: "direct sympathetic measures" pasa a "recorded sympathetic discharge", que es lo que la evidencia niega; MIBG y PET miden inervación, no descarga.
- Sección 6: los órdenes de los filtros estaban invertidos respecto de `data/sa_node_kinetics.csv` y de `plot_kinetics()`. La rama simpática es el pasabajos de segundo orden con retardo puro y la vagal el de primer orden.
- Suplemento, por qué no hay estimación agrupada: el recuento de unidades independientes mezclaba denominadores (nueve conglomerados con coeficiente, contando filas fuera de reposo) y contradecía el texto principal (siete estudios en reposo, tres con coeficiente). Ahora declara los tres recuentos y dice que el umbral se cumple en los términos del protocolo y no en los que necesitaría un modelo de efectos aleatorios.
- Suplemento: el texto principal prometía las consultas literales de la comprobación adversarial como material suplementario y el suplemento las remitía a los datos. Ahora se imprimen las 51, una por línea.
- Suplemento: MSNA, MIBG y PET quedan explicadas en su primer uso, porque el PDF se lee suelto.

Verificado en los archivos construidos: resumen de 249 palabras, las seis correcciones presentes, `make check` sin fallos.

## Ronda cuádruple 2 de 3, 23 de diciembre de 2026

Estructura, referencias cruzadas y requisitos de la revista, en el artículo y en el suplemento.

- La proposición estaba en un bloque de nota, y Word la convertía en una tabla. El artículo no tiene ninguna tabla, así que esa habría sido la única y producción la habría contado como tal. Ahora es un párrafo que abre con **Proposition.** en negrita: el archivo pasó de ocho tablas a siete.
- Sección 1: el artículo decía que la revisión de 2025 agrupaba LF/HF "as the primary outcome of a meta-analysis", y la fila de extracción dice que es el desenlace primario de balance simpático-vagal, uno de varios índices agrupados. Corregido en el artículo y en la carta de presentación.
- Suplemento: su párrafo de apertura describía tres secciones y el documento tiene cuatro; ahora nombra la cuarta, como ya hacía el texto principal.
- Suplemento: trece tablas y la figura no estaban llamadas desde el texto, y ahora cada párrafo que afirma algo que una tabla prueba la cita por número.
- Suplemento: "one cell has a dispersion of exactly zero" no decía cuál, y hay dos ceros en los datos (uno quirúrgico). Ahora nombra la banda y la intervención.
- Suplemento: el párrafo del modelo forzado daba como motivo "the row with zero dispersion", que no está en el subgrupo muscarínico. Los motivos reales son las filas con mediana e intervalo intercuartílico y las dos medias post por debajo de 0,14 (lat/min)².
- Puntos destacados: fuera LF, HF y RR; quedan "resting spectral power" y "heart period", más claros para quien no es del área y dentro de los 85 caracteres.
- README del paquete: el resumen son 249 palabras, no 250, y el cuerpo unas 20.000, no 17.500.

Verificado en los archivos construidos: el artículo con siete tablas y la proposición en negrita, el suplemento con las llamadas numeradas, `make check` sin fallos.

## Ronda cuádruple 3 de 3, 23 de diciembre de 2026

Lenguaje y verificación final.

- Resumen: la conclusión decía "non-identifiability ... from location invariant statistics". Ahora dice "No statistic computed about the mean can identify the sympathetic parameter", que es la misma frase que usa el objetivo y se entiende fuera del área. Para pagar las palabras: "so none can see it" y "one in a meta-analysis". Quedó en 249.
- Carta: "post-blockade" pasa a "post blockade", como en los dos documentos.
- Suplemento: afinada la frase de las filas sin coeficiente.
- Comprobado y sin cambios: ningún guion largo, ninguna palabra repetida, ninguna comilla tipográfica, sin frases vetadas en lo que va a nombre tuyo, "beta adrenergic", "low frequency", "high frequency", "RR interval" y "pre-ejection period" uniformes en los tres archivos. Los seis superíndices Unicode del suplemento se quedan: en typst se ven igual que ms^2^ y el documento es coherente consigo mismo.

Verificación final sobre los archivos construidos: `make check` sin fallos (119 filas de bloqueo, 21 estudios; 59 correlaciones, 14 estudios, 12 conglomerados; 129 referencias, todas citadas; sin datos personales); resumen de 249 palabras; 17 secciones numeradas y Referencias sin numerar, con los agradecimientos justo antes; cinco puntos destacados, el más largo de 82 caracteres; seis palabras clave; siete tablas en el Word, ninguna de datos; las figuras llamadas en el orden del mapeo Figure_1 a Figure_5; 17 archivos en el paquete.

## Ronda cuádruple final (24 dic 2026)

- Suplemento: la tabla de la fracción del campo salía vacía, porque la consulta guardada conserva las comillas dobladas del escape csv y el denominador nunca coincidía. Consultas devueltas a su forma literal y denominador elegido por lo que dice la consulta.
- Sección 9: la fracción del campo se calcula de los mismos conteos, 4,1 % en 2024 a 3,1 % en 2026, en lugar de una cifra escrita a mano.
- Sección 6: la modulación vagal opera en la banda en cuestión; la frase anterior le ponía un techo por debajo de su propia frecuencia de corte. La señal simpática que sobrevive al filtro se da en un solo umbral, 0,04 Hz, con las dos ganancias calculadas.
- Ambos documentos: ganancia vagal a 0,5 Hz como fracción de la ganancia a frecuencia cero, en lugar de corriente continua.
- Secciones 4, 5, 6, 12 y 17 y el suplemento: se dice lo que vale ahora, sin referencias a versiones anteriores del texto.
- Suplemento: low frequency desarrollado en su primer uso, cada trasplantado comparado contra su propia línea de base, y la segunda ronda de recuperación fechada.
- Sección 16: los intereses en competencia y los agradecimientos sin pronombre.

## Ronda cuádruple A (24 dic 2026)

- Siete estudios de bloqueo no tenían fila en la tabla de riesgo de sesgo (Jokkel 1995, Craft 1995, Taylor 1998 y 2001, Warren 1997, Randall 1991, Bernardi 1990). Se extrajeron sus cinco dominios de los textos completos: ya cubre los 22.
- `R/check-data.R` ahora falla si un estudio extraído no tiene fila de riesgo de sesgo, o si hay una fila sin estudio.
- El párrafo de riesgo de sesgo cuenta desde la tabla: respiración pautada en 2, orden aleatorizado en 6, completitud verificada en 3 (Zhang, Jokkel y Randall, no solo Zhang).
- El protocolo registra la desviación que el artículo ya declara: no hay estimador combinado aunque el umbral de cinco estudios sí se alcanzó.
- Se explicita que la unidad de conteo es el primer autor, no el artículo (Taylor 1998 y 2001 cuentan una vez).
- Arreglos del repositorio: alcances de las dos licencias, doble licencia y sexta palabra clave en CITATION.cff, columnas de prevalencia en el diccionario de datos, `3-submission.R` en `R/README.md`, y las 127 referencias con DOI de 129 en las notas de envío.

## Ronda cuádruple B (24 dic 2026)

- El resumen vive en la cabecera YAML, que Quarto evalúa antes de cualquier bloque, así que sus cifras no pueden calcularse en línea como las del cuerpo. Se comprueban ahora en `R/check-data.R`: el chequeo falla si 77,6 %, 99,9 % o 193,5 % dejan de cuadrar con los datos.
- Tabla de estudios no recuperados: nueve de los trece están leídos en texto completo y no aportan fila; se dice por qué en cada uno, en lugar de dejarlos como no leídos.

## Ronda cuádruple C (24 dic 2026)

- El resultado beta adrenérgico contaba artículos. Taylor 1998 y Taylor 2001 son el mismo laboratorio, así que ahora cuenta laboratorios, como ya hacía el resto del artículo.
- Cifras de Jokkel, Taylor 1998 y Bernardi comprobadas contra los PDF originales, valor por valor.

## Ronda cuádruple D (24 dic 2026)

- Suplemento: un bloque de código partía una frase en dos; reparada.

## Ronda cuádruple E (24 dic 2026)

- Figura 2: tres comparaciones de Taylor y cuatro brazos de Craft compartían fila, con las etiquetas encimadas, y la leyenda se cortaba en el borde derecho. Cada comparación tiene ahora su fila, distinguida por lo que de verdad las separa (dosis, año, brazo, tamaño muestral), y las 90 filas son únicas.
- Figura 3: diez pares de puntos quedaban uno encima de otro (Kienzle MSNA frente a norepinefrina, Asghar MIBG temprano frente a tardío, reposo frente a Valsalva, secuencias ascendentes frente a descendentes). Misma regla, y la leyenda en tres líneas.
- Figura 4: el eje decía "fraction of DC"; ahora dice fracción de la ganancia a frecuencia cero.

## Ronda cuádruple F (24 dic 2026)

- La declaración de IA pasa a sección propia, con el encabezado exacto que pide Elsevier, y los métodos dicen lo mismo del código de los análisis.
- Agradecimientos: se agradece al servicio de biblioteca que consiguió los textos completos.
- Pie de la figura 3: se explica qué es HMR temprano y tardío.

## Ronda cuádruple G (24 dic 2026)

- Notas de envío y README al día con la nueva sección 18.
- La verificación de los DOI contra Crossref no corre desde aquí (el proxy rechaza su interfaz); queda `make check-references` en local antes de enviar.

## Ronda cuádruple H (24 dic 2026)

- Los recuentos de estudios independientes del flujo de correlaciones se calculan desde la extracción en los dos documentos, en lugar de ir escritos a mano.
- Pie de la tabla 9: se dice que solo tienen fila los estudios que publican coeficiente.

## Ronda cuádruple I (24 dic 2026)

- Los dos extremos del rango muscarínico del resumen comprobados contra el PDF de Craft 1995: 4,523 a 0,094 en el grupo joven y 0,584 a 0,131 en el mayor, respiración pautada, supino, atropina sola. Cuadran exactamente.
- Sección 11: decía que ningún estudio de bloqueo con desenlace espectral se había hecho en adultos mayores, cuando Craft 1995 es justo eso y la sección 4 lo discute. Ahora dice lo que sí es cierto: el contraste por edad descansa en un solo experimento, con su grupo mayor en 68,5 años.
- La misma tabla nombra los tres términos del nivel en lugar de contarlos.

## Ronda cuádruple J (24 dic 2026)

- Los 14 valores de Baumert 2009 comprobados contra su tabla 3 en el PDF original: coinciden uno a uno, signo y p incluidos.
- Esa comprobación trajo un hallazgo: Baumert publica coeficientes de Spearman y Kienzle el r de una regresión lineal, así que los coeficientes de la tabla 9 no son todos del mismo tipo. Es una cuarta razón, ahora dicha en el suplemento, para dar las filas tal cual y no promediarlas.
- 30 de las 129 referencias no tienen páginas ni número de artículo. `R/check-references.R` las reporta ahora y escribe lo que Crossref da para cada una en `output/reference-pages.csv`, para completarlas a mano. Las dos entradas sin DOI (Bieberle 2001 y Bootsma 2003) sí están completas y explican por qué no lo tienen.

## Ronda cuádruple K (24 dic 2026)

- Lista de referencias leída entrada por entrada en el Word construido. Seis defectos visibles, todos arreglados en `ref.bib`:
  - La referencia 11 salía como "Electrophysiology TF of the ES of C the NA": el autor institucional del Task Force estaba además truncado. Ahora sale con su nombre completo.
  - Silva 2009 salía "Silva Gjj": las iniciales estaban en minúscula.
  - Beckers 2006 salía entero en mayúsculas.
  - Poincaré, Fourier, Mayer, Laguerre y Ca 2+ salían en minúscula, porque el estilo pasa los títulos a minúscula de oración y no sabe que son nombres propios.
  - Sassi 2015 salía con "european heart rhythm association" y "asia pacific heart rhythm society" en minúscula, y su lista de autores arrastraba un "Document Reviewers:" que no es un autor.
  - Bolea 2014: el nombre del congreso, en minúscula.
- El verificador ya no compara el primer autor cuando el autor es institucional, porque no tiene apellido que comparar y Crossref lo escribe de otra forma.
- Comprobado y sin cambios: ningún DOI repetido, ningún año imposible, y los dos títulos idénticos (Jose 1970 y Opthof 2000) son dos trabajos distintos en la misma revista.

## Ronda cuádruple L (24 dic 2026)

- Kingwell 1994 y DeBeck 2010 comprobados en sus PDF: ninguno publica coeficiente (Kingwell lo deja en una figura, DeBeck solo hace ANOVA), así que las filas sin r están bien y la tabla 11 las recoge.
- Kienzle 1992 comprobado valor por valor contra su tabla II, incluidos los signos y las p. De paso: ese artículo transforma la potencia a logaritmo antes de la regresión, y eso ya se dice en la razón 4 del suplemento.
- Discusión y sección 9 leídas enteras, sin cambios. La página 13 del suplemento revisada en imagen: las tablas entran y el código se muestra a propósito, como dice su primer párrafo.

## Ronda cuádruple M (24 dic 2026)

- Carta de presentación: ahora declara también el uso de la IA (código de análisis y redacción), con la responsabilidad del contenido en tus manos. Antes solo lo decía la sección 18 del manuscrito, y al editor conviene verlo desde la primera página.
- Destacados y portada comprobados contra las normas de la revista: cinco destacados, el más largo de 82 caracteres, seis palabras clave, tipo de artículo declarado.
- La tabla 12 del suplemento decía "percent_of_DC". "DC" es jerga de ingeniería; la unidad pasa a leerse como porcentaje de la ganancia a 0 Hz, igual que en la figura.
- Cifras de la sección 11 comprobadas una a una contra los datos de cinética: esquina simpática 0,01 a 0,02 Hz, retardo de 1,7 a 3 s, fase de unos 600 grados por Hz, respuesta despreciable sobre 0,15 Hz.

## Ronda cuádruple N (24 dic 2026)

- El resumen cerraba los resultados con "la práctica no está en retroceso", sin decir cuál. Ahora dice que lo que no retrocede es ese uso de los índices. Quedó en 249 palabras, bajo el tope de 250.
- El 11 % del pie de la figura 1 era un número escrito a mano contra una constante del código. Ahora el chequeo de datos lo compara con la simulación y avisa si alguien mueve la constante; probado forzando el error.
- Sección 2 y fechas de búsqueda leídas de nuevo: la búsqueda del 7 de diciembre aparece igual en las tres partes donde se declara, y el argumento no se contradice con el modelo de la sección 4.

## Ronda cuádruple O (24 dic 2026)

- La columna del tipo de medida de referencia usaba dos nombres para lo mismo: "cardiac NE spillover" y "cardiac noradrenaline spillover", y además "norepinephrine" en una fila. Las tablas del suplemento imprimen esa columna, así que el lector veía dos nombres de una misma cosa. Ahora todas dicen noradrenaline, como el texto.
- Comprobado contra los datos: los tres estudios de spillover que nombra la sección 8 son esos tres, y los recuentos de riesgo de sesgo (22 estudios, 2 con respiración guiada, ambos del mismo laboratorio, 6 con orden aleatorizado) salen todos calculados.
- README, archivo de citación y la dirección del repositorio en el artículo: los recuentos de scripts, chequeos y figuras cuadran, y la dirección es la que responde hoy.

## Ronda cuádruple P (24 dic 2026)

- Barrido de todas las columnas de las cuatro tablas en busca de una misma cosa escrita de dos maneras. Apareció una: la dosis de atropina iba como "mg/kg iv" en tres filas y "mg/kg IV" en las demás, y el suplemento imprime esa columna.
- El chequeo de datos ahora detecta solo eso: dos valores que difieren apenas en mayúsculas o puntuación, y "norepinephrine" o "NE" donde el texto dice noradrenaline. Probado forzando los dos errores.

## Ronda cuádruple Q (24 dic 2026)

- Las figuras del paquete van numeradas por el orden en que el texto las llama, y los nombres de archivo conservan el orden en que se dibujaron, así que la correspondencia vivía solo en un comentario. Ahora el chequeo compara esa correspondencia con el orden real del manuscrito y falla si alguien mueve una sección; probado intercambiando dos.
- Comprobado para la revista: las cinco figuras van en PDF vectorial y en PNG a 320 puntos por pulgada, sobre el mínimo de 300 que pide Elsevier, y con los nombres Figure_1 a Figure_5.

## Ronda cuádruple R (24 dic 2026)

- "DFA" aparecía una sola vez en el texto, sin decir nunca qué es. Ahora se escribe entero y con una explicación de una línea: cómo crece la fluctuación con la longitud del tramo examinado. La sigla ya no aparece.
- Barrido de siglas y de términos técnicos: todas las demás se explican donde aparecen por primera vez. Las mayúsculas que parecían códigos sueltos del texto son llaves de búsqueda dentro del código, no palabras impresas.
- Archivo de declaraciones comprobado contra el manuscrito: financiamiento sección 15, conflictos 16, agradecimientos 17 y uso de IA 18, igual que dice.

## Ronda cuádruple S-T (24 dic 2026)

- Taylor 1998 comprobado fila por fila contra sus tablas 2, 3 y 4: las nueve filas extraídas, con sus errores estándar, coinciden exactamente, y cada control de solución salina es el de la sesión del fármaco que le corresponde.
- El suplemento llevaba el título del artículo con un punto y mayúscula, y el paquete lo lleva con dos puntos. Ahora los dos dicen lo mismo, que es lo que verá el revisor.
- Reconstrucción desde cero (make clean y make all): 49 segundos, todo se regenera, como dice el README. Ninguna referencia cruzada rota en los dos documentos: 49 a secciones, 17 a figuras, 3 a tablas.
- Leídas enteras la sección formal, la agenda y las limitaciones, y comprobada la estructura del suplemento contra lo que el artículo promete: cuatro partes, las cuatro donde dice. Sin cambios.

## Ronda cuádruple U (24 dic 2026)

- Un título del suplemento decía "Why k no longer decides the matter". La "k" es jerga de metaanálisis y aparecía en el índice; ahora dice el número de estudios, como lo dice el propio párrafo.
- El 193,5 % del resumen sale de Taylor 1998, comprobado en su tabla 3 (7335 a 21526), y el 99,9 % de Fontolliet 2018, cuya entrada declara tabla, n y lectura del texto completo; su PDF ya no está en la carpeta, así que esa fila queda con la trazabilidad que declara.
- Numeración de secciones comprobada contra lo que dicen los dos archivos de instrucciones del paquete: disponibilidad 14, financiamiento 15, conflictos 16, agradecimientos 17, IA 18. Coinciden.

## Ronda cuádruple V (24 dic 2026)

- El suplemento usaba "lnRR" y "rho" sin decir nunca qué son, desde el título de su tabla 2. Ahora los explica antes: el logaritmo del cociente entre la media con bloqueo y la media sin él, y las dos suposiciones sobre la correlación entre ambas medidas.
- Al escribir esa explicación dije "los tres estudios en escala logarítmica" y los datos dicen dos: los tres son estudios con escala propia, uno logarítmico y dos con medianas. Corregido antes de dejarlo.
- Bolea 2014 comprobado en su PDF: su única tabla compara parasimpático puro contra simpático puro con medianas y cuartiles, los valores de control contra bloqueo están solo en una figura, y son 13 hombres. Queda fuera de la extracción con razón, como dice su ficha.

## Ronda cuádruple W (24 dic 2026)

- La sección de la transformación de Fisher era la única del suplemento sin una sola línea de texto: iba del título a la tabla. Ahora dice para qué sirve y qué son sus dos columnas de p.
- Al escribirlo comparé las p publicadas con las que implican el coeficiente y el n, y en tres estudios la publicada es bastante menor. Marchi junta cinco ángulos de siete sujetos, y eso ya estaba anotado en su ficha; Valenza junta dos condiciones; en Sayegh no se puede reconciliar con lo extraído. El suplemento lo dice ahora, y ninguna p entra en cálculo alguno.
- "Delta method" explicado donde aparece por primera vez. Barrido de los 24 pies de tabla y figura de los dos documentos: los demás se sostienen solos.

## Ronda cuádruple X (24 dic 2026)

- Corregida una frase que yo mismo había escrito en la ronda anterior: dije que la p publicada siempre era la menor, y al contarlas en los 43 casos con p publicada resultó al revés en la mayoría (redondeo o umbrales tipo p < 0,05). Ahora el texto dice lo que muestran los datos y deja claro cuáles importan.
- Pomeranz 1985 comprobado en su PDF: su Tabla 1 es de cambio porcentual con error estándar y el texto solo da las áreas basales, así que no hay media post que extraer. La ficha del estudio lo dice ahora con esa precisión.
- Revisadas todas las secciones de los dos documentos en busca de alguna sin una sola línea de texto: solo quedaba el entorno de cómputo, que ahora dice de dónde salen las versiones.
- Las tablas del Word son texto editable, sin líneas verticales; las cinco imágenes son las figuras.

## Ronda cuádruple Y (24 dic 2026)

- Craft y Schwartz 1995 comprobado fila por fila en su PDF: las doce filas coinciden exactamente, incluidas las dos de atropina que dan el piso del rango muscarínico del resumen.
- Dos hallazgos ahí. El artículo dice que tres sujetos mayores quedaron fuera de los análisis de variabilidad, así que el n de la fila de atropina en los mayores es el del subgrupo y no el de esa medición; queda anotado en la fila. Y de la Tabla 3 faltaban las dos filas de potencia total con respiración guiada, que ahora están: 121 filas en vez de 119, los mismos 22 artículos y 21 unidades independientes.
- Las tres cifras del resumen (77,6, 99,9 y 193,5) ya tenían su comprobación automática, porque el resumen vive en la cabecera y no admite código; la probé rompiendo una a propósito y salta.

## Ronda cuádruple Z (24 dic 2026)

- Error corregido en el texto principal. Decía que en Pomeranz 1985, de pie, la tabla daba 79 % y la prosa 72 %, y lo presentaba como la única contradicción interna hallada en las fuentes canónicas. Leí la Tabla 1 en la imagen del PDF, no en su capa de texto: de pie la atropina da -72 y el propranolol -73, y la prosa dice lo mismo. No hay tal contradicción, así que la frase ahora dice lo que trae la tabla y para qué sirve ese dato. Las otras cifras de ese párrafo (84, 92 y 47 %) sí coinciden una a una.
- Recordatorio para futuras comprobaciones: en los PDF escaneados de los ochenta la capa de texto confunde dígitos, así que las tablas hay que mirarlas como imagen.

## Ronda cuádruple AA (24 dic 2026)

- El resumen se había pasado a 252 palabras contando las etiquetas de cada apartado, y la revista admite 250. Recortadas seis sin perder nada: ahora 246.
- Añadidas tres comprobaciones automáticas para los límites de la revista, que no se ven en el archivo final: palabras del resumen, cinco destacados de 85 caracteres como mucho y seis palabras clave. Las probé rompiendo cada una.
- Kienzle 1992 vuelto a comprobar leyendo su Tabla II como imagen: las ocho correlaciones y sus p coinciden, y el pie confirma la transformación logarítmica. Lo mismo con el pasaje de atropina de Craft 1995, que es el piso del rango del resumen.
- Reconstrucción desde cero en 52 segundos, paquete completo, y la sección de prevalencia leída entera sin nada que cambiar.

## Ronda cuádruple AB (24 dic 2026)

- Revisadas las afirmaciones con cifras que se apoyan en estudios leídos solo por su resumen. Son dos, y las dos se sostienen: Hopf 1995 (diez sujetos, bloqueo sensitivo de C6 a T6, potencia sin cambios en decúbito, razón LF/HF menor en la mesa basculante) y Notarius 1999 (34 sanos y 35 con insuficiencia cardíaca). Las fichas de ambos ahora dicen qué trae el resumen, incluida la dirección inversa en Notarius, que es lo que usa el argumento.
- Jokkel 1995 comprobado en su PDF: 1458 +/- 960 a 86 +/- 122 ms2, error estándar, 16 sujetos, y el propio artículo habla de una reducción del 94 %.
- La sección de prevalencia y los destacados, sin nada que cambiar.

## Ronda cuádruple AC (24 dic 2026)

- Baumert 2009 comprobado en su PDF: los catorce coeficientes de su Tabla 3 y sus p coinciden uno a uno con la extracción, y son de Spearman.
- Hallazgo: el propio artículo da -0,37 y 0,34 en su resumen y en la discusión donde su tabla da -0,38 y 0,37. La extracción sigue la tabla, que es lo correcto, pero esa regla no estaba escrita en ningún sitio. Ahora los métodos la dicen y la ficha de Baumert deja constancia del caso.

## Ronda cuádruple AD (24 dic 2026)

- Cysarz 2015 comprobado en su PDF: las seis filas coinciden, incluida la convención de anotar el rango intercuartílico como ancho, y el artículo no dice en qué postura midió, así que la extracción hace bien en dejarlo sin indicar.
- Lector de fuera del área: SD1 y SD2 aparecían sin explicar. Ahora se dice qué miden. El apartado "Self priority" pasa a llamarse "Priority of our own earlier work", que es lo que dice.

## Ronda cuádruple AE (24 dic 2026)

- Beckers 2006 comprobado en su PDF: las doce filas y los tres tamaños de muestra coinciden, y la dispersión es desviación estándar como dice la extracción.
- Warren 1997 leído como imagen: su tabla publica dos bandas de alta frecuencia, 0,1 a 1,0 Hz y 0,15 a 1,0 Hz, y la extracción tomaba la ancha, que se mete en el rango de baja frecuencia. Ahora usa la convencional, de 0,15 a 1,0 Hz, y deja constancia de la otra. El dato que no encaja baja de 33,5 % a 35,9 %, misma dirección.
- Los propios autores llaman inesperada esa caída y la atribuyen a la hipotensión del esmolol. El manuscrito ya lo dice.

## Ronda cuádruple AF (24 dic 2026)

- El cambio de banda de Warren dejó dos cifras sueltas en el texto, 3.953 y 2.627, que ya no correspondían. Corregidas a 1.447 y 927.
- Para que eso no vuelva a pasar: los checks ahora comparan cada par "from A to B" escrito a mano en el manuscrito contra la tabla de extracción, y fallan si no coincide. Probado rompiendo una cifra a propósito.

## Ronda cuádruple AG (24 dic 2026)

- Randall 1991 comprobado en su PDF: las tres filas y los seis perros coinciden, y las unidades son arbitrarias como dice la extracción.
- Bernardi 1990 comprobado: el grupo de comparación son nueve sedentarios de su Tabla I y los seis trasplantados de su Tabla III. Ya constaba que la comparación no es pareada; ahora consta también que el "n" de la fila son los seis trasplantados.
- Craft 1995: comprobadas las edades que cita el manuscrito, 30 y 68,5 años.
- Leídas enteras las secciones de limitaciones y de agenda. Nada que corregir.

## Ronda cuádruple AH (24 dic 2026)

- Taylor 2001 comprobado: 13.392 y 49.499 son las dos celdas que cita el manuscrito, control y betabloqueo con volumen creciente.
- Schiffers 2010 comprobado entero: las quince filas, la razón que pasa de 0,9 a 2,9 con p = 0,007 y los diez sujetos por brazo.
- El artículo publica medianas, y eso no se decía. Como con Castiglioni, ahora el texto lo dice y aclara que esas filas no entran en los recuentos.

## Ronda cuádruple AI (24 dic 2026)

- Berger 1989 comprobado en su PDF, que es la cita de la que más depende el artículo: la frecuencia de corte simpática entre 0,01 y 0,02 Hz, el retardo de 1,7 s, la pendiente de fase de 600 grados por hercio y la magnitud despreciable más allá de 0,15 Hz están tal cual.
- Su texto también dice que la respuesta vagal no tiene retardo, así que esa fila deja de apoyarse en una tesis de 1987 y pasa a apoyarse en el artículo leído.
- Dos cifras simpáticas que venían atribuidas a esa tesis, que no se consiguió, quedan marcadas como secundarias y el suplemento lo advierte.

## Ronda cuádruple AJ (24 dic 2026)

- El texto principal decía que las dos cifras de la tesis se dejaban al lado de las publicadas "porque se midieron a distintas tasas de estimulación", algo que no se puede sostener sin la tesis. Ahora dice que no se consiguió y que el argumento usa la cifra publicada.
- Las advertencias de trazabilidad del texto y las del suplemento vuelven a coincidir.

## Ronda cuádruple AK (24 dic 2026)

- Taylor 1998 comprobado: 7.335 y 21.526 en supino con atenolol, sin asterisco, y 18.927 a 37.928 en la banda respiratoria, con asterisco. Tal como lo cuenta el texto.
- Akbari 2014 comprobado: las dos filas y los ocho sujetos coinciden, y son medianas.
- Seis artículos publican medianas. Cuatro ya se declaraban como tales; Akbari y Fazeli no. Ahora el texto lo dice de los seis.

## Ronda cuádruple AL (24 dic 2026)

- Fazeli 2019 comprobado: las dos filas, los diez niños, las 11,8 semanas y los dos valores de p coinciden.
- Hallazgo: el artículo publica además su propio cambio relativo, 24,17 % y 13,00 %, que no es lo mismo que el cambio entre medianas que calcula la revisión, 19,7 % y 4,6 %. El texto ahora da las dos cifras y dice en qué se diferencian.

## Ronda cuádruple AM (24 dic 2026)

- Kingwell 1994 comprobado: los dieciséis sujetos sanos de 18 a 75 años y la ausencia de relación en unidades absolutas y normalizadas están tal cual, sin coeficiente publicado.
- Hallazgo útil: en ese mismo párrafo las dos medidas directas sí se correlacionan entre sí, 0,57. Eso responde de antemano a quien diga que el patrón de referencia es demasiado ruidoso. Añadido al texto y a la ficha.

## Ronda cuádruple AN (24 dic 2026)

- DeBeck 2010 comprobado en su PDF, y aquí había un error de bulto. El texto decía que, bajo los tres estímulos, la LF normalizada bajaba con respiración espontánea y no se movía con respiración pautada. Eso solo vale para el presor frío. Con ejercicio la LF normalizada sube en las dos condiciones, que es justo el caso a favor de la lectura simpática, y con hipoxia sube solo con respiración pautada.
- Corregido: el texto da ahora los tres estímulos por separado y las dos mitades de la conclusión de sus autores, la favorable incluida. La ficha también.

## Ronda cuádruple AO (24 dic 2026)

- Bolea 2014 comprobado: trece hombres, atropina y propranolol, y la frase sobre por qué sus autores leen la LF normalizada como marcador simpático está tal cual. Su Tabla I solo da dos condiciones de bloqueo, sin registro basal, así que sigue siendo cierto que se pudo leer pero no extraer.
- Paquete de envío revisado entero: carta, portada, seis palabras clave, cinco viñetas. Sin cambios.
- Corregido en el suplementario un error de la razón 3: decía que las correlaciones significativas eran casi todas con razones de bandas, y no es así. En el grupo simpático las únicas que suben con la medida directa son las dos razones LF/HF de Sayegh; los resultados significativos de Notarius en insuficiencia cardíaca van al revés, la potencia cae cuando sube la actividad simpática, que es lo que predice la retirada vagal.
- Además, el agrupamiento contaba como razón al recíproco 1/log10 PL de Notarius, que es potencia de una sola banda. Corregido el criterio y dicho en el texto.

## Ronda cuádruple AP (24 dic 2026)

- Kienzle 1992 comprobado entero: las ocho filas coinciden con su Tabla II, y los tamaños son los correctos, dieciséis con microneurografía de veintitrés pacientes. Cierto también que no se relaciona con fracción de eyección ni clase funcional.
- Añadido al recuento de prevalencia que las cifras de 2026 son las indexadas el día de la búsqueda, así que ese año está incompleto por los dos lados de la fracción. Un revisor lo habría pedido.

## Ronda cuádruple AQ (24 dic 2026)

- Craft 1995 comprobado hasta el detalle: 0,584 a 0,131 en el grupo mayor y 4,523 a 0,094 en el joven, con respiración guiada, y la Tabla 3 confirma que el bloqueo doble borra la diferencia por edad.
- Pomeranz 1985 leído otra vez en imagen. Las cinco cifras del texto están bien, pero el +47 % del propranolol en decúbito no lleva marca de significación en la tabla y los propios autores lo llaman inconsistente. Ahora se dice, porque apoyarse en esa cifra sin decirlo era un flanco abierto.
- Además quedaba en la ficha de Pomeranz una frase de la afirmación que se retiró en la ronda Z, la del supuesto desacuerdo entre su texto y su tabla. Borrada y sustituida por lo que sí se comprobó.

## Ronda cuádruple AR (24 dic 2026)

- Identificados tres PDF que no tenían capa de texto en la lista: Jokkel 1995, Martelli 2014 y Elstad 2011. Los tres ya estaban marcados como leídos enteros, así que los marcadores estaban bien.
- Error corregido: el texto decía que Jokkel bloqueó a dieciséis hombres sanos. Son ocho hombres y ocho mujeres de veinte a veinticuatro años. La ficha decía diez hombres, peor todavía. Importa porque el artículo sostiene en las limitaciones que los sexos nunca se han comparado dentro de una misma muestra.
- Esa limitación se afina ahora: la muestra de Jokkel está repartida por mitades y aun así no publica ningún análisis por sexo, que es justamente la forma del vacío.
- Comprobadas también sus cifras: 1458 ± 960 a 86 ± 122 ms², con error estándar como dice el artículo, y el 94 % que él mismo declara.

## Ronda cuádruple AS (24 dic 2026)

- Elstad 2011 comprobado: diez voluntarios sanos, cinco mujeres, y las medianas 21 (9 a 42) y 0 (0 a 0) están tal cual. Su intervalo es de Wilcoxon al 96 %, no al 95, y ahora se dice.
- Martelli 2014 comprobado contra su resumen: la LF no se correlaciona ni con la actividad nerviosa cardíaca ni con la sensibilidad barorrefleja, y el período cardíaco la supera. El matiz de que esa correlación aparece al juntar los dos grupos ya estaba declarado como límite.

## Ronda cuádruple AT (24 dic 2026)

- Repasadas todas las obras marcadas como no conseguidas o leídas solo en resumen, buscando afirmaciones que fueran más allá de lo que esa lectura permite. Casi todas son citas de encuadre que el resumen o el título sostienen.
- Tres sí pedían decir de dónde salen: la conclusión de Skyschally está en su título, los datos de Hopf vienen de su resumen, y los tres estudios excluidos lo fueron por lo que dice su resumen, no por haberlos conseguido enteros. El texto decía "tras conseguirlos", que no era exacto.

## Ronda cuádruple AU (24 dic 2026)

- Ronda del repositorio. Clonado limpio en otra carpeta y reconstruido entero desde cero: las comprobaciones pasan, los tres CSV de resultados salen idénticos byte a byte y el texto del documento de Word también. El paquete queda completo.
- El README decía que ninguna cifra del artículo está escrita a mano. No era del todo cierto: unas pocas parejas de antes y después sí lo están, porque la frase necesita la cantidad y no su cambio. Ahora lo dice, y dice también que una comprobación las contrasta con la tabla.
- Comprobado de paso que lo demás del README cuadra: tres guiones numerados y cuatro comprobaciones en R, y tres subgrupos llegan al umbral de cinco estudios.

### Ronda AV

Revisión cuádruple sobre el manuscrito, el suplementario y el repositorio.

- Figuras 3 y 4 revisadas como imagen: legibles, bien rotuladas y con una paleta azul/naranja segura para daltonismo. Sin cambios.
- Sección del modelo generativo leída con ojos ajenos al área: la ecuación está glosada en palabras llanas. Sin cambios.
- Barrido tipográfico de los dos .qmd (palabras repetidas, espacio antes de puntuación, espacios dobles): nada en la prosa.
- Las dos cifras del resumen contrastadas con los datos: el bloqueo beta llega a +193,5 % y el muscarínico suprime entre 77,6 % y 99,9 %. Las dieciséis filas muscarínicas humanas son todas reducciones, así que ni el resumen ni la frase del texto que habla de "reducciones" excluyen nada.
- Error encontrado en la extracción: el subgrupo mayor de Craft et al. (1995) que recibió atropina sola es de nueve personas, no de diez. El pie de la tabla de bloqueo único dice "n = 11 and 9 for young and old". Corregido en `data/blockade_extraction.csv`, con una nota que dice de dónde sale ese n, porque el artículo no da un tamaño propio para el espectro. Cambia la varianza de esa fila y el n que aparece en la tabla de extracción del suplementario; los porcentajes no se mueven.

### Ronda AW

Sin cambios. Cotejo de tamaños muestrales de toda la extracción contra los PDF: Schiffers (treinta mujeres repartidas por igual en tres grupos de diez), Fazeli, Akbari, Warren, Bernardi, Beckers, Cysarz (el desafío extraído es el de diez; el de siete no se extrajo), Taylor 1998 y 2001, y Randall coinciden. Los números de cita del documento y del suplementario resuelven al artículo correcto. Las 123 entradas de la bibliografía del manuscrito tienen año y no hay duplicados. Recuentos de la prosa verificados contra los datos: ocho estudios musucarínicos independientes, cuatro laboratorios en que la potencia sube con bloqueo beta y dos en que baja. Reconstrucción completa desde cero en 53 s, con el árbol de trabajo limpio.

### Ronda AX

- Requisitos de la revista revisados en los archivos ya generados: resumen bajo el límite, seis palabras clave, cinco viñetas de 68 a 82 caracteres.
- Abreviaturas: todas se definen en su primer uso.
- Extracción de Baumert et al. (2009) cotejada con la Tabla 3: los catorce coeficientes coinciden y n = 27 (ocho sanos, doce con depresión, siete con trastorno de pánico). La nota bibliográfica ya registraba que el resumen y la discusión dan -0,37 y 0,34 donde la tabla da -0,38 y 0,37, y que se tomó la tabla.
- Cambio: el párrafo decía que ninguno de los catorce coeficientes alcanza significación y daba los dos valores simbólicos con su p, pero callaba cómo leen eso los autores. Ahora dice que ellos los leen como una correlación moderada entre la complejidad del ritmo y el derrame de noradrenalina, y que su conclusión separa los dos tipos de medida. La distinción favorece al artículo y era suya, no nuestra.

### Ronda AY

- Figuras 1, 2 y 5 revisadas como imagen a tamaño completo. La 2 ya rotula los dos subgrupos de Craft como n = 11 y n = 9, así que la corrección de la ronda AV llegó hasta la figura. La etiqueta extrema "/1601" se lee bien y no se encima con nada.
- Tablas del .docx: las dos tablas reales salen con encabezado y todas sus columnas, y las referencias cruzadas resuelven.
- Cambio: el pie de la figura de prevalencia no decía que 2026 está incompleto. Quien solo mire la figura podía leer la caída de 91 a 78 como un descenso real. Ahora el pie dice que el último punto de cada serie es la parte de 2026 que PubMed tenía indexada el día de la búsqueda y que solo puede subir. El texto ya lo decía desde la ronda AP; faltaba en la figura, que viaja sola.

### Ronda AZ

- Carta de presentación, portada y archivo de declaraciones leídos enteros: correctos, y la declaración de uso de IA nombra la herramienta como pide la revista.
- Resumen leído en frío: las dos cifras que da siguen siendo las de los datos y el alcance ("en participantes sanos") es el correcto.
- Cambio en el repositorio: el guardián que compara las cifras escritas en la prosa con la extracción saltaba cualquier par con un número menor que diez, así que dejaba sin vigilar cuatro pares reales, entre ellos el de Craft (0,584 a 0,131) y el de Fontolliet (1441,0 a 0,9). Ahora solo se saltan las bandas escritas en hercios y los pares de años; la tolerancia sigue el tamaño de la cifra, y los pocos pares legítimos sin fila propia están nombrados con su fuente. Probado al revés: alterando una cifra, el guardián falla.

### Ronda BA

- Revisadas las cuatro comprobaciones en busca de más saltos silenciosos como el de la ronda AZ: los que quedan (años, columnas de identificador, bandas en hercios) están justificados. El suplementario no escribe cifras de antes y después, así que no le falta guardián.
- Cambio: las medias escritas en la prosa con su dispersión, veintitrés en total, no estaban vigiladas. Ahora cada una tiene que ser un valor de antes o de después de una fila de la extracción; veinte lo son, y las tres que no (dos intervalos RR de Bernardi y la LF de Craft tras propranolol solo, leída pero no extraída) quedan nombradas con su fuente. Probado al revés. El README se ajustó para decir exactamente lo que hacen los dos guardianes.

### Ronda BB

- Los coeficientes escritos en la prosa cotejados con la extracción de correlaciones: todos corresponden a una fila, salvo el 0,57 de Kingwell, que relaciona dos medidas directas entre sí y por eso no tiene fila; se verificó contra el artículo en la ronda AM.
- Randall et al. (1991) cotejado con el artículo: 2,68 ± 1,54 a 0,07 ± 0,06 en alta frecuencia, 2,45 ± 1,18 a 1,25 ± 0,92 en baja y 0,59 ± 0,52 tras propranolol, en seis perros. Coincide, y el párrafo dice con todas sus letras que en el perro el propranolol sí baja la banda baja.
- Cambio: el suplementario escribía a mano "dos de las cuales caen por debajo de 0,14", una afirmación que depende de los datos y que ningún guardián vigila, porque los dos guardianes leen el manuscrito. Ahora la frase calcula los dos valores (0,094 y 0,131) desde la tabla de efectos, así que no puede quedar obsoleta.

### Ronda BC

Barrido de las cifras escritas a mano en el suplementario.

- Los parámetros cinéticos que menciona el texto (1.200 y 600 grados por hercio, 1,7 s, 0,12 a 0,15 Hz, 80 %) son los de la tabla que va al lado y el párrafo existe justamente para decir de dónde viene cada uno. Sin cambio.
- Cambio 1: decía que una sola celda, la banda baja bajo bloqueo ganglionar, tiene dispersión exactamente cero. Hay una segunda, la banda baja de los corazones trasplantados de Bernardi, que vive en las filas de denervación. Ahora la frase acota la afirmación a las filas farmacológicas y nombra la segunda.
- Cambio 2: la potencia basal de 0,584 del grupo mayor de Craft estaba escrita a mano. Ahora se calcula desde la tabla de efectos.

### Ronda BD

Recuentos cotejados con los datos: 121 filas de bloqueo en 22 artículos de 21 primeros autores, 59 filas de correlación en 14 estudios y 12 conglomerados.

Cambio: el manuscrito decía que tres estudios independientes quedan en el grupo barorreflejo con el criterio de reposo aplicado. Son tres artículos, pero dos vienen del mismo grupo y la misma cohorte, así que son dos laboratorios independientes, que es justo lo que ya tabulaba el suplementario. La frase ahora cuenta artículos y laboratorios por separado en los dos grupos, con una función nueva en el preámbulo, de modo que la palabra "independiente" diga la verdad y los dos documentos concuerden.

### Ronda BE

Cambio: los métodos fijaban el umbral de agrupamiento en cinco estudios independientes sin decir nunca qué hace independiente a un estudio, y la ronda anterior mostró que la definición cambia la cuenta. Ahora los métodos dicen que la unidad es el laboratorio y la cohorte, no el artículo, y remiten a la tabla del suplementario que separa filas, artículos y conglomerados.

Revisado sin cambio: las cuentas del flujo de bloqueo ya usan el primer autor como unidad (22 artículos, 21 unidades), y el texto ya advierte en la sección de límites que Moak y Rahman vienen del mismo grupo.

### Ronda BF

Cambio: el párrafo decía que el artículo de 2009 en Cleveland Clinic Journal of Medicine es una reimpresión autorizada del de 2007 en Heart Rhythm, con el mismo coeficiente y la misma muestra de 98, y no citaba nada: ese artículo no estaba en la bibliografía. Lo busqué y existe (Moak y cols., vol. 76, supl. 2, S51-S59, doi 10.3949/ccjm.76.s2.11). La página de la revista muestra el mismo título, los mismos autores y el mismo coeficiente de 0,72, y lo publica en un suplemento que revisa los artículos clave del año, pero en ninguna parte dice "reimpresión" y el resumen no da la muestra. Así que agregué la entrada con marcador [R] y la frase ahora afirma solo lo que la página muestra, con el coeficiente calculado desde la extracción.

### Ronda BG

Cambio: la fecha de la búsqueda de prevalencia, el 7 de diciembre de 2026, estaba escrita a mano cinco veces en el manuscrito y una en el suplementario, sin nada que la atara al dato. Ahora un chequeo nuevo toma la fecha de prevalence_counts.csv, exige que aparezca en los dos documentos y falla si queda escrita cualquier otra fecha que no sea esa ni la del segundo intento de recuperación del 23 de diciembre. Probado al revés: con otra fecha en los datos, los tres avisos salen.

Revisado sin cambio: las tres cifras del resumen (77,6, 99,9 y 193,5) ya estaban vigiladas contra los datos, porque el resumen vive en el encabezado y no admite R en línea; la carta de presentación y la portada no llevan ninguna cifra que pueda quedar vieja; y los otros tres chequeos sí terminan con estado distinto de cero cuando algo falla.

### Ronda BH

Cambio: el repositorio llamaba "estudios no recuperados" a una tabla en la que nueve de las trece entradas sí se leyeron completas y no aportan filas porque publican medianas, direcciones de cambio o tablas como imagen. El resumen de los chequeos y la guía de datos ahora dicen lo que la tabla es: trabajos que cumplen los criterios y no aportan ninguna fila extraída, con cuántos se leyeron completos. El suplementario ya lo explicaba bien, así que el texto no cambió.

Revisado sin cambio: el riesgo de sesgo. Las dos cifras del párrafo se calculan desde los datos, los dos estudios con respiración pautada en todo el registro siguen siendo los de Taylor, y ninguna fila de la tabla reúne los tres controles que importan, como afirma el texto.

### Ronda BI

Dos cambios de claridad, vistos con el ojo del lector de otra área y del revisor del área. El texto hablaba de "esta coherencia" y de "la coherencia entre laboratorios" para decir que los hallazgos concuerdan, y en un artículo de variabilidad la coherencia es una cantidad espectral concreta, así que en ambos lugares dice ahora "concordancia"; la única coherencia que queda está dentro del título de un artículo citado. Y la función de transferencia aparecía por primera vez sin explicación: ahora se dice en la misma frase que mide cuánto de una entrada a cada frecuencia llega a la frecuencia cardíaca.

Revisado sin cambio: los demás términos del oficio se explican donde aparecen por primera vez, entre ellos la maniobra de Valsalva, la microneurografía, el desborde de noradrenalina y el primer momento de la serie.

### Ronda BJ

Cambio: las dos tablas de extracción del suplementario, la del bloqueo y la de las correlaciones, colgaban de un título sin una sola línea que las presentara, y eran las únicas del documento a las que el texto no remitía por su número. Ahora cada una tiene una frase que la nombra, dice cuántas filas y de cuántos primeros autores vienen, calculado desde los datos, y recuerda que las filas de un mismo conglomerado no son independientes.

Revisado sin cambio: los trece usos de "significativo" son todos estadísticos y remiten a lo que marca cada artículo; los verbos fuertes del texto están acotados, y en dos lugares se dice expresamente que la proposición se enuncia y no se demuestra; todas las referencias cruzadas resuelven y las únicas etiquetas sin remisión son las secciones que la revista exige.

### Ronda BK

Cambio: ninguna de las seis figuras llevaba texto alternativo, y el archivo que va a la revista es un .docx, donde ese texto es lo único que recibe quien usa un lector de pantalla. Cada figura tiene ahora una descripción propia, distinta del pie, y comprobé que las cinco del manuscrito llegan al campo de descripción de la imagen dentro del .docx.

De paso apareció algo del repositorio: el chequeo del pie de la primera figura leía la línea siguiente a la etiqueta, así que cualquier opción nueva en ese bloque lo rompía, y de hecho lo rompió. Ahora busca la línea del pie por su propia clave.

Revisado sin cambio: las demás tablas del suplementario sí tienen texto que las presenta y las nombra, después de la tabla, que es el estilo del documento.

### Ronda BL

Sin cambios. Las cuatro miradas recorrieron el manuscrito, el suplementario y el repositorio y no hallaron nada que corregir.

Editor: el paquete tiene los diecisiete archivos, las figuras salen a 320 puntos por pulgada en PNG y además en PDF vectorial, y el orden del final cumple lo que pide la editorial, con la declaración sobre inteligencia artificial como última sección antes de las referencias. La numeración de líneas no la pide la guía y la revista arma su propio PDF de revisión, así que el .docx va sin ella.

Revisor del área: la figura del bloqueo filtra lo que su pie declara, la de correlaciones dibuja huecas las filas que no cumplen el criterio de reposo en vez de descartarlas, y la varianza del lnRR está implementada en la forma pareada correcta, con rho como argumento y no como valor escondido.

Lector de la revista: todas las tablas tienen ahora texto que las presenta, y las referencias cruzadas resuelven.

Lector de otra área: la ecuación del modelo generativo se explica en palabras en la misma línea, y el lnRR se define donde aparece por primera vez.

### Ronda BM: consistencia y auditabilidad (24 dic 2026)

Revisión pedida sobre la consistencia interna de las cifras y sobre si un
lector puede rastrear cada una hasta su fuente.

**Tamaños muestrales.** Los diecinueve tamaños escritos en palabras se
cotejaron con la extracción: Niewinski 10, Clemson 7, Kingwell 16, Tygesen 15
y el resto coinciden. La frase "ocho animales por grupo" corresponde a Silva
et al. 2009, no a Beckers, que trabaja con cuatro y cinco ratas; está bien
atribuida en el texto.

**Cifras del texto.** Ninguna de las dieciséis obras no recuperadas sostiene
una cifra del artículo: las únicas cifras junto a esas citas son 0,1 Hz, que
es la frecuencia nominal de la banda y se apoya en otras fuentes. Los
porcentajes escritos a mano son de dos clases, los del resumen (controlados
contra los datos por un chequeo, porque viven en la cabecera) y los citados de
un artículo que no aporta fila. La declaración de disponibilidad decía que
*todo* porcentaje se calcula al renderizar, lo que no era cierto; ahora
distingue los derivados de los citados y nombra el chequeo del resumen.

**Trazabilidad.** Las dos tablas de extracción no tienen ni una celda vacía de
ubicación ni de DOI (121 y 59 filas). Las otras cuatro tablas trazan por su
propia vía: la de cinética declara en `verified_in` las dos filas atribuidas a
una tesis no recuperada y las marca secundarias, la de prevalencia guarda la
consulta literal, el filtro, la base y la fecha, y la de riesgo de sesgo se
enlaza por `study_id`. El repositorio es público y la URL del artículo apunta
al nombre actual; los dos archivos de licencia que la declaración promete
existen (MIT y CC BY 4.0).

**Lo que estaba mal.** El README del paquete decía 129 referencias y unas
20.000 palabras; la bibliografía tiene 130 desde que se añadió la entrada de
Cleveland Clinic y el cuerpo llega a 21.519 palabras hasta las referencias. El
recuento de referencias quedó controlado por un chequeo contra la
bibliografía, con su control negativo, para que no vuelva a quedarse atrás.
Los comandos del README existen todos como objetivos del Makefile y
`make submission` depende del suplemento y de las figuras, así que el paquete
no puede quedar a medias.

### Cruce con STATE y SPARK (26 dic 2026)

Cuatro correcciones, ninguna cambia una cifra ni la tesis.

**Cita de STATE.** El texto lo citaba como prueba general de no separabilidad.
Su resultado vale con tasas iguales y sin acoplamiento; con tasas distintas o
con acoplamiento la reconstrucción es posible en principio si el modelo y los
pesos se conocen de antemano. El texto ahora dice las dos cosas y por qué no
chocan con la proposición.

**Transitorio.** El texto daba a entender que el curso temporal basta para
separar las ramas. Un cambio sostenido se ve igual venga de la rama que venga,
así que las constantes de tiempo tienen que venir de fuera del registro. Queda
dicho en la predicción, en la sección de identificación y en su tabla.

**Dos descuidos.** El corte simpático es de fuente primaria y solo el vagal es
secundario, como ya decían la sección de cinética y las limitaciones. Y "the
next section" apuntaba a una sección anterior; ahora es una referencia cruzada.

### Última revisión de consistencia y auditabilidad (26 dic 2026)

Se rehízo todo desde una copia limpia del repositorio y se leyó de corrido el
manuscrito, el suplemento y los archivos del paquete contra las tablas. Ninguna
cifra de resultados cambia.

**Fechas de búsqueda.** El manuscrito decía que todas las búsquedas fueron el 7
de diciembre, pero `search-log.md`, que es público, registra una segunda
búsqueda el 18 y una ampliación de la bibliografía el 22. Los métodos ahora lo
dicen, con los estudios que entraron por esa vía, el protocolo lo registra
como desviación y el chequeo de fechas admite esos dos días y ninguno más.

**Descuidos del texto.** Eran cuatro los estudios excluidos por su resumen, no
tres. El retraso simpático se daba como 1,7 a 3 s aunque el suplemento dice que
el argumento usa solo el valor primario, 1,7 s. Las correlaciones de -0,41 a
-0,60 y los tres nulos de spillover valen en reposo, y ahora lo dicen. El texto
alternativo de la figura 5 describía otra serie y decía que ninguna baja.

**Suplemento.** La lista de estudios con medianas incluía uno sin fila (Elstad)
y omitía tres que sí la tienen (Schiffers, Akbari, Fazeli). La tabla de
correlaciones muestra ahora de dónde se leyó cada fila, y la de ejemplos de
prevalencia, su DOI.

**Paquete.** El README repetía 129 entradas y 127 DOI más abajo; son 130 y 128.
`declarations.md` ubicaba mal la declaración de interés intelectual, y la carta
decía que cada fila lleva página o tabla cuando algunas llevan sección.

**Chequeos nuevos.** Los dos recuentos del README contra la bibliografía, y que
el DOI de cada fila extraída tenga entrada.

**Sin comprobar aquí.** `make check-references` necesita Crossref, que este
entorno no alcanza.
