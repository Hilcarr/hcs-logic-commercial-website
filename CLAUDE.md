# HCS Logic — Reglas persistentes del proyecto

Reconstrucción de la web comercial de HCS Logic.

**Fuentes de verdad, por orden de precedencia:**

1. **Diseño del Home:** `05-claude-design/handoff-v2.1/specs/visual-rebalancing-v2.1-spec.md` (Visual Rebalancing v2.1, aprobado el 3 ago 2026). Sustituye al Home v1 aprobado en todo lo que se solape.
2. **Responsive:** `05-claude-design/handoff-v2.1/specs/v2.1-responsive-decisions.md`.
3. **Copy:** `uploads/home-copy.md` (no modificar), más las adiciones aprobadas listadas en el spec **§23**.
4. **Assets:** `v2.1-assets-inventory.md`. **Motion:** `motion-spec.md`, con §B y §E archivadas.

Este archivo recoge las reglas que no cambian entre versiones. Cuando una regla de aquí y el spec v2.1 discrepen, **manda este archivo** y hay que actualizarlo explícitamente antes de implementar.

## Copy
- Usar **literalmente** `uploads/home-copy.md`. No reescribir, resumir ni reinterpretar sin autorización.
- Prohibido inventar: métricas, cifras, clientes, resultados, testimonios, reconocimientos, citas entrecomilladas.
- No introducir frases de marca no aprobadas.

## Orden del Home (fijo, no añadir ni fusionar secciones)
Header · Hero · Beneficios · Soluciones · Pausa editorial · **Convergencia** · Situaciones · Caso destacado · Cómo trabajamos · Flexibilidad · CTA final · Footer

Convergencia se incorpora al orden oficial entre Pausa editorial y Situaciones (aprobado en Fase 5.5, confirmado en la resolución B1 de la Fase V2.1-0). Son doce secciones. No añadir ninguna más.

## Navegación
Arquitectura canónica: Inicio · Cómo trabajamos · Problemas que resolvemos · Soluciones · Proyectos · Sobre HCS Logic · Diagnóstico y contacto.
Header usa versión resumida (Soluciones, Cómo trabajamos, Proyectos, Nosotros, Recursos) que dirige a esa arquitectura.
Usar **Proyectos**, nunca "Casos".

## Color (tokens fijos)

### Base y superficies

ivory `#F7F3EC` · ivory-deep `#F1ECE3` · navy `#0B1F3A` · navy-soft `#183452` · navy-ink `#071730` · white `#FFFFFF`
blue-surface `#E7EEF5` (cuarta superficie de sección, v2.1)

### Texto

text `#10233F` · text-body `#4E5865` · muted `#62676F`

### Estructura (solo trazo, nunca texto)

gold-line `#D6A13C` · border `#E6DED2` (cálido, sobre marfil y blanco) · border-cool `#D4E1EC` (sobre azul claro)

### Acentos funcionales (v2.1)

Cada acento tiene **una sola función**. No son colores decorativos y no se usan como dominantes arbitrarios.

| Acento | Token | Función exclusiva | Prohibido |
| --- | --- | --- | --- |
| Azul identidad | `#3D6690` · texto `#2F5578` | Iconos, enlaces, conectores y estados activos | Nunca como fondo de sección entera |
| Ámbar | `#E8A72C` · superficie `#FBEDD3` · texto sobre ámbar `#3A2704` | Acción y energía: CTA, riel activo, marco, índices | Nunca como color de texto sobre marfil o blanco |
| Terracota | `#B4603A` · texto `#8F4526` | Necesidad, fricción y estado inicial | Nunca en botones ni CTA. Nunca decorativa |
| Verde petróleo | `#1C5A50` · superficie `#DCE9E5` | Resultado y confirmación | Solo cuando hay un resultado real. Nunca decorativo |

### Regla de los tres dorados (crítica)

Coexisten tres y **no son intercambiables**: `#D6A13C` solo trazo · `#E8A72C` solo acción · `#8A6215` **el único dorado que puede ser texto** sobre marfil o blanco. Ni `#D6A13C` ni `#E8A72C` se usan nunca como color de texto sobre fondo claro.

### Fuera del Home

Cobalto, azul neón, morado dominante, cyan SaaS y degradados tecnológicos.

## Tipografía
Titulares: Source Serif 4. Cuerpo/UI: Source Sans 3. Máximo dos familias.
Escala fluida con `clamp()`. Medida de lectura 58–68 caracteres.

## Espaciado, radios, sombras
Base 8px. Contenedor 1280px. Márgenes 24 / 40 / 64.
Radios: 0 / 2 / 8 (botón y tarjeta) / 14 (media) / 999 (píldora de etiqueta).
Sombras: sm `0 1px 2px rgba(11,31,58,.05)` · md `0 8px 24px -12px rgba(11,31,58,.10)` · lg `0 24px 60px -24px rgba(11,31,58,.14)`.

## Prohibiciones visuales
Sin estética SaaS. Sin dashboard protagonista. Sin núcleo central conectado, isotipo como motor ni arquitectura radial en el Hero. Sin Material Symbols. Sin decoración sin función.

### Superficies comparables (sustituye a «sin cinco o seis tarjetas idénticas»)

Se permiten **cinco superficies comparables en Soluciones**, con la misma jerarquía y sin ninguna destacada sobre las demás. A cambio, son obligatorias las tres condiciones siguientes:

- **Diferenciación funcional visible**: filete superior de color, fondo de cuadro de icono e icono propio. La diferencia debe significar algo (entrada · ejecución · conexión · a medida), no ser variedad decorativa.
- **Nunca cinco cards SaaS genéricas**: sin sombras iguales apiladas, sin badges de tipo «popular», sin retículas de features con checks.
- **Nunca jerarquizadas por precio ni por nivel comercial**. Ninguna puede leerse como básica, estándar o premium.

Fuera de Soluciones sigue vigente la prohibición: no repetir cinco o seis superficies idénticas consecutivas sin diferenciación funcional.

## Assets
Logos oficiales en `assets/` (copias de `uploads/`). No reconstruir el logo. No aplicar `invert`/`brightness-0`.

## Imágenes
Placeholders documentados hasta recibir las definitivas. Cada uno indica: propósito, proporción, encuadre, zona segura, posición del sujeto, versión desktop y móvil.
**Nunca sustituir un asset pendiente por una imagen genérica o aproximada.**

### Diversidad de personas (v2.1)

Ninguna figura reconocible aparece en más de una sección. La coherencia fotográfica se mantiene por luz, temperatura de color, profundidad de campo y tipo de espacio, **nunca repitiendo a la misma persona**. Al menos una sección con imagen debe ser escena sin personas. Ningún elemento superpuesto puede cubrir rostros.

## Responsive

Rangos oficiales (v2.1): **≥1280** desktop completo · **1024–1279** desktop compacto · **768–1023** tablet · **641–767** tablet estrecha · **≤640** móvil.

Reglas que no se negocian:

- **Prohibido escalar el Home.** Las vistas de 1440 del handoff usan `ResizeObserver` + `transform: scale()` y son artefactos de revisión, nunca una técnica de producción.
- Cada composición se define por rango; el móvil **no** es el desktop apilado.
- Ningún componente puede depender de un valor mágico atado a un solo ancho: la geometría se deriva de variables CSS.

## Pendientes de confirmación antes de producción

- **Bloqueo de lanzamiento — cuatro assets obligatorios**: `pausa-editorial-v2-desktop.png`, `pausa-editorial-v2-mobile.png`, `caso-03-mejora-v2-desktop.png`, `caso-03-mejora-v2-mobile.png`. Hasta que lleguen, ambas posiciones muestran placeholder con el brief impreso. Ver `v2.1-launch-blockers.md`.
- Correo temporal de lanzamiento: `hilcarr@gmail.com`. Sustituir por el correo corporativo @hcslogic.com cuando el dominio y el servicio de correo estén configurados.

## Base de código
`uploads/code.html` (export de Stitch) es referencia **estructural** únicamente. No usar como base de código.
