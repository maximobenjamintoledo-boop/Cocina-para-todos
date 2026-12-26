import { useEffect, useRef, useState } from 'react';
import { NUTRITION_DISCLAIMER } from '../nutrition-diet/calories.js';
import RecipeCard from './recipe-card.jsx';
import { useOpenRecipe } from './use-open-recipe.js';

const PAGE_SIZE = 24;
const STAGGER_MS = 60;
const MAX_STAGGER = 12;

// Recetas que ya hicieron su entrada en esta visita: al filtrar o volver a una pantalla
// aparecen al instante, sin repetir la animación.
const entered = new Set();

/** Demora de entrada de cada tarjeta nueva, una tras otra; null si ya se mostró antes. */
function useEntranceDelays(ids) {
  const delays = useRef(new Map());
  let fresh = 0;
  for (const id of ids) {
    if (!delays.current.has(id)) {
      delays.current.set(id, entered.has(id) ? null : Math.min(fresh++, MAX_STAGGER) * STAGGER_MS);
    }
  }
  useEffect(() => {
    ids.forEach((id) => entered.add(id));
  });
  return delays.current;
}

const EMPTY_TEXT =
  'No encontramos recetas con los filtros seleccionados. Probá quitando alguno de los filtros o modificando la búsqueda.';

/** Grilla reutilizable para cualquier selección de recetas (categoría, dieta, guardadas). */
export default function RecipeGrid({ recipes, emptyText = EMPTY_TEXT, limit, showDisclaimer = true }) {
  const [visible, setVisible] = useState(PAGE_SIZE);
  const openRecipe = useOpenRecipe();
  const shown = recipes.slice(0, limit ?? visible);
  const delays = useEntranceDelays(shown.map((r) => r.id));

  if (recipes.length === 0) {
    return <p className="rounded-3xl border border-dashed border-borde bg-white p-8 text-center text-cacao-suave">{emptyText}</p>;
  }

  return (
    <>
      <ul className="grid gap-6 sm:grid-cols-2 xl:grid-cols-3">
        {shown.map((recipe) => {
          const delay = delays.get(recipe.id);
          return (
            <li
              key={recipe.id}
              className={delay === null ? undefined : 'card-in'}
              style={delay ? { animationDelay: `${delay}ms` } : undefined}
            >
              <RecipeCard recipe={recipe} onOpen={openRecipe} />
            </li>
          );
        })}
      </ul>
      {!limit && shown.length < recipes.length && (
        <button
          type="button"
          onClick={() => setVisible((n) => n + PAGE_SIZE)}
          className="mx-auto mt-8 block min-h-11 rounded-full border border-tomate px-6 text-sm font-bold text-tomate hover:bg-tomate-claro"
        >
          Ver más recetas ({recipes.length - shown.length} restantes)
        </button>
      )}
      {showDisclaimer && <p className="mt-6 text-center text-xs text-cacao-suave">{NUTRITION_DISCLAIMER}.</p>}
    </>
  );
}
