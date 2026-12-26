import { useMemo } from 'react';
import { readStored, useStored, writeStored } from './local-store.js';

const KEY = 'savedVideos';
const EMPTY = [];

export function useSavedIds() {
  const ids = useStored(KEY, EMPTY);
  return useMemo(() => new Set(Array.isArray(ids) ? ids : []), [ids]);
}

/** Guarda (true) o quita (false) una receta sin alternar. Devuelve false si falló. */
export function setSaved(id, saved) {
  const stored = readStored(KEY, EMPTY);
  const current = Array.isArray(stored) ? stored : [];
  if (current.includes(id) === saved) return true;
  return writeStored(KEY, saved ? [...current, id] : current.filter((x) => x !== id));
}

/** Devuelve 'saved', 'removed' o 'error'. */
export function toggleSaved(id) {
  const stored = readStored(KEY, EMPTY);
  const current = Array.isArray(stored) ? stored : [];
  const wasSaved = current.includes(id);
  const next = wasSaved ? current.filter((x) => x !== id) : [...current, id];
  if (!writeStored(KEY, next)) return 'error';
  return wasSaved ? 'removed' : 'saved';
}
