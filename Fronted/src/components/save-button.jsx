import { Star } from 'lucide-react';
import { setSaved, toggleSaved, useSavedIds } from '../storage/saved-recipes.js';
import { useToast } from './toast.jsx';

const MESSAGES = {
  saved: 'Receta guardada',
  removed: 'Receta quitada de favoritos',
  restored: 'Receta guardada de nuevo',
  error: 'No se pudo guardar. Revisá que el navegador permita almacenar datos.',
};

export default function SaveButton({ recipe, className = '' }) {
  const saved = useSavedIds().has(recipe.id);
  const toast = useToast();

  function handleClick() {
    const result = toggleSaved(recipe.id);
    if (result !== 'removed') {
      toast(MESSAGES[result]);
      return;
    }
    toast(MESSAGES.removed, {
      label: 'Deshacer',
      onAction: () => toast(setSaved(recipe.id, true) ? MESSAGES.restored : MESSAGES.error),
    });
  }

  return (
    <button
      type="button"
      aria-pressed={saved}
      onClick={handleClick}
      className={`inline-flex min-h-11 items-center gap-1.5 rounded-full px-2 text-sm font-medium text-cacao-suave hover:text-tomate ${className}`}
    >
      <Star size={18} aria-hidden="true" className={saved ? 'fill-azafran text-azafran' : ''} />
      {saved ? 'Guardada' : 'Guardar'}
      <span className="sr-only">: {recipe.name}</span>
    </button>
  );
}
