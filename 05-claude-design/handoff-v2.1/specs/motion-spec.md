# HCS Logic — Motion Language Spec

Base original: `HCS Logic — Home Commercial — Visual Design Approved v1.dc.html` (Home v1).

## Estado tras la Fase V2.1-0 (3 ago 2026)

Este documento se escribió contra el Home **v1**. Visual Rebalancing v2.1 reescribe la composición de seis componentes, y con ella parte de este spec deja de aplicar.

| Sección | Estado | Motivo |
|---|---|---|
| **§0 Principios y tokens** | ✅ **Vigente y vinculante** | Easings, duraciones, stagger, distancias, reduced motion y reglas transversales no cambian con v2.1 |
| **§A Hero** | 🟡 **Vigente con revisión** | Los tiempos y el patrón se conservan; los elementos A6/A7 (dos overlays) ya no existen: v2.1 tiene cuatro papeles, cita y tres respuestas. Reasignar al implementar el Hero v2.1 (§5 del spec visual) |
| **§B Convergencia de seis píldoras** | 🗄️ **ARCHIVADO** | Sustituido por §7 del spec visual. Ver abajo |
| **§C Caso destacado** | 🟡 **Vigente con revisión** | El patrón (IntersectionObserver, una vez, stagger 01→02→03) se conserva. La prohibición de conectores queda anulada: v2.1 añade el conector de tres puntos en cabecera (§14) |
| **§D Restricciones de rendimiento** | ✅ **Vigente y vinculante** | Sin excepciones |
| **§E Qué NO debe modificarse** | 🗄️ **ARCHIVADO** | Enumeraba los componentes del Home v1 como intocables. v2.1 los reescribe por mandato. Ver abajo |

**Regla de precedencia:** cuando este documento y `visual-rebalancing-v2.1-spec.md` discrepen, **manda el spec visual v2.1**.

---

## 0. Principios

| Principio | Significado | Traducción en movimiento |
|---|---|---|
| Converger | Lo disperso se acerca y encuentra estructura | Trayectorias curvas discretas hacia un eje común |
| Estructurar | La información se alinea y simplifica | Aparición secuencial en orden, hairlines que se trazan |
| Confirmar | El movimiento termina en claridad | Estado final estable, sin bucle ni residuo |

### Tokens de movimiento

```
--ease-entrada: cubic-bezier(.22, .61, .36, 1);   /* entradas, convergencia */
--ease-salida:  cubic-bezier(.4, 0, 1, 1);
--ease-suave:   cubic-bezier(.33, 0, .2, 1);      /* zoom ambiental, opacidad larga */

--dur-xs: 240ms   --dur-s: 400ms   --dur-m: 600ms   --dur-l: 900ms   --dur-xl: 1150ms
--stagger: 90ms   (máx. 6 elementos encadenados)

--shift-s: 8px    --shift-m: 16px   --shift-l: 24px   /* distancia máx. de traslación */
```

Reglas transversales:
- Solo se animan `opacity`, `transform`, `offset-distance`, `clip-path`. Nunca `top/left/width/height/margin`.
- Distancia de traslación **máxima 24px** en desktop, **16px** en móvil.
- Ninguna animación supera **1200ms**.
- Ningún movimiento es infinito. Todo termina en un estado estable.
- Sin parallax de scroll, sin rebote (overshoot), sin blur animado.

### Reduced motion (global)

`@media (prefers-reduced-motion: reduce)`: todas las secuencias saltan al **estado final** en un único fade de 150ms. Sin traslación, sin zoom, sin trazado de líneas, sin stagger. Los controles de "reproducir" quedan visibles pero aplican el estado final directamente.

---

## A. HERO

Trigger: `load` (una sola vez). No re-dispara en scroll.
No añadir objetos ni tarjetas nuevas. La estructura del Hero es la aprobada.

| # | Elemento | Estado inicial | Estado final | Duración | Delay | Easing |
|---|---|---|---|---|---|---|
| A1 | H1 (`Resolvemos problemas reales…`) | `opacity: 0; translateY(16px)` | `opacity: 1; translateY(0)` | 600ms | 80ms | entrada |
| A2 | Párrafo de apoyo | `opacity: 0; translateY(12px)` | natural | 500ms | 260ms | entrada |
| A3 | Botones (bloque, no uno a uno) | `opacity: 0; translateY(12px)` | natural | 500ms | 380ms | entrada |
| A4 | Línea de refuerzo (`Soluciones adaptadas…`) | `opacity: 0` | `opacity: 1` | 400ms | 500ms | suave |
| A5 | Fotografía | `opacity: 0; clip-path: inset(0 0 8% 0)` | `opacity: 1; inset(0 0 0 0)` | 900ms | 200ms | entrada |
| A6 | Overlay 1 (`Necesitamos mejorar el seguimiento…`) | `opacity: 0; translateY(10px)` | natural | 500ms | 900ms | entrada |
| A7 | Overlay 2 (`Una solución adaptada a tu operación.`) | `opacity: 0; translateY(10px)` | natural | 500ms | 1090ms | entrada |

**Zoom ambiental (A5):** `scale(1)` → `scale(1.02)` en **8000ms**, `--ease-suave`, `forwards`, una sola pasada. Nunca vuelve ni se repite. Se aplica al `<img>` dentro del contenedor con `overflow: hidden`, no al contenedor.

**Móvil (≤640px):**
- A6 entra; **A7 no existe en móvil** (`showSecondOverlay` ya es `false`) — no animarlo.
- Traslaciones reducidas a 10px.
- Zoom ambiental **desactivado** (coste de repintado en la imagen a ancho completo).
- H1 y párrafo pueden entrar juntos (delay de A2 a 180ms) para no retrasar la lectura.

**H1 progresivo:** por bloque completo, con un segundo tramo opcional para la línea en cursiva (`avanzar tu negocio.`) con +120ms de delay. **No** animar palabra por palabra ni letra por letra.

**Rendimiento:** `will-change: opacity, transform` solo mientras dura la animación; retirarlo en `animationend`. La imagen del Hero es LCP → `fetchpriority="high"`, y su fade nunca debe retrasar la pintura (opacidad inicial 0 solo si la imagen ya está decodificada; si no, entra sin animación).

**No modificar:** posiciones, tamaños, tipografía, copy, orden ni la altura del Hero. El layout final debe ser idéntico al aprobado con las animaciones deshabilitadas.

---

## B. CONVERGENCIA DE INFORMACIÓN — 🗄️ ARCHIVADO

> **No implementar.** Esta sección describe el escenario de **seis píldoras** que convergen a un eje dorado, implementado en la Fase 5.5 (`src/components/motion/Convergence.astro`). Visual Rebalancing v2.1 lo sustituye por completo: §7 del spec visual define **ocho piezas heterogéneas → tabla normalizada de seis registros → banda de tres columnas**, y en el Home entra únicamente el estado final.
>
> Se conserva a continuación como **registro de la versión anterior**. Sus tiempos concretos no aplican; sus principios (trayectorias discretas, estado final estable, sin bucle, reduced motion salta al final) sí, y ya están recogidos en §0.

Archivo del prototipo: `05-claude-design/approved/HCS Logic - Motion - Convergencia.dc.html`.

Escena: seis fuentes — documento, email, mensaje, formulario, llamada, hoja de cálculo — pasan de dispersión a claridad, seguimiento y acción.

| Fase | Qué ocurre | Duración | Delay desde inicio | Easing |
|---|---|---|---|---|
| 0 · Dispersión | Seis píldoras repartidas, `opacity: .55` | — | 0 | — |
| 1 · Converger | Cada píldora recorre su `offset-path` curva hasta el eje; `opacity → 1` | 1150ms | 500ms + stagger 90ms | entrada |
| 2 · Estructurar | El eje vertical gold-line se traza `scaleY(0 → 1)` desde arriba | 700ms | 1750ms | entrada |
| 3 · Confirmar | Bloque de resultados (Claridad · Seguimiento · Acción) `opacity 0→1`, `translateY(8px → 0)` | 600ms | 2350ms | entrada |

- Trayectorias: `offset-path: path(...)` en coordenadas del lienzo 720×430, `offset-rotate: 0deg` (los iconos no rotan).
- Estado final **estable y permanente**. Botón "Reproducir" para repetir bajo demanda.
- Iconos de trazo fino: `stroke-width: 1.2`, `stroke: #0B1F3A`, sin relleno.
- Paleta: marfil `#F7F3EC`, blanco `#FFFFFF`, navy `#0B1F3A`, borde `#E6DED2`, eje y checks `#D6A13C` / texto dorado `#8A6215`.
- Prohibido: dashboard, nodos brillantes, partículas, glow, morado, cyan, movimiento infinito, estética SaaS.
- Móvil: lienzo pasa a vertical (dispersión arriba → eje abajo), trayectorias recalculadas, stagger 60ms, duración 900ms.
- Reduced motion: se muestra directamente la fase 3.

Antes de integrarlo en el Home hace falta decisión de ubicación y aprobación de copy. No añadir secciones por iniciativa propia.

---

## C. CASO DESTACADO — secuencia editorial

Sección `#caso` (`Del desorden a la claridad`), tres pasos con imagen: situación → intervención → mejora.

Trigger: `IntersectionObserver`, `threshold: 0.25`, `rootMargin: 0px 0px -10% 0px`, **una sola vez** (`unobserve` tras disparar).

| # | Elemento | Estado inicial | Estado final | Duración | Delay | Easing |
|---|---|---|---|---|---|---|
| C0 | Bloque de texto izquierdo (etiqueta, H2, párrafo) | `opacity: 0; translateY(16px)` | natural | 600ms | 0 | entrada |
| C1 | Paso 01 · imagen + pie | `opacity: 0; translateY(20px)`, imagen `scale(1.015)` | `opacity: 1; translateY(0); scale(1)` | 700ms | 150ms | entrada |
| C2 | Paso 02 | ídem | ídem | 700ms | 400ms | entrada |
| C3 | Paso 03 | ídem | ídem | 700ms | 650ms | entrada |
| C4 | Hairline superior de cada pie (`border-top`) | `scaleX(0)` origen izquierda | `scaleX(1)` | 500ms | +200ms sobre su paso | entrada |

- La lectura es **secuencial y editorial**: 01 → 02 → 03. Sin flechas, sin conectores, sin diagrama de workflow, sin numeración animada.
- Las imágenes no se recortan ni se desplazan durante la animación: el `object-position` aprobado es fijo.
- Móvil (una columna): mismo orden, stagger reducido a 180ms, traslación 12px, sin `scale` en la imagen.
- Reduced motion: las tres escenas visibles de inmediato.

---

## D. Restricciones de rendimiento

- Presupuesto: ≤ 60ms de trabajo de main thread por secuencia; nada de animar durante el scroll continuo.
- Todo con CSS transitions/keyframes. Sin librerías de animación, sin JS por frame, sin `requestAnimationFrame` de scroll.
- Máximo **una** secuencia activa por viewport.
- `IntersectionObserver` compartido; desconectar cada elemento al dispararse.
- No animar elementos por encima del pliegue mediante scroll: el Hero anima al cargar.
- Sin `filter`, sin `box-shadow` animada, sin `backdrop-filter`.
- CLS = 0: ningún estado inicial altera el flujo. Solo `opacity`/`transform`, con el espacio ya reservado.

## E. Qué NO debe modificarse — 🗄️ ARCHIVADO

> **Anulado por Visual Rebalancing v2.1.** Esta sección congelaba el Home v1 completo: paleta, tokens, espaciado y los once componentes. v2.1 reescribe por mandato seis de ellos, añade nueve tokens y cambia el ritmo de superficies. Aplicarla tal cual bloquearía toda la implementación.

Texto original, como registro:

> Estructura y orden de secciones · copy · navegación y arquitectura · paleta y tokens · tipografía y escala · espaciado aprobado · Header, Hero, Beneficios, Soluciones, Pausa editorial, Situaciones, Caso destacado, Cómo trabajamos, Flexibilidad, CTA final, Footer · assets y `object-position` de las imágenes del Caso · alturas y proporciones del layout aprobado.
>
> Con las animaciones deshabilitadas, el resultado renderizado debe ser **idéntico píxel a píxel** al diseño aprobado v1.

### Lo que sí sigue vigente de esta sección

Un principio, reformulado contra v2.1:

**Con las animaciones deshabilitadas, el resultado renderizado debe ser idéntico al diseño v2.1 aprobado.** El motion nunca es responsable del layout: ningún estado inicial puede alterar el flujo, y CLS debe ser 0. Sigue prohibido que una animación modifique copy, orden de secciones, navegación, tipografía o `object-position`.
