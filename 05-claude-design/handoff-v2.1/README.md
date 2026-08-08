# HCS Logic — Handoff Visual Rebalancing v2.1

Paquete de transferencia para Claude Code.

Fecha: 3 ago 2026 · actualizado tras el cierre de la Fase V2.1-G (5 ago 2026).

## Estado de implementación

**Las ocho fases estructurales (V2.1-0 a V2.1-G) están completadas.** El Home v2.1 está implementado en `06-claude-code/`, con las doce secciones en el orden canónico, responsive validado en trece anchuras, motion conforme a `motion-spec.md`, y QA técnico global superado (build, consola, accesibilidad, reduced motion, sin JavaScript, rendimiento — detalle completo en `specs/v2.1-g-qa-report.md`).

**Esto NO es la aprobación estética definitiva.** La Fase V2.1-G cerró calidad técnica y comportamiento explícitamente, no equilibrio visual. Quedan activos siete bloqueos de lanzamiento — ver `specs/v2.1-launch-blockers.md`: los cuatro archivos fotográficos pendientes (BL-1, BL-2), el correo corporativo (BL-3), la revisión visual estética final (BL-6) y la integración de la galería definitiva de iconos y figuras (BL-7). El Home no está listo para publicación.

---

## Qué contiene

```
06-visual-rebalancing-v2-1/
├── specs/
│   ├── visual-rebalancing-v2.1-spec.md   ← documento maestro, 28 apartados
│   └── motion-spec.md                     ← Motion Language v1 (no implementar aún)
├── design/
│   ├── HCS Logic - Home superior en contexto.dc.html
│   ├── HCS Logic - Home inferior en contexto.dc.html
│   ├── HCS Logic - Home v2.1 completo.dc.html
│   ├── HCS Logic - Home v2.1 movil.dc.html
│   ├── HCS Logic - Rebalancing v2.dc.html   ← canvas de exploraciones (4 turnos)
│   └── support.js
├── screenshots/          ← 19 capturas
└── assets/               ← solo los assets vigentes
```

## Por dónde empezar

1. `specs/visual-rebalancing-v2.1-spec.md` — el documento maestro. §25 lista los 13 componentes que cambian con su nivel de riesgo; §26 el inventario exacto de tokens.
2. `screenshots/home-superior-contexto.png` y `home-inferior-contexto.png` — el Home v2.1 desktop en dos mitades.
3. `screenshots/home-v2-1-movil-390.png` — el móvil completo.

## Advertencias antes de implementar

**Las vistas contextuales NO son una especificación responsive.** `HCS Logic - Home superior/inferior en contexto.dc.html` escalan un lienzo fijo de 1440 con `ResizeObserver` + `transform: scale()`. Es un artefacto de revisión desktop. La implementación real no debe escalar el Home; necesita puntos de ruptura reales por componente, y esos todavía no están documentados (§23, punto 5).

`HCS Logic - Home v2.1 movil.dc.html` sí es una composición móvil real a 390, con lógica propia por sección — no el desktop apilado.

**Los seis componentes de riesgo alto** (Hero, Soluciones, Caso destacado, Cómo trabajamos, Flexibilidad, y la sección nueva de Convergencia) requieren sus estados intermedios definidos antes de tocar código.

**Dos assets obligatorios sin entregar** (§28). Hasta que lleguen, la Pausa editorial y el Caso 03 muestran un placeholder con el brief impreso. No sustituir por imágenes genéricas.

- `pausa-editorial-v2-desktop.png` / `-mobile.png`
- `caso-03-mejora-v2-desktop.png` / `-mobile.png` — sustituyen a `caso-03-mejora.png`, cuyo protagonista es la misma persona del Hero

`assets/` en este paquete contiene solo los archivos vigentes. `caso-03-mejora.png` se ha excluido deliberadamente.

**Motion:** `motion-spec.md` está escrito contra el Home v1. Los principios y tokens siguen vigentes, pero las secciones B y C hay que revisarlas contra v2.1 antes de implementarlas.

## Cifras de referencia

| | Desktop 1440 | Móvil 390 |
|---|---|---|
| Altura total | 5.654 px | 7.902 px |
| Marfil | 36,6% | 35,7% |
| Blanco | 25,4% | 29,3% |
| Azul claro | 21,1% | 23,1% |
| Navy | 16,8% | 13,9% |

Home v1 aprobado: 5.023 px. v2.1 es un 12,6% más alto.

## Copy

Aprobado e incorporado: las cuatro líneas de Cómo trabajamos y los tres rótulos de Flexibilidad (Lo disponible · Lo necesario · La solución adecuada).

**No queda copy pendiente de aprobación.** La etiqueta *Todo en un sitio* del Caso 03 quedó confirmada como copy canónico en la Fase V2.1-F (5 ago 2026); las tres líneas de apoyo de la banda de Convergencia se aprobaron e implementaron en la Fase V2.1-E. Ninguno procede de `home-copy.md`, y ninguno se amplía: no se introduce copy nuevo.
