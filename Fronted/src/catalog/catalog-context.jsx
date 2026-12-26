import { createContext, useCallback, useContext, useEffect, useState } from 'react';
import { fetchRecipes, readCachedRecipes } from './recipes-api.js';

const CatalogContext = createContext(null);
const LOADING = { status: 'loading', recipes: [], source: null };

// La consulta se lanza apenas carga la app (ver main.jsx), en paralelo con la sesión,
// y no recién cuando se monta el catálogo.
let firstRequest = null;
export function preloadCatalog() {
  firstRequest ??= fetchRecipes();
  return firstRequest;
}

function takeRequest() {
  const request = firstRequest ?? fetchRecipes();
  firstRequest = null;
  return request;
}

function initialState() {
  const cached = readCachedRecipes();
  return cached ? { status: 'ready', recipes: cached, source: 'cache' } : LOADING;
}

/** Una sola consulta compartida por todas las pantallas. */
export function CatalogProvider({ children }) {
  const [state, setState] = useState(initialState);

  // background: ya hay recetas en pantalla (copia local), se actualizan sin mostrar la carga.
  const load = useCallback(async (background = false) => {
    if (!background) setState((previous) => ({ ...previous, status: 'loading' }));
    try {
      const { recipes, source } = await takeRequest();
      setState((previous) =>
        // Sin conexión: mejor la copia de la última visita que el catálogo de muestra.
        background && source === 'sample' && previous.recipes.length > 0
          ? previous
          : { status: 'ready', recipes, source },
      );
    } catch (error) {
      console.error('[catalog] No se pudo cargar el catálogo:', error?.message ?? error);
      setState((previous) => (background ? previous : { status: 'error', recipes: [], source: null }));
    }
  }, []);

  const hasCopy = state.source === 'cache';
  useEffect(() => {
    load(hasCopy);
    // Solo al montar: hasCopy refleja el estado inicial.
  }, [load]);

  const reload = useCallback(() => load(false), [load]);
  return <CatalogContext.Provider value={{ ...state, reload }}>{children}</CatalogContext.Provider>;
}

export const useCatalog = () => useContext(CatalogContext);
