import { supabase } from '../lib/supabase-client.js';
import { parseRecipes } from './parse-recipes.js';

const COLUMNS = `
  id_receta, nombre, descripcion, instrucciones, video_url, canal, porciones_base, riesgo_contaminacion,
  receta_categoria(categorias(nombre)),
  receta_etiqueta(validada, etiquetas(nombre)),
  receta_ingredientes(
    cantidad, id_unidad,
    unidades(abreviatura, tipo),
    ingredientes(
      id_ingrediente, nombre, estado_gluten,
      nutricion(calorias_100g),
      conversiones(id_unidad, gramos_equivalentes)
    )
  )
`;

// Última respuesta de Supabase: al recargar se muestra al instante y se actualiza por detrás.
// Es el catálogo público, no datos personales (RNF-SEG-09). Cambiar la versión invalida la copia.
const CACHE_KEY = 'catalogCache:v1';

/** Recetas de la última visita, o null si no hay copia válida. */
export function readCachedRecipes() {
  try {
    const raw = window.localStorage.getItem(CACHE_KEY);
    if (!raw) return null;
    const recipes = parseRecipes(JSON.parse(raw));
    return recipes.length > 0 ? recipes : null;
  } catch {
    return null;
  }
}

function writeCache(rows) {
  try {
    window.localStorage.setItem(CACHE_KEY, JSON.stringify(rows));
  } catch {
    // Almacenamiento lleno o bloqueado: la próxima visita simplemente vuelve a consultar.
  }
}

async function loadSampleRecipes() {
  const { default: rows } = await import('../data/sample-recipes.json');
  return parseRecipes(rows);
}

/**
 * Devuelve { recipes, source }. Si Supabase no está disponible se usa el catálogo
 * de muestra para que explorar y calcular sigan funcionando (RNF-CON-02, RNF-COM-06).
 */
export async function fetchRecipes() {
  if (supabase) {
    try {
      const { data, error } = await supabase
        .from('recetas')
        .select(COLUMNS)
        .eq('publicado', true)
        .order('id_receta')
        // Sin reintentos automáticos: demorarían el catálogo de muestra (RNF-REN-01).
        .retry(false)
        // La consulta completa (todas las recetas con ingredientes) tarda ~3 s: 5 s dejaba poco margen.
        .abortSignal(AbortSignal.timeout(15000));
      if (error) throw error;
      writeCache(data);
      return { recipes: parseRecipes(data), source: 'supabase' };
    } catch (error) {
      console.error('[catalog] No se pudo leer Supabase:', error?.message ?? error);
    }
  }
  return { recipes: await loadSampleRecipes(), source: 'sample' };
}
