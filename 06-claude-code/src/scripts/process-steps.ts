// Cómo trabajamos v2.1 — máquina de pasos (Fase V2.1-F).
// Vive fuera del componente para que Process.astro no acumule markup, estilos y lógica en
// un solo archivo (mismo criterio que convergence-motion.ts en la Fase V2.1-E).
//
// Reglas que implementa (v2.1-responsive-decisions.md §8, resolución D9):
//   · Paso 01 activo de inicio, SIN autoplay: solo cambia con la interacción del usuario.
//   · Cada paso es un <button> real: Tab navega, Enter y Espacio activan de forma nativa.
//   · aria-current="step" marca el paso activo; el contador textual lo dobla en palabras,
//     así el estado nunca depende solo del color.
//   · Sin aria-live: el foco ya está en el botón pulsado y su aria-current cambia con él.

const TOTAL = 4;

export function initProcessSteps(section: HTMLElement): void {
  const list = section.querySelector<HTMLElement>('[data-process-steps]');
  const counter = section.querySelector<HTMLElement>('[data-process-counter]');
  const buttons = Array.from(section.querySelectorAll<HTMLButtonElement>('[data-process-step]'));
  if (!list || buttons.length === 0) return;

  function setStep(step: number) {
    list!.style.setProperty('--step', String(step));
    // El relleno del riel confirma en verde solo al alcanzar el último paso
    list!.toggleAttribute('data-final', step === TOTAL);

    for (const button of buttons) {
      const index = Number(button.dataset.processStep);
      const item = button.closest<HTMLElement>('.process__step');
      if (!item) continue;

      const state = index < step ? 'done' : index === step ? 'current' : 'idle';
      item.dataset.state = state;

      if (state === 'current') {
        button.setAttribute('aria-current', 'step');
      } else {
        button.removeAttribute('aria-current');
      }
    }

    if (counter) counter.textContent = `Paso ${String(step).padStart(2, '0')} de ${TOTAL}`;
  }

  for (const button of buttons) {
    button.addEventListener('click', () => {
      setStep(Number(button.dataset.processStep));
    });
  }
}
