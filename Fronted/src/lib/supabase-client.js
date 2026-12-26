import { createClient } from '@supabase/supabase-js';

const url = import.meta.env.VITE_SUPABASE_URL?.trim();
const key = import.meta.env.VITE_SUPABASE_PUBLISHABLE_KEY?.trim();

// Una clave secreta en el navegador daría acceso total a la base: se rechaza (RNF-SEG-04).
const isSafeKey = typeof key === 'string' && key !== '' && !key.startsWith('sb_secret_');

// Misma regla que createClient. Si la URL viene mal cargada (entre comillas, como enlace
// [url](url) o sin https://), createClient lanza un error y la página queda en blanco:
// se descarta y la app sigue con el catálogo de muestra.
function isHttpUrl(value) {
  if (!/^https?:\/\//i.test(value)) return false;
  try {
    new URL(value);
    return true;
  } catch {
    return false;
  }
}

const isValidUrl = typeof url === 'string' && isHttpUrl(url);
if (url && !isValidUrl) {
  console.error(
    '[supabase] VITE_SUPABASE_URL no es una URL válida: debe ser https://<proyecto>.supabase.co. Se usa el catálogo de muestra.',
  );
}

/** null cuando faltan las variables de entorno: la app sigue funcionando como visitante. */
export const supabase =
  isValidUrl && isSafeKey ? createClient(url, key, { auth: { flowType: 'pkce' } }) : null;
