-- ==============================================================================
-- Cocina para Todos: elimina las recetas (videos) que no tienen ingredientes cargados.
-- Fecha: 2026-12-18
--
-- 113 recetas sin ninguna fila en receta_ingredientes (verificado contra la base):
--   * Soy Celíaco No Extraterrestre: 121 y 151 a 252 (103 recetas).
--   * Vida Vegana: 410 a 419 (10 recetas).
-- Ya se quitaron también de 02-seed-recipes.sql y del catálogo de muestra del
-- frontend (Fronted/src/data/sample-recipes.json), así que no vuelven a aparecer.
--
-- Borra sus filas de receta_categoria y receta_etiqueta (ON DELETE CASCADE).
-- Resguardo: solo borra los IDs de esta lista Y solo si siguen sin ingredientes;
-- si a alguna se le cargaron ingredientes después, no se toca.
--
-- Seguro de re-ejecutar. Ejecutar en: Supabase > SQL Editor, DESPUÉS de 01 a 08.
-- ==============================================================================

begin;

delete from recetas r
where (r.id_receta = 121
       or r.id_receta between 151 and 252
       or r.id_receta between 410 and 419)
  and not exists (
    select 1 from receta_ingredientes ri where ri.id_receta = r.id_receta
  );

commit;

-- Resultado esperado: recetas = 87 y recetas_sin_ingredientes = 0.
select
  (select count(*) from recetas) as recetas,
  (select count(*) from recetas r
    where not exists (select 1 from receta_ingredientes ri where ri.id_receta = r.id_receta)
  ) as recetas_sin_ingredientes;
