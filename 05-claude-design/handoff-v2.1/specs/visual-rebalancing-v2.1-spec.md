# HCS Logic — Visual Rebalancing v2.1 — Spec

Fase: **dirección aprobada y saneada en la Fase V2.1-0 (3 ago 2026), pendiente de aplicar.**
Fuente: `HCS Logic - Rebalancing v2.dc.html` (turno 2 = v2.1).
Base congelada intacta: `HCS Logic - Home Commercial - Visual Design Approved v1.dc.html`. **El Home no se ha modificado.**

Este documento es la fuente de verdad del diseño del Home. Se lee junto con:
`v2.1-responsive-decisions.md` · `v2.1-tokens-inventory.md` · `v2.1-assets-inventory.md` · `v2.1-launch-blockers.md` · `v2.1-implementation-plan.md`.

## Saneamiento aplicado en la Fase V2.1-0

| # | Corrección | Apartado |
|---|---|---|
| 1 | Eliminado el bloque duplicado de §6 y §7, y la validación del Hero copiada por error dentro de Convergencia | §6, §7 |
| 2 | Eliminada la versión obsoleta de Normalización (dos columnas, conectores y panel *Campos en común*). Versión canónica: tabla de seis registros con cabecera Quién · Cuándo · Qué pide · Estado | §7 |
| 3 | ~~Fijado qué entra en el Home: solo el estado final (Resultado)~~ — **revertido en la resolución de aprobación (R6):** los tres estados se ejecutan dentro del Home, en un escenario compacto con nueve reglas de comportamiento | §7 |
| 4 | Corregido §8: `caso-03-mejora.png` **no** se conserva | §8 |
| 5 | §23 actualizado con el copy aprobado. No queda copy pendiente | §23 |
| 6 | Corregidas las rutas reales del paquete y marcada `home-inferior-contexto.png` como captura desactualizada | §12, §13 |
| 7 | Documentado que las vistas de 1440 escaladas son artefactos de revisión, con el código que lo demuestra | §13 |
| 8 | Convergencia reclasificada de riesgo **Medio** a **Alto** | §25 |
| 9 | Unificado el texto sobre ámbar en `#3A2704` (antes convivía con `#4A3406`) | §1, §26 |
| 10 | Documentado el borde frío `#D4E1EC` para superficies azul claro | §1 |
| 11 | Documentado que los tres dorados tienen funciones distintas y no son intercambiables | §1, §26 |
| 12 | Nomenclatura de tokens unificada al prefijo `--color-*` | §26 |
| 13 | Resueltos los conflictos de §4: Footer en marfil profundo, Flexibilidad en azul claro, Convergencia añadida al ritmo | §4 |

---

## 1. Tokens cromáticos definitivos propuestos

```
navy            #0B1F3A
navy-soft       #183452
navy-ink        #071730
ivory           #F7F3EC
ivory-deep      #F1ECE3
white           #FFFFFF

blue-identity   #3D6690    /* NUEVO */
blue-surface    #E7EEF5    /* NUEVO */
blue-text       #2F5578    /* NUEVO — AA sobre marfil y blanco */

gold-line       #D6A13C    /* solo trazo */
gold-text       #8A6215
amber           #E8A72C
amber-ink       #3A2704    /* texto sobre ámbar — 8,4:1. Unificado en Fase V2.1-0 */
amber-surface   #FBEDD3

terracotta      #B4603A
terracotta-text #8F4526
petrol          #1C5A50
petrol-surface  #DCE9E5

text            #10233F
text-body       #4E5865
muted           #62676F
border          #E6DED2    /* cálido — sobre marfil y blanco */
border-cool     #D4E1EC    /* NUEVO — hairline sobre azul claro #E7EEF5 */
```

Fuera: morado, cyan, neón, degradados tecnológicos, azul eléctrico.

### Borde frío `#D4E1EC` (añadido en Fase V2.1-0)

`--color-border` `#E6DED2` es un borde **cálido**: sobre la superficie azul claro `#E7EEF5` (Soluciones, Flexibilidad) se lee sucio. Se añade `border-cool` `#D4E1EC`, derivado del propio `#E7EEF5` bajando la luminosidad al 88% y conservando tono y saturación, para que su peso visual sobre blanco sea equivalente al del borde cálido sobre marfil (≈1,33:1 en ambos casos).

| Superficie de la sección | Borde de tarjetas y hairlines |
|---|---|
| marfil `#F7F3EC` · marfil profundo `#F1ECE3` · blanco | `#E6DED2` |
| azul claro `#E7EEF5` | `#D4E1EC` |
| navy | `rgba(247,243,236,.**)` según contexto |

`#C3CEDA` sigue reservado en exclusiva al **contorno discontinuo** de los ocho módulos no seleccionados de Flexibilidad (§16). No es un borde de propósito general.

### Los tres dorados tienen funciones distintas (no intercambiables)

| Token | Valor | Única función | Prohibición absoluta |
|---|---|---|---|
| `gold-line` | `#D6A13C` | Hairline y filete decorativo | Nunca como color de texto |
| `amber` | `#E8A72C` | Acción: CTA, riel activo, marco, índices | Nunca como color de texto sobre marfil o blanco |
| `gold-text` | `#8A6215` | **El único dorado que puede ser texto** sobre marfil o blanco | — |

El ámbar **no sustituye** al dorado: conviven. Confundirlos es el error más probable de la implementación, porque `#D6A13C` y `#E8A72C` se parecen en pantalla y solo uno de los tres puede ser texto.

## 2. Función de cada color

| Función | Color | Uso | Prohibido |
|---|---|---|---|
| Base | navy | Fondos de sección, CTA, superficies de peso | — |
| Superficie | blanco / marfil | Tarjetas y fondos. El marfil deja de ser fondo por defecto | — |
| Identidad | azul `#3D6690` | Iconos, enlaces, conectores, estados activos, superficies secundarias, profundidad suave | Nunca como fondo de sección entera en navy-scale |
| Estructura | `#D6A13C` + `#E6DED2` | Hairlines, filetes, separadores, bordes | Nunca texto |
| Necesidad | terracota | Fricción, desorden, duplicados, lo humano por resolver | Nunca en botones ni CTA |
| Acción | ámbar | CTA, energía, iconos de entrada, paso "acción" | Nunca texto sobre marfil (usar `#8A6215`) |
| Resultado | verde petróleo | Mejora, confirmación, conexión | Solo cuando hay resultado real |

## 3. Distribución orientativa

Dos escalas distintas, no mezclarlas:

**Superficies** (fondo de sección) — media del Home completo:

| marfil | blanco | azul claro `#E7EEF5` | navy |
|---|---|---|---|
| 38–44% | 24–28% | 14–20% | 16–18% |

**Acentos** (trazo, icono, filete, CTA) — porcentaje del área total:

| azul identidad `#3D6690` | ámbar | terracota | verde |
|---|---|---|---|
| 4–6% | 3–4% | 1–2% | 1–2% |

### Precisión v2.1 — menos marfil continuo

- El marfil **no puede aparecer en dos secciones consecutivas**. Deja de ser fondo por defecto.
- Más **blanco real**: las secciones de contenido denso (Beneficios, Convergencia, Caso destacado) van en blanco puro.
- Más **azul claro desaturado** como superficie de sección, no solo como fondo de icono.
- **Navy como ancla**, no como recurso de contraste recurrente: máximo dos secciones navy en todo el Home, separadas.
- **Ámbar más visible**: iconos, líneas, CTA y puntos de acción. Es el color que da energía; hoy estaba infrautilizado.
- **Verde solo en resultados.** **Terracota solo en fricción o necesidad.** Ninguno de los dos como decoración.
- **Fotografías con menos dominante beige** y más neutros — ver §9.

Referencia externa: se toma frescura cromática, distribución tonal, contraste, ritmo entre secciones, presencia de azul claro y energía del ámbar. **No** se toma dashboard, KPI, gráficas, interfaces SaaS ni mockups de producto.

### Reparto medido del primer recorrido

Medición real sobre `HCS Logic - Home superior en contexto.dc.html` a 1440 (3069px de alto):

| Sección | Superficie | Alto | % |
|---|---|---|---|
| Header | marfil | 71 | 2,3% |
| Hero | marfil | 641 | 20,9% |
| Beneficios | blanco | 289 | 9,4% |
| Soluciones | azul claro | 713 | 23,2% |
| Pausa editorial | navy | 527 | 17,2% |
| Convergencia | blanco | 323 | 10,5% |
| Situaciones | marfil profundo | 505 | 16,5% |

**Marfil 39,7% · blanco 19,9% · azul claro 23,2% · navy 17,2%.** Ninguna franja de marfil supera los 712px seguidos (Header + Hero); antes el marfil corría ininterrumpido más de 2000px. La mitad inferior (Caso destacado en blanco, Cómo trabajamos, Flexibilidad, CTA, Footer) sube el blanco al rango objetivo y baja el azul claro a ~15%.

## 4. Ritmo propuesto de fondos por sección

| Sección | Fondo | Palanca de contraste |
|---|---|---|
| Header | marfil | Hairline inferior |
| Hero | marfil + bloque navy que sangra | Profundidad y fotografía |
| Beneficios | blanco | Iconos mayores, densidad alta |
| Soluciones | azul claro `#E7EEF5` | Superficie nueva, cinco tarjetas blancas |
| Pausa editorial | navy | Escala tipográfica, altura reducida 25–35% |
| Situaciones | marfil profundo `#F1ECE3` | Rejilla con divisorias verticales, índices ámbar 01–06 e iconos de 36px |
| Caso destacado | blanco | Fotografía, formato editorial |
| Convergencia | blanco | Banda editorial de tres columnas abiertas |
| Cómo trabajamos | marfil | Progresión visible, estado activo en azul |
| Flexibilidad | azul claro `#E7EEF5` | Rejilla de 12 módulos con marco ámbar (§16). **Resuelto**: azul claro, no blanco |
| CTA final | navy | Ámbar, contraste máximo |
| Footer | marfil profundo `#F1ECE3` | Borde superior 2px ámbar (§18) |

**No es una alternancia obligatoria.** El ritmo se apoya en cuatro superficies (marfil, blanco, azul claro, navy) más profundidad, fotografía, escala y densidad.

## 5. Hero v2.1

### Estructura
Dos columnas **1.02fr / 0.98fr**, gap 56px, contenedor 1280px, fondo marfil. Copy, titular y botones **sin cambios respecto al aprobado**. A 1280 el H1 cae en tres líneas y los dos botones quedan en una sola fila.

### Elementos (columna derecha, contenedor `aspect-ratio: 1 / 0.96`)
1. **Bloque navy** que sangra por la derecha (`right: -52px`, 74%×74%, radio `14px 0 0 14px`). No encierra nada: es fondo, no marco.
2. **Fotografía** — 60% de ancho, `4/3.2`, radio 10, sombra `0 34px 64px -30px`, `object-position: 56% 42%`. Se apoya sobre el navy, no dentro de él.
3. **Cita de necesidad** — papel `#FBF8F2`, filete izquierdo terracota 3px, `rotate(-1deg)`, serif itálica 16px. Copy aprobado.
4. **Cuatro fuentes** con formato, tamaño y rotación distintos, superpuestas al borde de la foto:
   - Documento — hoja blanca 30%, `rotate(3.5deg)`, etiqueta terracota
   - Correo — marfil 40%, `top: 41%`, `rotate(-2deg)`, icono azul identidad
   - Mensaje — burbuja `12px 12px 12px 2px`, 33%, `top: 52%`, `rotate(1.5deg)`
   - Hoja de cálculo — retícula 3×3, 24%, `top: 65%`, `aspect-ratio: 3 / 2.1` (nunca filas de altura fija: se aplasta), `rotate(-3deg)`

**Regla de encuadre:** ningún papel puede cubrir los rostros de la fotografía. Con `aspect-ratio: 1 / 0.9` en el contenedor, la banda libre es del 20% al 40% de alto — de ahí que el correo baje al 41%.
5. **Tres respuestas** — columnas abiertas al pie, hairline dorada superior + divisorias `#E6DED2`, icono 22px azul identidad. No son tarjetas: Página web · Automatización · Herramienta a medida.

Máximo 6 elementos visibles (4 fuentes + cita + foto). Rotaciones ≤3.5°. Contenedor visual `aspect-ratio: 1 / 0.9`, fotografía a `top: 11%`.

### Móvil (390)
No replica el panel. Orden: H1 → párrafo → botones → composición (foto 84% + documento y correo superpuestos + cita rotada) → respuestas como lista con hairlines, **sin contenedor**, para que no parezca una tarjeta de producto. El documento va a `top: 3%`, ancho 40%, para no cubrir los rostros de la fotografía.

### Motion sugerido
Hereda `motion-spec.md` §A. Ajustes: los papeles entran con `translate + rotate` desde su rotación final ±2° (500ms, stagger 90ms, `--ease-entrada`, delay tras la foto). La hairline dorada de las respuestas se traza `scaleX` de izquierda a derecha, 400ms. Zoom ambiental 1 → 1.02 solo en la foto, 8000ms, una pasada, desactivado en móvil.

### Validación en contexto (vista `HCS Logic - Hero v2.1 en contexto.dc.html`)
Primer recorrido comprobado a 1440: Header · Hero · Beneficios · inicio de Soluciones.

| Pregunta | Resultado |
|---|---|
| ¿Respira la composición derecha? | Sí a 1280 de contenido. A 1000 se apiña: los botones se parten en dos filas y la cita solapa las respuestas. El ancho de contenido no puede bajar de 1280. |
| ¿Demasiados elementos? | No. Cuatro fuentes + cita es el techo. Al añadir un quinto papel la zona de la hoja pierde legibilidad. |
| ¿Necesita 5–8% más de ancho? | Sí: se aplicó. La columna visual pasó de 1.1fr a 0.98fr y el bloque navy sangra 64px (antes 52px) — el conjunto gana ~6% de ancho útil. |
| ¿Conecta con Beneficios? | Sí. El corte marfil → blanco funciona y los iconos a 34px en azul identidad recogen el azul de las respuestas del Hero. |
| ¿El azul identidad se distribuye con naturalidad? | Sí: iconos de respuestas → iconos de Beneficios → etiqueta y filetes de Soluciones. Aparece tres veces en el primer scroll sin acumularse. |
| ¿El paso a Soluciones azul claro produce ritmo? | Sí. Tres superficies en el primer recorrido (marfil, blanco, azul claro) sin usar navy todavía: el navy queda reservado para la Pausa editorial. |
| ¿Se siente editorial y comercial? | Sí. La profundidad viene de papeles con sombra y rotación, no de contenedores de UI. |

**Ajuste pendiente menor:** la cita cubre la esquina inferior izquierda de la hoja de cálculo. Es superposición intencional; confirmar si se acepta o se separa.

## 6. Soluciones v2.1

### Grid
Sección sobre `#E7EEF5`, contenedor 1280, padding 56. Grid `repeat(6, 1fr)` con spans: **2·2·2 / 3·3**. Gap 16px. Alturas iguales dentro de cada fila.

### Colores
Las cinco tarjetas son **blancas**, misma superficie, mismo padding, mismo radio. Solo varía el filete superior de 3px y el fondo del cuadro de icono, y esa variación es funcional:

| Solución | Filete | Fondo de icono | Significado |
|---|---|---|---|
| Mejoras puntuales | ámbar `#E8A72C` | `#FBEDD3` | Entrada |
| Páginas web | azul `#3D6690` | `#E7EEF5` | Ejecución |
| Automatizaciones | azul `#3D6690` | `#E7EEF5` | Ejecución |
| Integraciones | verde `#1C5A50` | `#DCE9E5` | Conexión |
| Sistemas a medida | navy `#0B1F3A` | `#F1ECE3` | A medida |

Ninguna parece básica ni premium. "Mejoras puntuales" conserva la etiqueta *Punto de partida frecuente* sin ocupar media sección.

### Iconos
Cuadro 52px (46px en móvil), icono 28px, trazo 1.5, dos colores máximo por icono.

### Tipografía
Titulares Source Serif 4, 600, **25px en las cinco** (23px móvil). Cuerpo 15px / 1.58.

### Responsive
Móvil 390: una columna, mismo orden, tarjetas 20/18px de padding, icono 46px. Sección compacta.

## 7. Convergencia

Escenario de exploración a 900×500 desktop y 342×560 móvil. Zonas disjuntas por diseño.

> ⚠️ **Las coordenadas absolutas de abajo son del lienzo de exploración, no de producción.** El prototipo escala ese lienzo con `ResizeObserver`; **está prohibido replicar esa técnica**. En implementación, las posiciones `x, y` se traducen a porcentaje sobre el contenedor (`x/902`, `y/502`) y los tamaños a `%` del ancho. Ver `v2.1-responsive-decisions.md`.

### Estado inicial — Dispersión
Ocho piezas de formato, tamaño y rotación distintos sobre marfil, con sombra y volumen. Reparto sobre el lienzo 902×502, ocupando todo el ancho:

| Pieza | x, y | rot | Tamaño | Nivel de información |
|---|---|---|---|---|
| Documento | 48, 66 | −6° | 168, 5 líneas, filete terracota | Alto, sin identificar |
| Correo *Pedido 4471* | 300, 48 | +4° | 196, con asunto | Alto |
| Mensaje | 568, 80 | −5° | 150, burbuja | Mínimo |
| Nota incompleta | 300, 190 | +6° | 138, papel ámbar `#FBF3D8` | Incompleto — *falta el importe…* |
| Llamada 14:20 | 716, 160 | +5° | 158 | Medio — *sin registrar* |
| Formulario | 60, 270 | +3° | 176, 3 campos, uno en terracota | Medio |
| Duplicado | 536, 252 | −6° | 196, **borde discontinuo** y texto terracota | Redundante |
| Hoja de cálculo | 330, 330 | −4° | 190, retícula 4×4, una celda marcada | Alto |

Al pie, contador **8** en terracota: *piezas en seis formatos distintos, una duplicada y una incompleta.*

Tres profundidades: sombra fuerte (documento, correo, hoja), sombra media (mensaje, formulario, nota) y sin sombra (llamada, duplicado) — el duplicado además va con borde discontinuo, así se lee como copia.

### Estado intermedio — Normalización
Las piezas desaparecen y en su lugar hay **una estructura común**: cabecera de cuatro campos con filete dorado (Quién · Cuándo · Qué pide · Estado) y seis filas blancas sobre marfil, cada una con el icono de su origen a la izquierda.

| Origen | Quién | Cuándo | Qué pide | Estado |
|---|---|---|---|---|
| Documento | Comercial Vega | 12 mar | Presupuesto revisado | Completo (verde) |
| Correo | Pedido 4471 | 12 mar | Confirmar envío | **Duplicado fusionado** (terracota) |
| Mensaje | Taller Ríos | 13 mar | Estado del envío | Completo (verde) |
| Llamada | Llamada 14:20 | 13 mar | Cambio de dirección | Registrado (verde) |
| Formulario | Alta web | 14 mar | Solicitud de contacto | **Importe pendiente** (terracota) |
| Hoja | Control de pedidos | 14 mar | Cuadrar cantidades | Completo (verde) |

Al pie, **8 → 6** con flecha dorada: *registros con los mismos campos. El duplicado se fusiona; la nota pasa a ser un dato pendiente.*

Aquí se leen las cinco cosas pedidas sin animación: alineación (rejilla), correspondencia de campos (cabecera común), agrupación (icono de origen), fusión del duplicado (columna Estado) y reducción 8 → 6 (contador).

### Estado final — Resultado (**APROBADO**)
Fondo blanco. Tres columnas abiertas, hairline superior, serif: **Claridad** (verde) · **Seguimiento** (verde) · **Acción** (ámbar, filete de 2px). Al pie, hairline dorada + *Ocho piezas dispersas → un registro claro.* Sin tarjetas cerradas.

**Altura reducida un 24%** respecto a la versión anterior, según lo pedido: padding 76/80 → 54/58, gap 40 → 26, padding de columna 26 → 20, gap interno 14 → 10 y titulares de `clamp(2rem, 3vw, 2.75rem)` a `clamp(1.75rem, 2.6vw, 2.375rem)`. En el primer recorrido la banda pasa de 425px a 323px. La estructura, el copy y los colores no cambian.

### Qué entra en el Home y qué no

**Los tres estados se ejecutan dentro del Home**, en un único escenario compacto. La propuesta de mostrar solo el estado final se planteó en el saneamiento de la Fase V2.1-0 y **fue rechazada** en la resolución de aprobación (3 ago 2026): revierte a los tres estados en producción.

Reglas vinculantes de la secuencia en el Home:

1. Contenedor de **altura estable**, igual para los tres estados — no se redimensiona al cambiar de uno a otro.
2. Los estados **se sustituyen en capas**, no se apilan uno debajo de otro.
3. **Una sola ejecución** al entrar en viewport, sin re-disparo.
4. Termina y **permanece en Resultado** de forma indefinida.
5. **Sin botón «Reproducir» en producción** — ese control queda reservado a la vista de desarrollo.
6. `prefers-reduced-motion: reduce` **salta directo a Resultado**.
7. **Sin JavaScript, Resultado es el contenido visible** (progressive enhancement, mismo patrón `html.js` que `FeaturedCase.astro`).
8. Móvil con **composición vertical propia**, no el desktop comprimido.
9. **Nunca escalar** el lienzo con `transform: scale()` + `ResizeObserver`. Coordenadas en porcentaje del contenedor.

Como consecuencia, la altura de la sección en el Home la determina el estado de **Dispersión** (el más alto de los tres, con ocho piezas repartidas), no la banda de Resultado de 323px de más abajo. La estimación de altura del Home en §21 queda desactualizada en este punto y se corrige al implementar la Fase E — sigue vigente para el resto de secciones. Detalle de tamaños de lienzo y contenedor por rango, y del hallazgo de que la implementación actual ya escala su lienzo (lo que la regla 9 prohíbe), en `v2.1-responsive-decisions.md` §6.

### Copy aprobado (Fase V2.1-0, 3 ago 2026)

| Columna | Titular | Línea de apoyo |
|---|---|---|
| 01 | **Claridad** (verde) | Una sola entrada, sin buscar en seis sitios. |
| 02 | **Seguimiento** (verde) | Se ve qué falta y quién lo tiene. |
| 03 | **Acción** (ámbar, filete 2px) | Se decide, se responde y queda hecho. |

Línea de cierre, tras la hairline dorada de 240px: *Ocho piezas dispersas → un registro claro.*

No existe más copy aprobado para esta sección. No inventar ninguno.

### Motion

Secuencia única en el Home, disparada por `IntersectionObserver` al entrar en viewport, **una sola vez**:

1. **Dispersión** — visible al iniciar la secuencia. Piezas con `transform` 850ms `--ease-entrada`, stagger 60ms.
2. **→ Normalización** — cross-fade entre capas (`opacity`, la capa saliente se desvanece mientras entra la siguiente). Filas de la tabla: `opacity` + `translateY` 10–14px, 450–550ms, en orden. Contador 8 → 6 al cerrar la transición.
3. **→ Resultado** — cross-fade final. Fondo `background` 600ms. Hairlines superiores `scaleX` de izquierda a derecha, titulares y líneas de apoyo con `opacity` + `translateY` 10px y stagger corto, hairline dorada de cierre. **Permanece indefinidamente.**

Autoplay 0 → 900ms → 2600ms aproximado, sin bucle. **Sin botón «Reproducir» en producción.** `prefers-reduced-motion`: salta directo a Resultado, sin pasar por los otros dos estados. Sin JavaScript: Resultado es el contenido servido por defecto (progressive enhancement).

> Los tiempos de «raíl `scaleY`» y «conectores `scaleX`» de la versión anterior pertenecían a la Normalización de dos columnas, eliminada en la Fase V2.1-0. No aplican.

### Responsive

Desktop separación horizontal, móvil vertical, **con los tres estados en ambos casos**. **Nunca se replica el layout desktop en móvil, y nunca se escala.** Composiciones por rango en `v2.1-responsive-decisions.md` §6.

## 8. Imágenes que se conservan

- `assets/images/home/hero-conversacion-desktop.png` — **solo Hero**, recorte más cerrado (`object-position: 56% 42%`).
- `assets/images/home/hero-conversacion-mobile.png` — **solo Hero móvil** (≤640, vía `<picture>`), `object-position: 58% 42%`. Se conserva sin cambios (resolución D7).
- `assets/images/home/caso-01-situacion.png` — Caso destacado, paso 01. Recorte móvil 4:3 por `object-fit`.
- `assets/images/home/caso-02-intervencion.png` — Caso destacado, paso 02. Recorte móvil 4:3 por `object-fit`.

> **Corrección (Fase V2.1-0).** La versión anterior de este apartado listaba `caso-03-mejora.png` como imagen conservada. Era un error: §19 y §28 lo retiran por incumplir la regla de diversidad de personas (§10) y está excluido a propósito del paquete. Vale §19/§28.

## 9. Imágenes que deben sustituirse

| Uso | Qué se necesita | Proporción |
|---|---|---|
| Pausa editorial | Ver brief detallado abajo | 4:3.1 desktop / 4:3 móvil |
| Caso destacado · paso 02 (intervención) | **Otra persona y otro contexto**, misma familia fotográfica (luz cálida, espacio real, sin pose corporativa) | 3:2 desktop / 4:3 móvil |

Ambas siguen las reglas de placeholder ya documentadas: propósito, encuadre, zona segura, posición del sujeto y versión móvil.

### Brief · Pausa editorial (pendiente)

| Campo | Requisito |
|---|---|
| Propósito | Dar respiro humano sin repetir a la persona del Hero |
| Contenido | Mesa de trabajo: libreta, documentos y portátil **cerrado** |
| Personas | **Ninguna figura reconocible.** Sin rostros. Manos admisibles solo si no identifican |
| Luz | Natural, lateral, sin flash ni luz cálida de estudio |
| Color | **Menos beige.** Neutros fríos o grises cálidos; debe convivir con navy sin amarillear |
| Elemento de marca | Al menos un objeto en navy o azul identidad (carpeta, cuaderno, funda) |
| Texto | Sin texto incorporado en la imagen |
| Encuadre | Sujeto descentrado a la derecha; zona segura inferior izquierda libre |
| Proporción | 4:3.1 desktop · 4:3 móvil |

La misma corrección de dominante aplica a las fotografías del Caso destacado: menos beige, más neutros, para que el marfil de la página no se sume al beige de la imagen.

## 10. Regla de diversidad de personas

**Ninguna figura reconocible aparece en más de una sección.** La figura del Hero no puede reaparecer en Pausa editorial ni en Caso destacado. Coherencia fotográfica se mantiene por luz, temperatura de color, profundidad de campo y tipo de espacio — no por repetir a la misma persona. Al menos una sección con imagen debe ser escena sin personas.

## 11. Estado de las decisiones

### Aprobado
- Sistema cromático v2.1 con azul identidad.
- Distribución orientativa y precisión v2.1 (menos marfil continuo, más blanco, más azul claro, ámbar más visible).
- Ritmo de fondos sin alternancia obligatoria.
- Hero v2.1 desktop y móvil, validado en contexto.
- Beneficios con iconos de mayor presencia (círculo de 68px, icono de 34px, titular serif de 20px, sin tarjetas).
- Soluciones v2.1, cinco soluciones de importancia comparable.
- Estructura navy de la Pausa editorial.
- Estado final abierto de Convergencia: Claridad · Seguimiento · Acción.
- Regla de diversidad de personas.
- Regla de zona segura sobre rostros.

### Resuelto en la Fase V2.1-0 (3 ago 2026)

| Antes pendiente | Resolución |
|---|---|
| Convergencia — dispersión y normalización | ✅ Versión canónica fijada (§7). **Los tres estados se ejecutan en el Home** (resolución R6) |
| Situaciones — divisorias verticales, índices ámbar, iconos 36px | ✅ Aprobado. En móvil, separadores horizontales de fila (D11) |
| Fondo de Flexibilidad | ✅ **Azul claro** `#E7EEF5` (§16) |
| Fotografía de Pausa editorial y Caso 03 | ⛔ Sigue siendo **bloqueo de lanzamiento**. Cuatro assets, §28 |
| Copy de la banda de Convergencia | ✅ Aprobado (§7, §23) |
| Mitad inferior del Home | ✅ Diseñada y aprobada (§14–§18) |
| Correo temporal `hilcarr@gmail.com` | ⛔ Sigue siendo **bloqueo de lanzamiento** |
| Estados responsive por componente | ✅ `v2.1-responsive-decisions.md` |

### Sigue abierto

- **Los cuatro assets de §28** y el **correo corporativo**. Ver `v2.1-launch-blockers.md`.
- **Footer oscuro**, solo si aparece una versión clara oficial del logotipo (§18). Sin urgencia.

### Verificación del primer recorrido

| Comprobación | Resultado |
|---|---|
| ¿Papel tapiz? | No. Cuatro superficies distintas en siete bloques; la franja de marfil más larga es de 712px. |
| ¿SaaS? | No. Sin dashboards, KPI ni gráficas. La profundidad viene de papeles con sombra y rotación; los titulares son serif y la rejilla asimétrica. |
| ¿Navy acumulado? | No. Una sola sección navy (17,2%), separada del bloque navy del Hero por dos superficies claras. |
| ¿Contraste en Beneficios? | Sí. Círculos de 68px en azul claro sobre blanco, iconos a 34px, titulares serif de 20px. El cuarto círculo va en ámbar y marca el cierre de la fila. |
| ¿Situaciones plana? | Corregido. Divisorias verticales, índices ámbar, iconos de 36px y filas de 104px. |
| ¿Ritmo y profundidad? | Sí. marfil → blanco → azul claro → navy → blanco → marfil profundo, con alturas de 289 a 713px. |

---

## 12. Capturas exportadas

Ruta real: `05-claude-design/handoff-v2.1/screenshots/` (19 archivos).

> ⚠️ **`home-inferior-contexto.png` está desactualizada.** Muestra `caso-03-mejora.png` en la escena 03 en lugar del placeholder documentado que exigen §19 y §28. La captura móvil `home-v2-1-movil-390.png` sí es correcta. No tomar la vista inferior desktop como referencia para el asset del Caso 03.
>
> ⚠️ **Todas las vistas «en contexto» son artefactos de revisión.** Ver el aviso al inicio de §13.

| Archivo | Contenido |
|---|---|
| `color-system-v2-1.png` | Sistema cromático v2.1, distribución y ritmo de fondos |
| `hero-v2-1-desktop.png` | Hero v2.1, 1280 de contenido |
| `hero-v2-1-mobile.png` | Hero v2.1, 390 |
| `solutions-v2-1-desktop.png` | Soluciones v2.1, cinco soluciones, 1280 |
| `solutions-v2-1-mobile.png` | Soluciones v2.1, 390 |
| `convergence-v2-1-dispersion.png` | Estado 01 · ocho piezas |
| `convergence-v2-1-normalization.png` | Estado 02 · estructura común, 8 → 6 |
| `convergence-v2-1-result.png` | Estado 03 · resultado abierto (aprobado) |
| `convergence-v2-1-mobile.png` | Convergencia, 390 |
| `hero-context-desktop.png` | Header · Hero · Beneficios · inicio de Soluciones, 1440 |
| `home-superior-contexto.png` | **Mitad superior completa**: Header · Hero · Beneficios · Soluciones · Pausa · Convergencia · Situaciones, 1440 |

## 13. Archivos de esta fase

> ### ⚠️ Las vistas «en contexto» NO son especificación responsive
>
> `Home superior en contexto.dc.html`, `Home inferior en contexto.dc.html` y `Home v2.1 completo.dc.html` renderizan un lienzo fijo de **1440px** y lo encogen con `ResizeObserver` + `transform: scale()`:
>
> ```js
> const scale = Math.min(1, s.clientWidth / 1440);   // línea 338
> ```
>
> ```html
> <div style="width: 1440px; transform-origin: top left; transform: scale({{ scale }})">
> ```
>
> Son **artefactos de revisión desktop**. La implementación de producción **no puede escalar el Home**: necesita composiciones reales por rango, documentadas en `v2.1-responsive-decisions.md`.
>
> `Home v2.1 completo.dc.html` es además un *wrapper* de 647 bytes que solo importa las dos vistas anteriores. La altura de **5.654 px** de §21 y §27 es, por tanto, una medida de composición del lienzo a 1440, **no** una altura de navegador.
>
> `Home v2.1 movil.dc.html` sí es una composición móvil real a 390, con lógica propia por sección.

| Archivo | Rol | Estado |
|---|---|---|
| `approved/HCS Logic - Home Commercial - Visual Design Approved v1.dc.html` | Base congelada v1 | Presente, **sin tocar** |
| `design/HCS Logic - Rebalancing v2.dc.html` | Canvas de pruebas. Turno 2 (v2.1) arriba, turno 1 debajo | Presente |
| `design/HCS Logic - Home superior en contexto.dc.html` | Vista contextual mitad superior — **lienzo escalado** | Presente |
| `design/HCS Logic - Home inferior en contexto.dc.html` | Vista contextual mitad inferior — **lienzo escalado** | Presente |
| `design/HCS Logic - Home v2.1 completo.dc.html` | Wrapper de las dos anteriores | Presente |
| `design/HCS Logic - Home v2.1 movil.dc.html` | Composición móvil real a 390 | Presente |
| `approved/HCS Logic - Motion - Convergencia.dc.html` | Prototipo aislado de motion-spec §B | Presente en `05-claude-design/approved/`, **no** en el paquete. Archivado (§B obsoleto) |
| `HCS Logic - Hero v2.1 en contexto.dc.html` | Vista contextual del primer recorrido | ❌ **No existe.** Citado en §5 y §7 pero ausente de todo el proyecto |
| `specs/visual-rebalancing-v2.1-spec.md` | Este documento | Saneado en Fase V2.1-0 |
| `specs/v2.1-responsive-decisions.md` | Composiciones por rango de los 6 componentes de riesgo alto | Nuevo, Fase V2.1-0 |
| `specs/v2.1-tokens-inventory.md` | Inventario definitivo de tokens | Nuevo, Fase V2.1-0 |
| `specs/v2.1-assets-inventory.md` | Inventario definitivo de assets | Nuevo, Fase V2.1-0 |
| `specs/v2.1-launch-blockers.md` | Bloqueos de lanzamiento | Nuevo, Fase V2.1-0 |
| `specs/v2.1-implementation-plan.md` | Plan de implementación por fases | Nuevo, Fase V2.1-0 |
| `specs/motion-spec.md` | Motion Language. §0/§A/§C/§D vigentes; §B y §E archivados | Saneado en Fase V2.1-0 |

**Nota:** las validaciones «en contexto» que aparecen en §5 citan un archivo inexistente. Sus conclusiones se conservan porque son coherentes con las capturas `hero-context-desktop.png` y `home-superior-contexto.png`, pero la más importante de ellas —*«el ancho de contenido no puede bajar de 1280»*— se ha trasladado a `v2.1-responsive-decisions.md`, donde sí se resuelve qué ocurre por debajo de ese ancho.

---

# Mitad inferior v2.1

Archivo: `HCS Logic - Home inferior en contexto.dc.html`. Home completo: `HCS Logic - Home v2.1 completo.dc.html`. Móvil: turno 4 del canvas `HCS Logic - Rebalancing v2.dc.html`.

## 14. Caso destacado v2.1

Fondo **blanco**. Copy sin cambios.

### Desktop
Tres escenas **escalonadas**, no tres tarjetas iguales: columnas de `1fr / 1.06fr / 1.14fr` alineadas por la base, con `padding-top` de 68 / 34 / 0. La escena crece y sube según avanza la narrativa; el desorden queda abajo y pequeño, la mejora arriba y grande.

| Escena | Proporción | Filete | Tratamiento de imagen | Marca |
|---|---|---|---|---|
| 01 Situación inicial | 3:2.25 | terracota `#B4603A` | `saturate(.72) contrast(1.04)` + velo terracota 10% en `multiply` | — |
| 02 Nuestra intervención | 3:2.15 | azul identidad `#3D6690` | `saturate(.86)` + velo azul 9% | tres hairlines claras al pie: la estructura apareciendo |
| 03 Mejora obtenida | 3:2.05 | verde petróleo `#1C5A50` | `saturate(.9) brightness(1.06)` + sombra propia | chip *Todo en un sitio* con check verde |

El titular crece 20 → 22 → 24px y el número toma el color de su etapa. En la cabecera, un conector de tres puntos (○ terracota — ○ azul — ● verde) resume la progresión antes de verla.

Los filtros son la respuesta a «menos dominante beige»: 01 pierde saturación y se va a terracota, 03 gana luz. El contraste entre inicio y final es ahora tonal, no solo de contenido.

### Móvil
Un raíl vertical con los tres puntos de color conecta las escenas; imágenes a 4:3, titulares 19 / 20 / 21px. No se apila el escalonado horizontal.

## 15. Cómo trabajamos v2.1

Fondo **marfil** `#F7F3EC`. Los cuatro pasos y sus nombres no cambian. Copy **aprobado** el 3 ago 2026:

1. **Entendemos** — Escuchamos tu necesidad y comprendemos cómo funciona hoy tu operación.
2. **Analizamos** — Identificamos qué está causando fricción y dónde existen oportunidades de mejora.
3. **Diseñamos** — Proponemos una solución adecuada, proporcional y adaptada a tu realidad.
4. **Implementamos y mejoramos** — Ponemos la solución en marcha, la probamos y ajustamos para obtener resultados sostenibles.

### Desktop
Cuatro columnas sobre un riel horizontal. Círculos de **68px** con icono de **30px** (antes 22px sin círculo). Un paso activo; los demás en dos estados distintos:

| Estado | Fondo | Borde | Icono | Número y cuerpo |
|---|---|---|---|---|
| Activo | `#FBEDD3` | `#E8A72C` | `#8A6215` | `#8A6215` / `#4E5865` |
| Recorrido | `#E7EEF5` | `#3D6690` | `#2F5578` | `#2F5578` / `#62676F` |
| En espera | transparente | `#DDD4C6` | `#8B95A2` | `#62676F` |
| Paso 04 alcanzado | `#DCE9E5` | `#1C5A50` | `#1C5A50` | `#1C5A50` / `#4E5865` |

El texto en espera usa `#62676F` (5,15:1 sobre marfil), no un gris claro: la diferencia de estado la marcan el círculo, el borde y el fondo, nunca la legibilidad. `#8B95A2` solo en trazo de icono, que es decorativo.

**Geometría del riel.** Con cuatro columnas iguales y `gap: 32px`, la distancia entre el centro del primer círculo y el del cuarto es `3(C+G)` = `calc(75% + 24px)`, no `right: 34px`. El riel base y el relleno ámbar arrancan en `left: 34px` y miden esa longitud; así el riel termina exactamente en el centro del círculo 04 en lugar de sobresalir 204px. El relleno interpola `calc((75% + 24px) * (paso-1)/3)`.

El riel se rellena en ámbar hasta el paso activo. Al llegar al 04 el círculo pasa a verde: es la confirmación, no un quinto paso. Recorrido azul → activo ámbar → final verde, exactamente el orden pedido.

Cada paso es un `<button>` con área de toque completa. Contador *Paso 0N de 4* en la cabecera.

### Móvil
Raíl **vertical**: círculos de 56px a la izquierda, el tramo recorrido en ámbar de 2px, el pendiente en `#DDD4C6`. Misma escala de estados.

## 16. Flexibilidad v2.1

Fondo **azul claro** `#E7EEF5` — resuelve el pendiente sobre qué superficie usar aquí.

Metáfora: **12 módulos propuestos, 4 que resuelven la necesidad**. Sobre una tarjeta blanca, una rejilla de 4×3 (3×4 en móvil). Un marco ámbar rotulado *Lo necesario* ocupa un bloque de 2×2 con cuatro módulos navy sólidos dentro; los otros ocho quedan fuera como contornos discontinuos.

Implementación: el marco es un **elemento de la propia rejilla** (`grid-column: span 2; grid-row: span 2`) con `margin: -9px; padding: 9px`, así el borde encuadra los módulos con holgura sin desalinearse a ningún ancho. No es un rectángulo posicionado a mano.

Se lee sin animación. Rótulos **aprobados**, únicos tres permitidos, sin más explicación dentro de la visualización:

- **Lo disponible** — encabeza la rejilla completa
- **Lo necesario** — rotula el marco ámbar
- **La solución adecuada** — cierra al pie, con hairline ámbar

Sin barras de progreso, sin balanza, sin dashboard.

## 17. CTA final v2.1

Fondo **navy** `#0B1F3A`, copy y dos acciones sin cambios.

- **Botón principal ámbar** `#E8A72C` sobre texto `#3A2704`, con sombra proyectada ámbar al 70% de opacidad negativa. Antes era marfil sobre navy.
- Secundario: borde `rgba(247,243,236,.52)`, sin relleno.
- Botones **apilados en columna** en la derecha: el principal deja de competir en la misma línea.
- Filete superior de **2px ámbar** (antes 1px dorado).
- Profundidad: una elipse `#071730` sangrando por la derecha, bajo los arcos.
- Arcos: de opacidad 0.08 a **0.5** con tres trazos escalonados.
- Punto de confirmación: 9px ámbar sólido más anillo de 26px al 42%. Sin brillo permanente ni animación.

Móvil: mismos elementos, botones a ancho completo con `min-height: 54px`.

## 18. Footer

Se mantiene en **marfil profundo** `#F1ECE3`. Único cambio: el borde superior pasa de `1px #E6DED2` a **`2px #E8A72C`**, que recoge el ámbar del botón del CTA y convierte el salto navy → marfil en una transición deliberada. Sin columnas ni contenido nuevo.

**Se probó un footer navy** `#071730` para encadenar con el CTA y se descartó: el logotipo oficial es azul oscuro sobre transparente y sobre navy pierde legibilidad. Las reglas del proyecto prohíben `invert`/`brightness-0` y reconstruir el logo. Si en algún momento hay una versión clara oficial del logotipo, el footer oscuro queda como alternativa preferida.

## 19. Resumen de cambios de assets

| Asset | Estado | Cambio |
|---|---|---|
| `assets/images/home/hero-conversacion-desktop.png` | **Se conserva** | Solo en Hero. `object-position: 56% 42%` |
| `assets/images/home/caso-01-situacion.png` | **Se conserva** | Nuevo filtro `saturate(.72) contrast(1.04)` + velo terracota |
| `assets/images/home/caso-02-intervencion.png` | **Se conserva** | Nuevo filtro `saturate(.86)` + velo azul identidad |
| `assets/images/home/caso-03-mejora.png` | **Se sustituye** | El protagonista es **la misma persona que aparece en el Hero**. Incumple la regla de diversidad |
| `uploads/pausa-editorial-desktop.png` | **No se usa** | Misma persona del Hero y rostro reconocible. Nunca llegó a `assets/` |
| `assets/logo-horizontal.png` | Sin cambios | Condiciona el footer a fondo claro (§18) |

Ninguna imagen se recorta ni se reencuadra: los cambios son de filtro y de velo de color, reversibles.

## 20. Imágenes nuevas necesarias

| # | Uso | Requisitos | Proporción |
|---|---|---|---|
| 1 | **Pausa editorial** | Mesa de trabajo: libreta, documentos y portátil cerrado. Sin figuras reconocibles. Luz natural lateral. Menos beige, neutros fríos. Un objeto en navy o azul identidad. Sin texto incorporado. Sujeto descentrado a la derecha, zona segura inferior izquierda libre | 4:3.1 desktop · 4:3 móvil |
| 2 | **Caso destacado · 03 Mejora obtenida** | **Persona distinta a la del Hero.** Mismo espacio de trabajo que 01 y 02 para conservar continuidad narrativa. Mesa despejada, información ordenada, luz más alta que en 01. Menos beige | 3:2.05 desktop · 4:3 móvil |

Coherencia fotográfica entre las cinco imágenes por luz, temperatura y tipo de espacio — nunca por repetir a la misma persona.

## 21. Altura estimada del Home v2.1

Medición a 1440 sobre las dos vistas contextuales.

| Sección | Superficie | Alto | % |
|---|---|---|---|
| Header | marfil | 71 | 1,2% |
| Hero | marfil | 641 | 10,5% |
| Beneficios | blanco | 289 | 4,7% |
| Soluciones | azul claro | 713 | 11,7% |
| Pausa editorial | navy | 527 | 8,6% |
| Convergencia | blanco | 769 | 12,6% |
| Situaciones | marfil profundo | 505 | 8,3% |
| Caso destacado | blanco | 826 | 13,5% |
| Cómo trabajamos | marfil | 512 | 8,4% |
| Flexibilidad | azul claro | 485 | 8,0% |
| CTA final | navy | 425 | 7,0% |
| Footer | marfil profundo | 319 | 5,2% |
| **Total** | | **6.100 px** | |

**Altura real medida (Fase E, 5 ago 2026), sustituye a los 323px provisionales.** Los 323px originales correspondían solo a la banda de Resultado; con los tres estados ejecutándose en el Home dentro de un contenedor de altura estable (§7), la altura de la sección la fija el estado más alto de los tres. Medida en pantalla a 1440 sobre `.convergence-section` (título + lead + escenario de `clamp(400px, 30vw, 440px)` → 432px a este ancho + contador), constante en Dispersión, Normalización y Resultado: **769px**. El resto de filas y el total se han recalculado en consecuencia.

Frente a los **5.023 px** del Home aprobado v1: **+21,4%**. El aumento está en Convergencia (vuelve a los tres estados, ya no compensa con la reducción del 24% de la banda de Resultado sola), Caso destacado (escenas mayores) y Cómo trabajamos (círculos de 68px).

## 22. Verificación del ritmo cromático completo

| Superficie | Alto | % del Home | Objetivo | Resultado |
|---|---|---|---|---|
| Marfil `#F7F3EC` + `#F1ECE3` | 2.048 | **36,3%** | 38–44% | Ligeramente por debajo — es el objetivo cumplido en exceso |
| Blanco | 1.438 | **25,5%** | 24–28% | En rango |
| Azul claro `#E7EEF5` | 1.198 | **21,3%** | 14–20% | 1,3 puntos por encima |
| Navy | 952 | **16,9%** | 16–18% | En rango |

Secuencia completa: **marfil → blanco → azul claro → navy → blanco → marfil profundo → blanco → marfil → azul claro → navy → marfil profundo.**

- Ninguna superficie se repite en dos secciones consecutivas.
- La franja de marfil más larga sigue siendo Header + Hero, 712px de 5.636.
- Las dos secciones navy (Pausa editorial y CTA final) están separadas por cinco secciones claras.
- El azul claro aparece dos veces, a 2.500px de distancia.
- Ámbar presente en once puntos: CTA del Header, subrayado de los botones del Hero, filete de Mejoras puntuales, índices de Situaciones, filete de Acción en Convergencia, riel y paso activo de Cómo trabajamos, marco de Lo necesario, filete y botón del CTA final, borde superior del Footer.
- Verde solo en tres sitios: respuestas del Hero, resultado de Convergencia, mejora del Caso y confirmación del paso 04.
- Terracota solo en cuatro: cita del Hero, piezas dispersas de Convergencia, escena 01 del Caso, estados pendientes de la normalización.

**Si se quiere el azul claro dentro de rango**, la palanca es pasar Flexibilidad a blanco: azul claro bajaría a 12,7% y el blanco subiría a 34,1%, que se saldría por el otro lado. La recomendación es dejarlo en 21,3%.

## 23. Pendientes tras la mitad inferior

Estado tras la Fase V2.1-0 (3 ago 2026).

| # | Pendiente | Estado |
|---|---|---|
| 1 | Aprobación de la mitad inferior completa | ✅ **Resuelto.** Aprobada |
| 2 | Copy nuevo | ✅ **Resuelto.** Ver el detalle abajo |
| 3 | Las dos imágenes de §20 | ⛔ **Bloqueo de lanzamiento.** Cuatro archivos, §28 |
| 4 | Footer oscuro si aparece una versión clara oficial del logotipo | 🔵 Abierto, sin urgencia. Footer en marfil profundo (§18) |
| 5 | Estados responsive reales por componente | ✅ **Resuelto** en `v2.1-responsive-decisions.md` |
| 6 | Correo temporal `hilcarr@gmail.com` | ⛔ **Bloqueo de lanzamiento** |
| 7 | Convergencia: estados 01 y 02 | ✅ **Resuelto.** Versión canónica fijada en §7; **los tres estados se ejecutan dentro del Home** (R6). Cifras del escenario compacto pendientes de validación visual en la Fase E |

### Copy — estado definitivo

**Aprobado e incorporado** (no requiere nada más):

- Las **cuatro líneas de apoyo de Cómo trabajamos** (§15), aprobadas el 3 ago 2026.
- Los **tres rótulos de Flexibilidad**: *Lo disponible* · *Lo necesario* · *La solución adecuada* (§16).
- Las **tres líneas de apoyo de Convergencia** y su línea de cierre (§7), aprobadas en la Fase V2.1-0.
- La **etiqueta del Caso 03**: *Todo en un sitio* (§14), aprobada en la Fase V2.1-0.

**Retirado del copy — ya no existe:**

- *Lo excesivo*. Los rótulos de Flexibilidad son **tres**, no cuatro. El rótulo *Lo excesivo* está hoy en la implementación v1 (`Flexibility.astro`) y debe retirarse al aplicar §16.
- *12 módulos propuestos* / *4 que resuelven la necesidad* / *8 que solo añaden complejidad*. §16 es explícito: la visualización no lleva más explicación dentro. Nunca fueron aprobados.

**No queda copy pendiente de aprobación. No inventar ninguno nuevo.**

---

## 24. Home v2.1 móvil (390)

Archivo: `HCS Logic - Home v2.1 movil.dc.html`. Composición propia por sección, no el desktop apilado.

**Altura total: 7.902 px.**

| Sección | Superficie | Alto |
|---|---|---|
| Header | marfil | 64 |
| Hero | marfil | 944 |
| Beneficios | blanco | 470 |
| Soluciones | azul claro | 1.182 |
| Pausa editorial | navy | 687 |
| Convergencia | blanco | 491 |
| Situaciones | marfil profundo | 650 |
| Caso destacado | blanco | 1.351 |
| Cómo trabajamos | marfil | 658 |
| Flexibilidad | azul claro | 643 |
| CTA final | navy | 408 |
| Footer | marfil profundo | 354 |

Decisiones propias del móvil:
- **Hero**: cita y dos fuentes (documento + correo), no las cuatro. Las tres respuestas se mantienen en fila de tres.
- **Beneficios**: rejilla 2×2 con círculos de 58px.
- **Soluciones**: cinco tarjetas apiladas a ancho completo, iconos de 46px. Se pierde la asimetría del desktop pero no la jerarquía: los filetes de color siguen diferenciando.
- **Situaciones**: lista vertical de 78px por fila, índices ámbar.
- **Caso destacado** y **Cómo trabajamos**: raíl vertical.
- **Flexibilidad**: rejilla 3×4, marco 2×2.
- Menú de cabecera colapsado, con la tercera línea en ámbar.

Ritmo cromático móvil: marfil 35,7% · blanco 29,3% · azul claro 23,1% · navy 13,9%. Misma secuencia de superficies que el desktop; ninguna se repite en secciones consecutivas.

## 25. Componentes que cambiarán en Claude Code

Sobre `HCS Logic - Home.dc.html` (v1 aprobado). Nada de esto está aplicado todavía.

| # | Componente | Alcance | Riesgo |
|---|---|---|---|
| 1 | **Tokens de color** | Alta de 8 tokens, sin eliminar ninguno. Ver §26 | Bajo |
| 2 | **Header** | CTA gana `box-shadow: inset 0 -3px 0 #E8A72C` | Bajo |
| 3 | **Hero** | Reescritura de la composición derecha: papeles rotados sobre bloque navy sangrado, cita terracota, tres respuestas con hairline dorada. Copy y botones intactos | **Alto** |
| 4 | **Beneficios** | Fondo a blanco. Círculos de 68px con icono de 34px. Cuarto círculo en ámbar | Medio |
| 5 | **Soluciones** | Fondo a azul claro. Rejilla de 6 columnas, cinco tarjetas 2/2/2/3/3 con filete de color propio | **Alto** |
| 6 | **Pausa editorial** | Solo cambia el asset. Estructura navy sin tocar | Bajo |
| 7 | **Convergencia** | Sección nueva entre Pausa y Situaciones. Sustituye el escenario animado de seis píldoras de la Fase 5.5 por el escenario de ocho piezas → tabla de seis registros → tres columnas de Resultado. **Los tres estados se ejecutan en el Home** (R6), en capas dentro de un contenedor de altura estable | **Alto** |
| 8 | **Situaciones** | Divisorias verticales, índices ámbar 01–06, iconos a 36px, filas de 104px | Medio |
| 9 | **Caso destacado** | Columnas escalonadas 1 / 1.06 / 1.14 con `padding-top` 68/34/0. Filtros y velos por escena. Conector de tres puntos | **Alto** |
| 10 | **Cómo trabajamos** | Círculos de 68px, riel `calc(75% + 24px)`, cuatro estados, botones clicables. Copy nuevo aprobado | **Alto** |
| 11 | **Flexibilidad** | Fondo azul claro. Rejilla de 12 módulos con marco ámbar de rejilla. Tres rótulos aprobados | **Alto** |
| 12 | **CTA final** | Botón principal ámbar, botones apilados, elipse de profundidad, arcos a 0.5, punto con anillo | Medio |
| 13 | **Footer** | Solo el borde superior: `1px #E6DED2` → `2px #E8A72C` | Bajo |

**Los seis de riesgo alto son: Hero (#3), Soluciones (#5), Convergencia (#7), Caso destacado (#9), Cómo trabajamos (#10) y Flexibilidad (#11).** La versión anterior de esta tabla clasificaba Convergencia como *Medio*, contradiciendo al README; se corrige a **Alto** porque su escenario también es un lienzo escalado (900×500 desktop / 342×560 móvil) y porque sustituye por completo al componente ya implementado en la Fase 5.5.

Sus puntos de ruptura reales están documentados en **`v2.1-responsive-decisions.md`**, que debe estar aprobado antes de tocar cualquiera de los seis. Las vistas contextuales escalan un lienzo de 1440 y eso no es una especificación responsive.

## 26. Inventario de tokens

> **Nomenclatura (resolución D2).** El repositorio usa el prefijo `--color-*` en sus once tokens existentes. Los nombres definitivos llevan ese prefijo. Los nombres cortos que aparecían en la versión anterior de este apartado (`--blue-identity`, `--amber`…) quedan anulados. Inventario completo y vinculante: **`v2.1-tokens-inventory.md`**.

### Nuevos (9)

| Token definitivo | Valor | Función | Contraste |
|---|---|---|---|
| `--color-blue-identity` | `#3D6690` | Trazo de icono, filete, conector, borde de estado recorrido | 4,54:1 sobre blanco |
| `--color-blue-identity-text` | `#2F5578` | Todo texto en azul identidad | 6,62:1 sobre marfil |
| `--color-blue-surface` | `#E7EEF5` | Superficie de sección y fondo de icono | — |
| `--color-amber` | `#E8A72C` | Energía: CTA, filete de acción, riel activo, marco | Solo sobre navy o como trazo |
| `--color-amber-surface` | `#FBEDD3` | Fondo de icono y de paso activo | — |
| `--color-terracotta` | `#B4603A` | Fricción y necesidad. Solo trazo y velo | — |
| `--color-terracotta-text` | `#8F4526` | Texto de fricción | 5,74:1 sobre marfil |
| `--color-teal` | `#1C5A50` | Resultado y confirmación. Uso múltiple (Caso destacado, Cómo trabajamos, Convergencia, Soluciones) — corregido en la auditoría BL-5, la implementación nunca lo limitó a un solo uso | 6,93:1 sobre blanco |
| `--color-text-body` | `#4E5865` | Cuerpo de texto largo | 7,54:1 sobre blanco |

`--color-text-body` no figuraba como nuevo en la versión anterior de este apartado pese a estar definido en §1. **Ya está hardcodeado seis veces** en la implementación actual (Benefits, Solutions, FeaturedCase, Flexibility): se formaliza aquí.

Auxiliares de superficie, no de marca:

| Token definitivo | Valor | Uso exclusivo |
|---|---|---|
| `--color-teal-surface` | `#DCE9E5` | Fondo de cuadro de icono verde |
| `--color-amber-ink` | `#3A2704` | Texto sobre botón ámbar. 8,4:1 |
| `--color-border-cool` | `#D4E1EC` | Hairline y borde de tarjeta sobre azul claro |
| `--color-outline-dashed` | `#C3CEDA` | Contorno discontinuo de los 8 módulos no seleccionados de Flexibilidad. **Ningún otro uso** |
| `--color-icon-idle` | `#8B95A2` | Trazo de icono en estado «en espera» de Cómo trabajamos. Decorativo, nunca texto |
| `--color-border-idle` | `#DDD4C6` | Borde de círculo en espera y tramo pendiente del raíl |

### Modificados (3)

| Token | Antes | Ahora | Motivo | Estado en el repo |
|---|---|---|---|---|
| `--color-muted` en estado inactivo | `#9AA3AE` | `#62676F` | 2,31:1 no cumple AA. Ahora 5,15:1 | ✅ **Ya cumplido.** `#9AA3AE` no existe en el código y `--color-muted` ya vale `#62676F` |
| Borde superior del Footer | `1px #E6DED2` | `2px #E8A72C` | Transición desde el CTA | Pendiente |
| Botón principal del CTA | marfil sobre navy | `#E8A72C` sobre `#3A2704` | Presencia de ámbar | Pendiente |

### Eliminados (0)

Ninguno. `--gold-line` `#D6A13C` y `--gold-text` `#8A6215` se conservan con su función original: el ámbar no los sustituye, convive con ellos. `#D6A13C` sigue siendo la hairline decorativa; `#E8A72C` es el color de acción.

**Regla que no cambia:** `#D6A13C` y `#E8A72C` nunca como color de texto sobre marfil o blanco. Todo texto dorado usa `#8A6215`.

## 27. Verificación final

| Comprobación | Resultado |
|---|---|
| Altura desktop | 5.654 px, medida sobre `HCS Logic - Home v2.1 completo.dc.html` |
| Altura móvil | 7.902 px |
| Ritmo cromático desktop | marfil 36,6% · blanco 25,4% · azul claro 21,1% · navy 16,8% — verificado sobre el Home ensamblado |
| Ritmo cromático móvil | marfil 35,7% · blanco 29,3% · azul claro 23,1% · navy 13,9% |
| Superficies consecutivas repetidas | Ninguna, en desktop ni en móvil |
| Figuras reconocibles repetidas | Ninguna. Hero es la única fotografía con una persona identificable en el Home. Caso 03 y Pausa editorial quedan como placeholder documentado hasta recibir los assets de §20 |
| Copy aprobado incorporado | Sí. Cuatro líneas de Cómo trabajamos y tres rótulos de Flexibilidad, en desktop y móvil |
| Copy sin aprobar restante | **Ninguno.** La etiqueta *Todo en un sitio* del Caso 03 quedó confirmada como copy canónico en la Fase V2.1-F (5 ago 2026) y las tres líneas de apoyo de Convergencia se implementaron en la Fase V2.1-E. Coincide con §23, que ya las daba por aprobadas |

## 28. Assets obligatorios

| Archivo | Sección | Estado |
|---|---|---|
| `pausa-editorial-v2-desktop.png` | Pausa editorial | **Obligatorio.** Placeholder documentado en su lugar |
| `pausa-editorial-v2-mobile.png` | Pausa editorial | **Obligatorio** |
| `caso-03-mejora-v2-desktop.png` | Caso destacado 03 | **Obligatorio.** Sustituye `caso-03-mejora.png` |
| `caso-03-mejora-v2-mobile.png` | Caso destacado 03 | **Obligatorio** |

**Pausa editorial:** sin personas reconocibles; mesa, documentos, libreta y portátil cerrado; luz natural; menor dominante beige; algún objeto navy o azul identidad; sin texto embebido.

**Caso 03:** no usar la persona del Hero; persona diferente o manos sin rostro dominante; mesa más despejada; menos papeles; información accesible; mayor luminosidad; continuidad material con Caso 01 y 02; sin celebración; sin dashboard dominante.

Hasta que lleguen, ambas posiciones muestran un placeholder con el brief impreso. **No se sustituyen por imágenes genéricas.**
