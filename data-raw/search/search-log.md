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

### Resultado de la verificación de Cacioppo 1994

Las celdas de HF se leyeron dos veces, en consultas separadas, y coincidieron en
ambas: Tabla 1 (basal posinfusión) da 6,68 (0,30) salino, 1,08 (0,27) atropina,
7,08 (0,40) metoprolol y 1,61 (0,24) doble; Tabla 2 (medias por postura y
bloqueo), columna de sentado, da 6,58 (0,35), 1,11 (0,23), 7,08 (0,34) y 1,73
(0,20). Se extrajo la columna de sentado de la Tabla 2 porque es un registro
estacionario de tres minutos en sedestación, que es lo que pide el criterio de
reposo; la postura del basal posinfusión no se declara.

El estudio entra como cuarto estudio muscarínico independiente del estrato
farmacológico, con tres salvedades anotadas en el archivo de extracción. La
primera: las cifras provienen de la capa de texto del PDF, no del ejemplar
impreso, y quedan marcadas `text_layer_only_pending_print_check`. La segunda:
la asignación sentado/de pie en la Tabla 2 se infiere del orden de las filas,
porque las filas no llevan rótulo explícito. La tercera: el control es el día de
salino, no una medición previa al fármaco en el mismo día, lo que ya figura en
`flag`.

Con el estudio incorporado, el rango de supresión muscarínica en LF y HF no
cambia (97,1 % a 99,9 %): la supresión por atropina es del 99,6 %, dentro del
rango existente. El metoprolol aumenta la potencia de HF un 64,9 %, también
dentro del rango. El umbral preespecificado de cinco estudios sigue sin
alcanzarse, de modo que no se publica estimador combinado.

### Rastreo de la fuente primaria del corte simpático

Berger, Saul y Cohen (1989, *Am J Physiol* 256:H142-H152) es la fuente a la que
Quigley et al. 2024 atribuye las frecuencias de corte. El texto completo sigue
sin recuperarse: la APS lo mantiene tras muro de pago y el enlace del DOI
devuelve error. Sí se leyó el resumen, que confirma tres cosas: el nodo
sinoauricular responde como filtro pasa-bajos a las fluctuaciones de ambas
ramas; para las simpáticas la esquina es mucho más baja que para las vagales; y
la vía simpática lleva un retardo puro de alrededor de 1,7 s. El resumen añade
que las características del filtro dependen del nivel medio de tono.

Consecuencias para la extracción. El retardo simpático de 1,7 s pasa de
`secondary` a `primary`, porque consta en el resumen de la fuente primaria y no
solo en la guía que lo cita. Se añade una fila
`corner_frequency_ordering` con la ordenación de las dos esquinas, también
`primary`. Los intervalos numéricos (0,01-0,02 Hz y 0,12-0,15 Hz) siguen siendo
`secondary` y la entrada de Berger 1989 sigue en la lista de no recuperados, con
lo que falta acotado a esas dos cifras.

También se revisó la tesis doctoral de Berger (MIT, 1987), accesible en texto
completo, pero la copia disponible no incluye el capítulo de resultados de las
funciones de transferencia, de modo que no sirve para cotejar los intervalos.

### Método de Cacioppo 1994, leído para el riesgo de sesgo

Participaron 13 mujeres jóvenes sanas, estudiantes de pregrado, de 22,5 años de
media (EEM 0,8); dos abandonaron por efectos adversos de la atropina y una tuvo
problemas técnicos, de modo que completaron 10, que es la n de la extracción. El
orden de los días de fármaco se contrabalanceó entre días y sujetas. La
respiración se midió con respirómetro de galga, sin pautarla. El periodo
cardíaco intrínseco se derivó de la condición de bloqueo doble. Cada postura,
sentada y de pie, se registró tres minutos tras medio minuto de acomodación.

Dos consecuencias. La primera: el método confirma por su cuenta que la Tabla 2
contrasta un registro sentado de tres minutos con uno de pie, que es lo que
sostiene la extracción de la columna de sentado; lo que sigue descansando en el
orden de las filas es cuál de las dos columnas es cuál. La segunda: la muestra
es íntegramente femenina, así que la afirmación del capítulo de agenda de que
"casi no hay mujeres" era falsa y se corrigió. El vacío real es que ningún
estudio compara los dos sexos dentro de una misma muestra, y que la composición
por sexo de los demás estudios no se extrajo.

### Los tres artículos que bloqueaban el capítulo de validez concurrente

Baumert et al. 2009 (*Am J Physiol Heart Circ Physiol* 297:H674-H679) se
localizó en resumen a través del repositorio institucional de SAHMRI. El
resultado apoya la conclusión del capítulo en lugar de amenazarla: en 27 sujetos
(8 sanos, 12 con depresión, 7 con trastorno de pánico) no hay diferencias entre
grupos ni en HRV ni en spillover cardíaco de noradrenalina, y los índices
estándar no correlacionan con el spillover. Solo dos medidas de dinámica
simbólica se asocian, y en el límite: r = -0,37 (p = 0,05) y r = 0,34
(p = 0,06). Los autores concluyen que la mayoría de los índices reflejan
actividad vagal. Las tres filas entran en la extracción de correlaciones con
`meets_rest_criterion = UNCLEAR`, porque el resumen no declara la postura, y con
n = 27 pendiente de confirmar en el texto completo, que sigue tras muro de pago.

Kienzle et al. 1992 (*Am J Cardiol* 69(8):761-767, PMID 1546651) no tiene
resumen disponible; se confirmó la cita exacta y nada más. Tygesen et al. 2001
sigue igual: sin resumen y tras el muro de pago de Elsevier. Esos dos siguen
siendo el riesgo de sesgo del capítulo.

## 18 de diciembre — revisión de Maki et al. 2023 y quinto estudio de bloqueo

Buscando estudios de bloqueo abiertos en PMC apareció la revisión integrativa de
Maki, Goodyke, Rasmussen y Bronas (*J Cardiovasc Nurs*, PMC10684820): diecinueve
estudios de manipulación farmacológica de 2002 a 2022, once en humanos y ocho en
roedores, de 3371 resultados iniciales. Dos consecuencias.

La primera es que su conclusión coincide con la de esta revisión y es anterior:
la potencia LF no debe leerse como modulación simpática directa y el cociente
LF/HF no es balance simpaticovagal. Queda citada en el @sec-discusion como sexto
precedente que estrecha el reclamo.

La segunda es que su tabla de estudios incluidos es una lista de candidatos que
esta revisión no tenía. Ninguno de los once estudios humanos que nombra estaba en
la tabla de extracción. Se verificó uno por uno contra el repositorio y quedaron
registrados en `unretrieved_studies.csv` con lo que falta de cada uno y por qué
no se pudo recuperar. Varios son antimuscarínicos orales periféricos
(oxibutinina, tolterodina) o reportan solo unidades normalizadas, de modo que no
sirven para la razón de potencias aunque se recuperen.

De esa lista se pudo recuperar uno. Castiglioni, Parati, Di Rienzo, Carabalona,
Cividjian y Quintin, *J Physiol* 589(2):355-369 (PMC3043538), está en acceso
abierto y tabula VLF, LF, HF y la desviación estándar del RR en supino bajo
atropina 40 µg/kg, propranolol 200 µg/kg y clonidina 6 µg/kg, en nueve médicos
sanos varones. La tabla 1 está en **medianas con el error estándar de la
mediana**, no en medias, así que se agregó la columna `center` a la extracción:
la razón queda como descripción y el estudio no entra en el recuento de cuatro ni
en ninguna estimación agrupada. La dirección sí es utilizable y refuerza el
argumento del @sec-bloqueo: la atropina suprime el 99,3 % de la LF y el 99,8 % de
la HF, mientras el propranolol **aumenta** la LF un 34,7 % y la HF un 147,5 %.

El mismo artículo trae el dato más desfavorable a la proposición: la clonidina
reduce la LF un 48,4 %. Queda extraído con `intervention = central_sympatholytic`
y declarado en el @sec-bloqueo y en el @sec-limitaciones en lugar de omitirse.

El año de la revista para Castiglioni se tomó de la línea de cita de PMC, que
imprime 2010 como año en línea; el volumen 589(2) corresponde a 2011 y así se
cita. Lo mismo con Maki, que PMC fecha en 2023 con el número 39(1). doi.org,
api.crossref.org y el servicio REST de Europe PMC están fuera de alcance desde
aquí, de modo que ninguno de los dos años se pudo confirmar contra Crossref.

## 18 de diciembre — intento de repetir la jugada en el brazo de correlaciones

La ruta que funcionó para el bloqueo fue buscar revisiones y minar su tabla de
incluidos, así que se probó lo mismo con las correlaciones entre índices de HRV y
medidas directas de actividad simpática. No dio nada. La revisión sistemática más
reciente que apareció, Ooi et al., *Biomed Eng Online* 23:23 (2024), PMC10880234,
revisa diecinueve estudios de función autonómica no invasiva en hipertensión,
pero relaciona los índices con rigidez arterial y grosor íntima-media, no con
microneurografía ni con derrame de noradrenalina. Sus tres estudios de HRV no
sirven. Queda anotado para no repetir la búsqueda con las mismas palabras.

## 18 de diciembre — referencias exactas de los once candidatos

Se leyó la lista de referencias de Maki et al. 2023 para no dejar los candidatos
anotados solo por apellido y año. Diez de los once quedaron con revista, volumen,
página y DOI en `unretrieved_studies.csv`; el undécimo, Silva et al. 2009, quedó
cortado en el extracto y sigue sin referencia completa.

Corrección de lo anotado antes: tres de los candidatos no están tras editorial
sino en acceso abierto —Karmakar et al. 2011 (*Biomed Eng Online* 10:17),
Miyabara et al. 2017 (*Front Physiol* 8:10) y Tan et al. 2009 (*J Physiol*
587:3929)—, pero ninguno publica potencia espectral: el primero reporta SD1 y SD2
del plot de Poincaré, el segundo medidas simbólicas en ratas y el tercero
propiedades fractales. Por eso no pueden entrar en la razón de potencias y su
campo `blocked_by` se corrigió para no atribuir a la editorial lo que es una
cuestión de desenlace.

Los dos que sí reportan potencia absoluta siguen tras editorial: Bolea et al.
2014 en IEEE Xplore y Schiffers et al. 2010 en Springer.

## Los dos PDF que Matías consiguió: uno extraído, uno cerrado

**Fecha:** 18 de diciembre de 2026.
**Por qué:** dos de los once candidatos de la revisión de Maki estaban tras una
barrera de pago y no se podían recuperar desde aquí. Matías los bajó y los pasó.

**Schiffers et al. 2010** (*World J Urol* 28(5):651-656). Extraído: 15 filas,
tres brazos paralelos de diez mujeres jóvenes sanas (placebo, tolterodina ER
4 mg, tolterodina ER 8 mg), ECG de diez minutos en supino antes y cuatro horas
después de la dosis. La tabla 1 viene en medianas con rango intercuartil, así
que las filas llevan `center = median` y `disp_type = IQR`, con el ancho
Q3 − Q1 en la columna de dispersión; no entran en el recuento de k ni en los
rangos publicados. Con 8 mg la HF cae 72,7 % y la LF sube 42,9 %, y el cociente
LF/HF que reporta el propio artículo pasa de 0,9 a 2,9 (p = 0,007). El brazo
placebo baja por su cuenta entre 14,9 % y 36,4 % en las mismas cuatro horas:
el caveat queda declarado en el capítulo 3. Marcas: antimuscarínico oral
periférico, no atropina intravenosa; grupos paralelos, no cruzado; muestra
íntegramente femenina.

**Bolea et al. 2014** (IEEE EMBC 2014:3252-5). Leído completo, **no extraíble**.
Su única tabla compara dos condiciones construidas —supino con propranolol
contra de pie con atropina— en medianas con cuartiles y unidades adimensionales;
los valores de control frente a bloqueo están solo en la figura 3, y la regla de
no leer cifras de gráficos lo deja fuera de los datos. Su fila en
`unretrieved_studies.csv` queda cerrada con `blocked_by = "figures only; the
paper was read"`. El texto sí se usa en el capítulo 3: el bloqueo parasimpático
redujo significativamente la potencia LF y la HF mientras el simpático solo
cambió una de las entropías, y los autores leen la LF normalizada como marcador
simpático porque resultó más baja tras propranolol que tras atropina —una
comparación entre dos fármacos, no contra el control, sobre un cociente cuyo
denominador la atropina destruye.

**Queda para él:** nada de estos dos. Los nueve candidatos restantes de la lista
de Maki siguen sin recuperar.

## Miyabara et al. 2017: leído completo, cerrado por la misma razón que Bolea

**Fecha:** 18 de diciembre de 2026.
**Por qué:** su fila decía "open access but reports no spectral power", pero el
resumen anunciaba que "se seleccionó el componente VLF", así que la fila y el
resumen se contradecían. Valía la pena abrirlo.

**Qué tiene.** Cinco bloqueos en ratas Sprague-Dawley despiertas y sin
restricción, seis por grupo, con catéter en vena femoral: metilatropina
0,5 mg/kg, metoprolol 1 mg/kg, la combinación, prazosina 1 mg/kg y hexametonio
10 mg/kg. Treinta minutos de basal y sesenta de seguimiento hasta el pico del
efecto. Mide índices clásicos (meanNN, cvNN, RMSSD, VLF, LF, HF) y de dinámica
simbólica (FWSHANNON, POLVAR3).

**Por qué no es extraíble.** Su tabla 1 solo define los parámetros y sus
unidades. Su tabla 2 publica direcciones de cambio con símbolos (++, +, 0, −,
−−), no cifras. Los valores están en la figura 2. Misma situación que Bolea:
leído completo, cerrado para los datos. Fila actualizada a `priority = closed`.

**Lo que sí aporta, y va al capítulo 8.** La potencia VLF cae bajo los cinco
bloqueos —muscarínico, β1, ambos, α1 y ganglionar— y el texto lo dice cinco
veces por separado, una por fármaco, además de la tabla. Un índice de
variabilidad que baja se retire la rama que se retire no está indexando una
rama. El patrón reaparece así en otra especie y en índices no lineales, que es
justo lo que el argumento de invariancia a la locación predice.

**Cuidado con este artículo.** Tiene contradicciones internas: el texto dice que
el metoprolol no alteró significativamente la FC media mientras la tabla y la
discusión dicen que la bajó; dice que la prazosina bajó la FC mientras la
discusión dice que la subió; y describe POLVAR3 como "fuertemente disminuido"
bajo el bloqueo doble mientras la tabla lo marca como aumento. Por eso el
capítulo se apoya solo en la VLF, que viene corroborada por separado, y declara
la contradicción en vez de ignorarla.

## Silva et al. 2009: la referencia que faltaba, y está en acceso abierto

**Fecha:** 18 de diciembre de 2026.
**Por qué:** era el único candidato de la lista de Maki sin revista ni DOI en
`unretrieved_studies.csv`. La referencia no se había podido casar con la lista
del review.

**Qué es.** Silva GJJ, Ushizima MR, Lessa PS, Cardoso L, Drager LF, Atala MM,
Consolim-Colombo FM, Lopes HF, Cestari IA, Krieger JE, Krieger EM. *Critical
analysis of autoregressive and fast Fourier transform markers of cardiovascular
variability in rats and humans*. Braz J Med Biol Res 2009;42(4):386-396,
doi 10.1590/S0100-879X2009000400012, PMID 19330268. **En SciELO, acceso
abierto**, no tras muro de pago: la fila estaba mal clasificada.

**Cómo se encontró.** Buscando el protocolo (metilatropina más propranolol en
rata) en vez del apellido. El identificador S0100-879X2009000400012 que salió en
los resultados fijó revista, año y número, y una segunda búsqueda acotada a
scielo.br dio el artículo.

**Por qué no es extraíble.** Sus tablas 3 y 5 están publicadas como imagen, así
que las cifras por banda no se pueden leer como texto. El texto sí da los
contrastes. Fila cerrada con `blocked_by = "tables published as images; the
paper was read"`.

**Lo que aporta, y va a los capítulos 3 y 12.** En ratas Wistar despiertas, ocho
por grupo: la potencia **absoluta** de LF y HF no cambió bajo metilatropina ni
bajo propranolol (p = 0,363 y p = 0,150, por AR y por FFT), aunque la
metilatropina sí acortó el intervalo de pulso. La **HF normalizada**, en cambio,
aumentó bajo propranolol (p < 0,001) y cayó bajo metilatropina, y el LF/HF subió
tras la metilatropina por FFT mientras quedaba inalterado por AR. Los autores
cifran en 43 % el desacuerdo global entre ambos métodos.

Es el único caso del corpus en que la potencia absoluta no cae bajo bloqueo
muscarínico, así que corre en contra del capítulo 3 y queda declarado en el 12;
con n = 8 el estudio tiene poca potencia para detectar la supresión. Y a la vez
es el apoyo más limpio al argumento del cociente: en el mismo registro, lo
normalizado se mueve y lo absoluto no.

**Pendiente:** los cinco candidatos restantes (Elstad 2011, Cysarz 2015,
Akbari 2014, Fazeli 2019, Beckers 2006) siguen tras muro de pago.

## Clemson et al. 2022: la mejor tabla del corpus, y no venía de ninguna lista

**Fecha:** 18 de diciembre de 2026.
**Cómo apareció:** buscando copias abiertas de Elstad 2011. Entre los resultados
salió dos veces un artículo de Frontiers in Network Physiology que no estaba en
ninguna lista previa. Se abrió por curiosidad y resultó ser un estudio de bloqueo.

**Qué es.** Clemson PT, Hoag JB, Cooke WH, Eckberg DL, Stefanovska A. *Beyond the
baroreflex*. Front Netw Physiol 2022;2:891604, doi 10.3389/fnetp.2022.891604.
Acceso abierto. Siete voluntarios sanos (seis varones), 29,4 ± 2,3 años, salino,
atropina 0,04 mg/kg iv, propranolol 0,2 mg/kg iv y bloqueo doble; cinco minutos
de respiración espontánea y cinco de respiración pautada a 15 por minuto.

**Lo que trae la tabla 1** (medianas con percentiles 75 y 25, respiración
espontánea), potencia total del intervalo RR en ms²:

| Condición | Mediana |
| --- | --- |
| Salino 1 | 2153 |
| Salino 2 (otro día) | 2241 |
| Atropina | 14 |
| Propranolol | 4647 |
| Bloqueo doble | 11 |

Es decir: −99,3 % bajo atropina, **+115,8 % bajo propranolol**, −99,5 % bajo
bloqueo doble, y +4,1 % entre los dos controles con salino. El segundo control es
lo que vuelve interpretable al primero: la medición es estable entre días, así
que el aumento bajo propranolol no es deriva. Y el bloqueo doble en 11 ms² frente
a la atropina sola en 14 dice que, una vez retirado el vago, retirar también el
simpático ya no cambia nada.

**Extraído:** cuatro filas `CLE22-*`, `center = median`, `disp_type = IQR` con el
ancho de los percentiles. No cambia k, porque los filtros `center == "mean"` lo
excluyen del recuento. Fila de riesgo de sesgo agregada.

**Límites declarados en el capítulo 3:** con n = 7 y estadística de medianas el
artículo marca como significativas solo la diferencia entre atropina y
propranolol y la del bloqueo doble frente al salino, no la caída ni el aumento
por separado; y publica potencia total, sin descomponer en bandas. La postura no
se declara en el artículo, así que la fila lleva `posture = not_reported`.

**Lo que esto cambia.** El resumen decía que el betabloqueo aumenta la potencia
"hasta un 77 %"; ahora añade que en un estudio con medianas el propranolol la
duplica. Y el capítulo 10 ya no puede decir que los once candidatos de Maki
sigan todos sin recuperar: uno extraído, tres leídos y cerrados, dos sin potencia
espectral, cinco tras muro de pago.

**Nota sobre muros de pago.** Entre los resultados de Elstad 2011 apareció una
copia del PDF subida al sitio de un laboratorio. No se descargó: rodear el muro
de pago por una copia de terceros no corresponde. Los cinco que quedan son los
que Matías puede bajar por la biblioteca de la UMAG, como hizo con los dos
anteriores.

## Las citas que faltaban en el capítulo 4

**Fecha:** 18 de diciembre de 2026.
**Qué se encontró.** El capítulo 4 nombraba cinco estudios en prosa —Sayegh,
Moak, Rahman, Notarius y Goldstein— sin citarlos; solo Baumert llevaba cita. Son
afirmaciones verificables que un revisor pediría referenciadas. Cuatro ya tenían
clave en la bibliografía y ahora la usan. Moak 2007 no la tenía: se verificó en
PMC2204059 y se agregó (Heart Rhythm 2007;4(12):1523-1529,
doi 10.1016/j.hrthm.2007.07.019, PMID 17997358).

Los otros siete estudios del brazo de correlación (Asghar, Bari, DeBeck,
Kingwell, Marchi, Pagani, Valenza) aparecen solo en la tabla de extracción, que
lleva sus DOI, y no se nombran en prosa, así que no necesitan clave.

## Un hallazgo fuerte que todavía no se puede citar

**Fecha:** 18 de diciembre de 2026.
**Qué es.** "Heart rate variability and muscle sympathetic nerve activity
response to acute stress: the effect of breathing", Am J Physiol Regul Integr
Comp Physiol, doi 10.1152/ajpregu.00246.2009, PMID 20410469, PMC5017870. Doce
varones sanos en semisupino, con MSNA del peroneo y ECG registrados en continuo.

**El dato.** En reposo, controlar la respiración **bajó la potencia LF** (en ms²
y en unidades normalizadas, p = 0,01 y p = 0,04) mientras **la MSNA no cambió**.
Mismos sujetos, mismo registro, al mismo tiempo. Es una disociación directa: el
índice se mueve con la respiración y el tráfico simpático real no. No reporta
correlaciones en reposo, así que no aporta una fila al brazo de correlación, pero
el contraste vale para el capítulo 4.

**Por qué no está en el texto todavía.** No se pudo verificar la lista de autores.
La página del editor rechazó la descarga, PubMed devuelve una página vacía a
través de WebFetch, y la copia de PMC a la que se llega no trae portada ni
sección de autores; solo el agradecimiento (Hubenig, Hartley) y la nota de
financiamiento (M. K. Stickland). El proyecto no inventa referencias, así que el
hallazgo queda registrado aquí y entra al capítulo 4 cuando alguien con acceso a
la biblioteca confirme los autores. El DOI y el PMID ya están.

## 18 dic 2026 — Los seis PDF que envió el autor

Los cinco estudios que seguían tras muro de pago, más uno del brazo de correlación cuya lista de autores faltaba, llegaron como PDF enviados por el autor. Se leyeron los seis completos.

**Cysarz et al. 2015, *Physiol Meas* 36:643. Extraído.** Reanálisis del protocolo de atropina de Pagani y Montano, diez jóvenes sanos, dos dosis en bolo: 2 y 15 µg/kg. La Tabla 1 publica medianas con cuartiles de RR, SDNN, ln(LF), ln(HF) y ln(LF/HF) para reposo y ambas dosis. Seis filas nuevas, tres por dosis, en escala logarítmica como Cacioppo. Con la dosis alta la potencia LF queda dividida por 133 y la HF por 469. Con la dosis baja, que es vagomimética, la LF baja de forma significativa mientras la HF no se mueve. No reporta postura y la respiración fue espontánea. Su fila de no recuperables se eliminó, porque un estudio extraído deja de ser no recuperable.

**Beckers et al. 2006, *Clin Exp Pharmacol Physiol* 33:431. Extraído, y es la objeción más seria del corpus.** Trece ratas Wistar macho, tres bloqueos con basal propia cada uno: propranolol 4 mg/kg, fentolamina 10 mg/kg y atropina sulfato 1 mg/kg, todos intravenosos. La Tabla 2 publica medias con desviación estándar de la potencia absoluta en ms², un detalle que casi ningún estudio humano da. Doce filas nuevas. El bloqueo colinérgico reproduce el patrón humano, pero el propranolol **reduce** la potencia LF un 69,9 % de forma significativa, al revés que en el humano. Primer estudio animal del estrato farmacológico, de modo que el recuento de estudios independientes pasó a hacerse por intervención y por especie: contados juntos, el subgrupo muscarínico habría parecido alcanzar el umbral de cinco mezclando una rata con cuatro humanos. El capítulo de bloqueo gana una sección sobre la rata, el de generalización acota la extrapolación y el de limitaciones declara la objeción.

**Akbari et al. 2014, *Clin Auton Res* 24:167. Extraído.** Ocho varones jóvenes sanos, cruzado y a doble ciego, oxibutinina oral 2,5, 5 y 10 mg contra placebo, HRV en supino cada media hora durante dos horas. No publica potencia espectral absoluta, como decía su fila, pero sí SDNN en ms con medianas y cuartiles, que la fila no recogía. Dos filas nuevas, la dosis de 10 mg y el placebo. El SDNN sube en los cuatro brazos a lo largo de las dos horas, sin orden de dosis respuesta, así que el estudio mide la deriva del reposo supino y no el fármaco. Entra al manuscrito como argumento de diseño.

**Fazeli et al. 2019, *J Pediatr Urol* 15:642.e1. Extraído con reservas.** Diez niños con vejiga hiperactiva, mediana de 11,8 semanas de oxibutinina oral, cohorte antes y después sin brazo control. La tabla resumen publica HF y potencia total en ms²/Hz con medianas y rango intercuartil. Dos filas nuevas. HF baja un 19,7 % (p = 0,047) y la potencia total no cambia. Muestra pediátrica, dosificación crónica y sin control: las tres reservas quedan en las marcas de las filas.

**Elstad et al. 2011, *J Hypertens* 29:1327. Leído completo, no extraíble.** Diez sanos en supino, propranolol 0,2 mg/kg y luego atropina 0,04 mg/kg. La Tabla 2 publica la potencia LF del RR como mediana de Wilcoxon con intervalo de confianza del 96 %: 21 unidades de 10⁻⁴ s² en reposo, 0 tras el bloqueo doble, con intervalo de 0 a 0. Al redondeo del artículo la cantidad desaparece, así que no hay razón que calcular y la fila no entra en los datos. El dato sí entra en el texto como el suelo del efecto. Su fila de no recuperables queda cerrada con el motivo.

**DeBeck et al. 2010, *Am J Physiol Regul Integr Comp Physiol* 299:R80. Autores verificados.** Ya estaba en el brazo de correlación con una fila; lo que faltaba era la lista de autores, que ningún buscador accesible devolvía. Son DeBeck, Petersen, Jones y Stickland. Con la clave ya en la bibliografía, el capítulo de validez concurrente puede por fin escribir el hallazgo que importa: pautar la respiración a veinte ciclos por minuto no alteró la MSNA y sin embargo bajó la LF normalizada de forma significativa, y los propios autores recomiendan cautela al usarla como marcador simpático.

Con esto quedan veinticuatro filas en el archivo de no recuperables y ningún estudio del lote original de Maki sigue tras muro de pago.
