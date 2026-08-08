// Fase 6 — helper compartido para el patrón "revelar una sola vez al entrar en viewport",
// usado ya de forma manual (duplicada) en FeaturedCase/Convergence. Evita repetir el mismo
// IntersectionObserver + gate de reduced motion en cada sección nueva de la Fase 6.
export function revealOnView(
  target: Element,
  onEnter: () => void,
  options: { threshold?: number; rootMargin?: string } = {}
): void {
  const reducedQuery = window.matchMedia('(prefers-reduced-motion: reduce)');

  if (reducedQuery.matches) {
    onEnter();
    return;
  }

  const observer = new IntersectionObserver(
    (entries, obs) => {
      for (const entry of entries) {
        if (entry.isIntersecting) {
          onEnter();
          obs.unobserve(target);
        }
      }
    },
    { threshold: options.threshold ?? 0.2, rootMargin: options.rootMargin ?? '0px 0px -10% 0px' }
  );
  observer.observe(target);
}

// will-change temporal: se aplica justo antes de revelar y se retira en el primer
// transitionend de cada elemento (nunca permanente).
export function primeWillChange(elements: (Element | null)[], value: string): void {
  for (const el of elements) {
    if (!(el instanceof HTMLElement)) continue;
    el.style.willChange = value;
    el.addEventListener('transitionend', () => { el.style.willChange = 'auto'; }, { once: true });
  }
}
