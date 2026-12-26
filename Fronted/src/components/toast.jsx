import { createContext, useCallback, useContext, useEffect, useRef, useState } from 'react';

const ToastContext = createContext(() => {});
const DURATION = 2800;
// Con una acción (ej. "Deshacer") se deja más tiempo para alcanzar a tocarla.
const DURATION_WITH_ACTION = 6000;

export function ToastProvider({ children }) {
  const [toast, setToast] = useState(null);
  const timer = useRef(undefined);
  useEffect(() => () => clearTimeout(timer.current), []);

  const hide = useCallback(() => {
    clearTimeout(timer.current);
    setToast(null);
  }, []);

  /** show(texto) o show(texto, { label, onAction }) para sumar un botón. */
  const show = useCallback((text, action) => {
    clearTimeout(timer.current);
    setToast({ text, action, id: Date.now() });
    timer.current = setTimeout(() => setToast(null), action ? DURATION_WITH_ACTION : DURATION);
  }, []);

  return (
    <ToastContext.Provider value={show}>
      {children}
      <div role="status" aria-live="polite" className="pointer-events-none fixed inset-x-4 bottom-24 z-50 flex justify-center lg:bottom-8">
        {toast && (
          <p
            key={toast.id}
            className="toast-in pointer-events-auto flex items-center gap-4 rounded-full bg-cacao py-2 pl-5 pr-2 text-sm font-semibold text-white shadow-xl"
          >
            <span className={toast.action ? '' : 'py-1 pr-3'}>{toast.text}</span>
            {toast.action && (
              <button
                type="button"
                onClick={() => {
                  hide();
                  toast.action.onAction();
                }}
                className="min-h-9 rounded-full bg-white/15 px-4 font-bold text-azafran hover:bg-white/25"
              >
                {toast.action.label}
              </button>
            )}
          </p>
        )}
      </div>
    </ToastContext.Provider>
  );
}

export const useToast = () => useContext(ToastContext);
