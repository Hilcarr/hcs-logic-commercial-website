// Convergencia v2.1 — Fase V2.1-E. Máquina de estados de Convergence.astro, extraída a
// un módulo propio en el cierre técnico de la fase (componente por encima de 800 líneas).
// Importado como side-effect desde el <script> de Convergence.astro: mismo momento de
// ejecución que el <script> inline original (bundle type="module", tras parsear el DOM).
import { revealOnView, primeWillChange } from '../../scripts/reveal-on-view';

type ConvState = 'dispersion' | 'normalizacion' | 'resultado';

const LABELS: Record<ConvState, string> = {
  dispersion: 'Dispersión',
  normalizacion: 'Normalización',
  resultado: 'Resultado',
};

// Resolución R-7. Solo se ajustan durante QA si hay un problema visual real.
const T = {
  viewportWait: 180,
  entrada: 500,
  holdDispersion: 650,
  toNormalizacion: 500,
  holdNormalizacion: 700,
};

const roots = document.querySelectorAll<HTMLElement>('[data-convergence]');

for (const root of roots) {
  const stage = root.querySelector<HTMLElement>('[data-conv-stage]');
  if (!stage) continue;

  const phaseLabel = root.querySelector<HTMLElement>('[data-phase-label]');
  const replayBtn = root.querySelector<HTMLButtonElement>('[data-replay]');
  const reducedQuery = window.matchMedia('(prefers-reduced-motion: reduce)');

  const pieces = Array.from(root.querySelectorAll<HTMLElement>('.convergence__piece'));
  const rows = Array.from(root.querySelectorAll<HTMLElement>('.convergence__table tbody tr'));
  const resultBits = Array.from(
    root.querySelectorAll<HTMLElement>(
      '.convergence__result-rule, .convergence__result-index, .convergence__result-title, .convergence__result-support, .convergence__result-hairline'
    )
  );

  let timers: ReturnType<typeof setTimeout>[] = [];

  function setState(state: ConvState) {
    stage!.dataset.convState = state;
    if (phaseLabel) phaseLabel.textContent = `Estado: ${LABELS[state]}`;
  }

  function clear() {
    for (const timer of timers) clearTimeout(timer);
    timers = [];
  }

  // Una sola ejecución (regla 3): revealOnView se desconecta tras el primer
  // isIntersecting y nada vuelve a observarlo. El flag protege de una segunda
  // llamada externa (HMR en desarrollo, botón Reproducir).
  let hasRun = false;

  function runSequence(force = false) {
    if (hasRun && !force) return;
    hasRun = true;
    clear();

    if (reducedQuery.matches) {
      setState('resultado');
      return;
    }

    timers.push(
      setTimeout(() => {
        primeWillChange(pieces, 'opacity, transform');
        setState('dispersion');
      }, T.viewportWait)
    );

    const tNormalizacion = T.viewportWait + T.entrada + T.holdDispersion;
    timers.push(
      setTimeout(() => {
        primeWillChange(rows, 'opacity, transform');
        setState('normalizacion');
      }, tNormalizacion)
    );

    timers.push(
      setTimeout(() => {
        primeWillChange(resultBits, 'opacity, transform');
        setState('resultado');
      }, tNormalizacion + T.toNormalizacion + T.holdNormalizacion)
    );
  }

  try {
    if (reducedQuery.matches) {
      // Salta directo a Resultado, sin pasar por los otros dos estados (regla 6)
      setState('resultado');
    } else if (root.dataset.trigger === 'view') {
      revealOnView(stage, () => runSequence(), { threshold: 0.3, rootMargin: '0px 0px -10% 0px' });
    } else {
      runSequence();
    }
  } catch {
    // Degradación: ante cualquier fallo, el estado persistente y accesible
    setState('resultado');
  }

  replayBtn?.addEventListener('click', () => {
    clear();
    // Reinicio limpio desde el estado de espera, solo en /dev/convergencia
    delete stage.dataset.convState;
    for (const el of [...pieces, ...rows, ...resultBits]) el.style.willChange = 'auto';
    window.requestAnimationFrame(() => runSequence(true));
  });
}
