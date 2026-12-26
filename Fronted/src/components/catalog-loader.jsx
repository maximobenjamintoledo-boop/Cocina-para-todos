import { ChefHat } from 'lucide-react';
import { useEffect, useState } from 'react';

const STEPS = [
  'Buscando recetas…',
  'Picando la cebolla…',
  'Midiendo los ingredientes…',
  'Precalentando el horno…',
  'Revisando que todo sea Sin TACC…',
  'Emplatando…',
];
const SKELETONS = 6;

// Si un cargador reemplaza a otro (sesión -> catálogo), la barra sigue desde donde iba.
let startedAt = 0;
let lastUnmount = 0;
const CONTINUE_WINDOW = 600;

/**
 * Progreso estimado: avanza rápido al principio y se frena cerca del 95 %,
 * así nunca parece trabado ni llega al final antes de que lleguen los datos.
 */
function progressAt(elapsed) {
  return 4 + 91 * (1 - Math.exp(-elapsed / 1400));
}

function useFakeProgress() {
  const [progress, setProgress] = useState(() => {
    const now = Date.now();
    if (now - lastUnmount > CONTINUE_WINDOW) startedAt = now;
    return progressAt(now - startedAt);
  });
  useEffect(() => {
    const id = setInterval(() => setProgress(progressAt(Date.now() - startedAt)), 120);
    return () => {
      clearInterval(id);
      lastUnmount = Date.now();
    };
  }, []);
  return progress;
}

function SkeletonCard() {
  return (
    <div aria-hidden="true" className="overflow-hidden rounded-3xl border border-borde bg-white shadow-sm">
      <div className="skeleton aspect-video" />
      <div className="space-y-3 p-5">
        <div className="skeleton h-5 w-24 rounded-full" />
        <div className="skeleton h-5 w-4/5 rounded-lg" />
        <div className="skeleton h-4 w-2/5 rounded-lg" />
        <div className="flex gap-2 border-t border-borde pt-3">
          <div className="skeleton h-11 flex-1 rounded-full" />
          <div className="skeleton h-11 w-24 rounded-full" />
        </div>
      </div>
    </div>
  );
}

/** Pantalla de carga del catálogo: barra con avance, mensajes que rotan y tarjetas esqueleto. */
export default function CatalogLoader({ label = 'Cargando recetas', cards = SKELETONS }) {
  const progress = useFakeProgress();
  const step = STEPS[Math.min(STEPS.length - 1, Math.floor(progress / (95 / STEPS.length)))];

  return (
    <div className="fade-in">
      <div className="mx-auto mb-10 max-w-md text-center">
        <span className="mx-auto mb-4 flex h-14 w-14 items-center justify-center rounded-2xl bg-tomate-claro text-tomate">
          <ChefHat size={28} aria-hidden="true" className="loader-bounce" />
        </span>
        <div
          role="progressbar"
          aria-label={label}
          aria-valuemin={0}
          aria-valuemax={100}
          aria-valuenow={Math.round(progress)}
          className="h-2.5 overflow-hidden rounded-full bg-lino"
        >
          <div
            className="loader-stripes h-full rounded-full bg-tomate transition-[width] duration-150 ease-linear"
            style={{ width: `${progress}%` }}
          />
        </div>
        <p className="mt-3 flex justify-between text-sm text-cacao-suave">
          <span aria-live="polite">{step}</span>
          <span className="font-bold tabular-nums text-tomate">{Math.round(progress)} %</span>
        </p>
      </div>
      {cards > 0 && (
        <div className="grid gap-6 sm:grid-cols-2 xl:grid-cols-3">
          {Array.from({ length: cards }, (_, i) => (
            <SkeletonCard key={i} />
          ))}
        </div>
      )}
    </div>
  );
}
