-- ==============================================================================
-- Cocina para Todos: ingredientes de las recetas 122 a 150 de
-- "Soy Celíaco No Extraterrestre" (29 recetas).
-- Inserta unidades necesarias, ingredientes en el catálogo único y su relación
-- en receta_ingredientes.
--
-- Convenciones (mismas que 04 a 07):
--   * "a gusto" / "c/n" / sin cantidad en el video -> 1.00 con unidad c/n.
--   * Agua/aceite dividido en dos pasos -> se consolida en un solo registro y se
--     aclara en descripcion cuando corresponde.
--   * Ingredientes de panadería/envasados -> estado_gluten = 'Desconocido' para
--     mantener visible la advertencia "Verificar Sin TACC" (RN-06 / RF-P03).
--
-- Seguro de re-ejecutar: usa ON CONFLICT.
-- Ejecutar en: Supabase > SQL Editor, DESPUÉS de 01-schema.sql y 02-seed-recipes.sql.
-- ==============================================================================

begin;

-- ------------------------------------------------------------------------------
-- 1. Unidades de medida necesarias
-- ------------------------------------------------------------------------------
insert into unidades (nombre, abreviatura, tipo) values
  ('Gramo', 'g', 'Masa'),
  ('Mililitro', 'ml', 'Volumen'),
  ('Unidad', 'u', 'Unidad'),
  ('Cucharada', 'cda', 'Volumen'),
  ('Cucharadita', 'cdita', 'Volumen'),
  ('Chorrito', 'chorrito', 'Volumen'),
  ('Cantidad necesaria', 'c/n', 'Masa')
on conflict do nothing;

-- ------------------------------------------------------------------------------
-- 2. Descripciones de contexto para las recetas (IDs 122 a 150)
-- ------------------------------------------------------------------------------
update recetas set descripcion = 'Fideos sin gluten (+ 1 cdita extra de fécula de mandioca para el chuño)' where id_receta = 122;
update recetas set descripcion = 'Fideos caseros sin gluten con almidón de maíz, mandioca y harina de garbanzos' where id_receta = 123;
update recetas set descripcion = 'Pizza sin gluten casera (100 ml agua tibia para levadura + agua adicional c/n)' where id_receta = 124;
update recetas set descripcion = 'Masa para wraps y burritos (100 ml agua tibia para la chía + agua adicional c/n)' where id_receta = 125;
update recetas set descripcion = 'Pan de molde sin gluten, sin huevo ni leche (500 ml totales de agua tibia)' where id_receta = 126;
update recetas set descripcion = 'Masa de empanadas sin gluten y sin huevo (100 ml agua tibia + agua adicional c/n)' where id_receta = 127;
update recetas set descripcion = 'Pan sin gluten de miga elástica (400 ml totales de agua tibia y mix de semillas opcional)' where id_receta = 128;
update recetas set descripcion = 'Masa de tarta salada sin gluten (100 ml agua tibia + aprox. 50 ml adicionales)' where id_receta = 129;
update recetas set descripcion = 'Pan sin gluten esponjoso y elástico (150 ml agua tibia + 100 ml adicional)' where id_receta = 130;
update recetas set descripcion = 'Pan sin gluten con mix de harinas (reemplazable por 270 g de premezcla)' where id_receta = 131;
update recetas set descripcion = 'Canelones sin TACC (panqueques de trigo sarraceno, relleno de verduras y dos salsas)' where id_receta = 132;
update recetas set descripcion = 'Pizza sin gluten de trigo sarraceno y premezcla (300 ml totales de agua tibia)' where id_receta = 133;
update recetas set descripcion = 'Ñoquis de papa y maicena sin TACC con salsa cremosa de portobellos' where id_receta = 134;
update recetas set descripcion = 'Capeletis sin gluten con relleno de acelga y cebolla' where id_receta = 135;
update recetas set descripcion = 'Galletas de queso sin TACC con sal gruesa en superficie' where id_receta = 136;
update recetas set descripcion = 'Pizza sin gluten de trigo sarraceno integral (300 ml totales de agua tibia)' where id_receta = 137;
update recetas set descripcion = 'Scones de queso sin gluten (estilo pategrás)' where id_receta = 138;
update recetas set descripcion = 'Focaccia sin gluten (opcional superficie con aceite, cebolla morada, cherry y romero)' where id_receta = 139;
update recetas set descripcion = 'Masa para tacos sin TACC de 2 ingredientes (papa y premezcla)' where id_receta = 140;
update recetas set descripcion = 'Masa de tarta sin TACC' where id_receta = 141;
update recetas set descripcion = 'Tortas fritas sin TACC (1 cda de grasa o 3 cdas de aceite)' where id_receta = 142;
update recetas set descripcion = 'Pizza sin TACC para congelar con puré de tomate' where id_receta = 143;
update recetas set descripcion = 'Muffins de queso sin TACC' where id_receta = 144;
update recetas set descripcion = 'Galletas saladas sin gluten de harina de garbanzos' where id_receta = 145;
update recetas set descripcion = 'Pizza sin gluten clásica' where id_receta = 146;
update recetas set descripcion = 'Pan de campo sin gluten con harina de trigo sarraceno y garbanzos' where id_receta = 147;
update recetas set descripcion = 'Pizza sándwich sin gluten (5 cdas aceite de oliva en masa + extra para pintar)' where id_receta = 148;
update recetas set descripcion = 'Pan sin TACC amasado sin lácteos' where id_receta = 149;
update recetas set descripcion = 'Snacks salados sin gluten de papa y maicena' where id_receta = 150;

-- ------------------------------------------------------------------------------
-- 3. Catálogo de ingredientes
-- ------------------------------------------------------------------------------
insert into ingredientes (nombre, origen_animal, contiene_carne_pescado, estado_gluten) values
  ('Aceite', false, false, 'Desconocido'),
  ('Aceite de girasol', false, false, 'Desconocido'),
  ('Aceite de oliva', false, false, 'Sin gluten verificado'),
  ('Aceitunas', false, false, 'Desconocido'),
  ('Acelga', false, false, 'Sin gluten verificado'),
  ('Agua', false, false, 'Sin gluten verificado'),
  ('Agua tibia', false, false, 'Sin gluten verificado'),
  ('Almidón de maíz', false, false, 'Desconocido'),
  ('Azúcar', false, false, 'Desconocido'),
  ('Bondiola', true, true, 'Desconocido'),
  ('Cebolla', false, false, 'Sin gluten verificado'),
  ('Cebolla morada', false, false, 'Sin gluten verificado'),
  ('Crema de leche', true, false, 'Desconocido'),
  ('Diente de ajo', false, false, 'Sin gluten verificado'),
  ('Espinaca', false, false, 'Sin gluten verificado'),
  ('Fécula de mandioca', false, false, 'Desconocido'),
  ('Goma xántica', false, false, 'Desconocido'),
  ('Grasa', true, false, 'Desconocido'),
  ('Harina de arroz', false, false, 'Desconocido'),
  ('Harina de garbanzo', false, false, 'Desconocido'),
  ('Harina de sorgo', false, false, 'Desconocido'),
  ('Harina de trigo sarraceno', false, false, 'Desconocido'),
  ('Huevo', true, false, 'Sin gluten verificado'),
  ('Leche', true, false, 'Desconocido'),
  ('Leche en polvo', true, false, 'Desconocido'),
  ('Levadura', false, false, 'Desconocido'),
  ('Levadura fresca', false, false, 'Desconocido'),
  ('Levadura seca', false, false, 'Desconocido'),
  ('Manteca', true, false, 'Desconocido'),
  ('Mix de semillas', false, false, 'Desconocido'),
  ('Nuez moscada', false, false, 'Desconocido'),
  ('Orégano', false, false, 'Desconocido'),
  ('Papa', false, false, 'Sin gluten verificado'),
  ('Perejil', false, false, 'Sin gluten verificado'),
  ('Pimienta', false, false, 'Desconocido'),
  ('Pimiento', false, false, 'Sin gluten verificado'),
  ('Polvo de hornear sin gluten', false, false, 'Sin gluten verificado'),
  ('Polvo para hornear', false, false, 'Desconocido'),
  ('Portobellos', false, false, 'Sin gluten verificado'),
  ('Premezcla sin gluten', false, false, 'Sin gluten verificado'),
  ('Psyllium', false, false, 'Desconocido'),
  ('Puré de tomate', false, false, 'Desconocido'),
  ('Queso', true, false, 'Desconocido'),
  ('Queso mozzarella', true, false, 'Desconocido'),
  ('Queso semiduro rallado', true, false, 'Desconocido'),
  ('Romero', false, false, 'Desconocido'),
  ('Rúcula', false, false, 'Sin gluten verificado'),
  ('Sal', false, false, 'Desconocido'),
  ('Sal gruesa', false, false, 'Desconocido'),
  ('Salsa blanca', true, false, 'Desconocido'),
  ('Salsa de tomate', false, false, 'Desconocido'),
  ('Salsa roja (de tomate)', false, false, 'Desconocido'),
  ('Semillas de chía', false, false, 'Desconocido'),
  ('Tomate', false, false, 'Sin gluten verificado'),
  ('Tomate cherry', false, false, 'Sin gluten verificado')
on conflict (nombre) do nothing;

-- ------------------------------------------------------------------------------
-- 4. Ingredientes por receta (IDs 122 a 150)
-- ------------------------------------------------------------------------------
insert into receta_ingredientes (id_receta, id_ingrediente, cantidad, id_unidad)
select v.id_receta, i.id_ingrediente, v.cantidad, u.id_unidad
from (values
  -- 122. Fideos sin gluten
  (122, 'Premezcla sin gluten', 120.00, 'g'),
  (122, 'Leche en polvo', 120.00, 'g'),
  (122, 'Fécula de mandioca', 60.00, 'g'),
  (122, 'Agua', 100.00, 'ml'),
  (122, 'Huevo', 1.00, 'u'),
  (122, 'Aceite', 3.00, 'cda'),
  (122, 'Sal', 1.00, 'c/n'),

  -- 123. Fideos caseros sin gluten
  (123, 'Almidón de maíz', 80.00, 'g'),
  (123, 'Fécula de mandioca', 80.00, 'g'),
  (123, 'Harina de garbanzo', 60.00, 'g'),
  (123, 'Goma xántica', 1.00, 'cdita'),
  (123, 'Sal', 1.00, 'c/n'),
  (123, 'Huevo', 2.00, 'u'),
  (123, 'Aceite', 3.00, 'cda'),
  (123, 'Agua', 1.00, 'c/n'),

  -- 124. Pizza sin gluten casera
  (124, 'Levadura seca', 10.00, 'g'),
  (124, 'Azúcar', 1.00, 'cdita'),
  (124, 'Agua', 100.00, 'ml'),
  (124, 'Almidón de maíz', 80.00, 'g'),
  (124, 'Fécula de mandioca', 80.00, 'g'),
  (124, 'Harina de garbanzo', 80.00, 'g'),
  (124, 'Polvo para hornear', 1.00, 'cdita'),
  (124, 'Goma xántica', 1.00, 'cdita'),
  (124, 'Psyllium', 1.00, 'c/n'),
  (124, 'Sal', 1.00, 'c/n'),
  (124, 'Aceite', 1.00, 'c/n'),
  (124, 'Salsa de tomate', 1.00, 'c/n'),
  (124, 'Queso', 1.00, 'c/n'),
  (124, 'Aceitunas', 1.00, 'c/n'),
  (124, 'Orégano', 1.00, 'c/n'),

  -- 125. Masa para wraps y burritos sin gluten
  (125, 'Premezcla sin gluten', 200.00, 'g'),
  (125, 'Harina de garbanzo', 50.00, 'g'),
  (125, 'Semillas de chía', 1.00, 'cda'),
  (125, 'Agua', 100.00, 'ml'),
  (125, 'Aceite', 5.00, 'cda'),
  (125, 'Polvo para hornear', 0.50, 'cdita'),
  (125, 'Sal', 1.00, 'c/n'),

  -- 126. Pan de molde sin gluten, sin huevo ni leche
  (126, 'Premezcla sin gluten', 300.00, 'g'),
  (126, 'Harina de sorgo', 50.00, 'g'),
  (126, 'Harina de trigo sarraceno', 50.00, 'g'),
  (126, 'Psyllium', 1.00, 'cdita'),
  (126, 'Goma xántica', 1.00, 'cdita'),
  (126, 'Sal', 1.00, 'c/n'),
  (126, 'Levadura', 10.00, 'g'),
  (126, 'Azúcar', 1.00, 'cdita'),
  (126, 'Agua tibia', 500.00, 'ml'),
  (126, 'Semillas de chía', 1.00, 'cda'),
  (126, 'Aceite', 50.00, 'ml'),

  -- 127. Masa de empanadas sin gluten y sin huevo
  (127, 'Premezcla sin gluten', 250.00, 'g'),
  (127, 'Harina de garbanzo', 50.00, 'g'),
  (127, 'Goma xántica', 0.50, 'cdita'),
  (127, 'Sal', 1.00, 'c/n'),
  (127, 'Semillas de chía', 1.00, 'cda'),
  (127, 'Agua tibia', 100.00, 'ml'),
  (127, 'Aceite', 50.00, 'ml'),

  -- 128. Pan sin gluten de miga elástica
  (128, 'Premezcla sin gluten', 400.00, 'g'),
  (128, 'Psyllium', 1.00, 'cdita'),
  (128, 'Sal', 1.00, 'c/n'),
  (128, 'Levadura fresca', 30.00, 'g'),
  (128, 'Azúcar', 1.00, 'cdita'),
  (128, 'Agua tibia', 400.00, 'ml'),
  (128, 'Huevo', 2.00, 'u'),
  (128, 'Aceite', 50.00, 'ml'),
  (128, 'Mix de semillas', 1.00, 'c/n'),

  -- 129. Masa de tarta salada sin gluten
  (129, 'Premezcla sin gluten', 250.00, 'g'),
  (129, 'Harina de garbanzo', 50.00, 'g'),
  (129, 'Goma xántica', 0.50, 'cdita'),
  (129, 'Sal', 1.00, 'c/n'),
  (129, 'Semillas de chía', 1.00, 'cda'),
  (129, 'Agua tibia', 150.00, 'ml'),
  (129, 'Aceite', 50.00, 'ml'),

  -- 130. Pan sin gluten esponjoso y elástico
  (130, 'Premezcla sin gluten', 300.00, 'g'),
  (130, 'Polvo para hornear', 1.00, 'cdita'),
  (130, 'Psyllium', 1.00, 'cdita'),
  (130, 'Sal', 1.00, 'c/n'),
  (130, 'Huevo', 2.00, 'u'),
  (130, 'Aceite', 50.00, 'ml'),
  (130, 'Levadura seca', 10.00, 'g'),
  (130, 'Azúcar', 1.00, 'cdita'),
  (130, 'Agua', 250.00, 'ml'),

  -- 131. Pan sin gluten esponjoso y elástico (mix de harinas)
  (131, 'Almidón de maíz', 100.00, 'g'),
  (131, 'Fécula de mandioca', 80.00, 'g'),
  (131, 'Harina de arroz', 50.00, 'g'),
  (131, 'Harina de trigo sarraceno', 20.00, 'g'),
  (131, 'Harina de sorgo', 20.00, 'g'),
  (131, 'Sal', 1.00, 'c/n'),
  (131, 'Goma xántica', 1.00, 'cdita'),
  (131, 'Polvo para hornear', 1.00, 'cdita'),
  (131, 'Psyllium', 1.00, 'cdita'),
  (131, 'Huevo', 2.00, 'u'),
  (131, 'Aceite', 50.00, 'ml'),
  (131, 'Agua tibia', 150.00, 'ml'),
  (131, 'Levadura', 10.00, 'g'),
  (131, 'Azúcar', 1.00, 'cdita'),

  -- 132. Canelones sin TACC
  (132, 'Agua', 200.00, 'ml'),
  (132, 'Huevo', 1.00, 'u'),
  (132, 'Harina de trigo sarraceno', 100.00, 'g'),
  (132, 'Aceite', 1.00, 'chorrito'),
  (132, 'Cebolla', 1.00, 'c/n'),
  (132, 'Pimiento', 1.00, 'c/n'),
  (132, 'Acelga', 1.00, 'c/n'),
  (132, 'Espinaca', 1.00, 'c/n'),
  (132, 'Sal', 1.00, 'c/n'),
  (132, 'Pimienta', 1.00, 'c/n'),
  (132, 'Nuez moscada', 1.00, 'c/n'),
  (132, 'Salsa blanca', 1.00, 'c/n'),
  (132, 'Salsa roja (de tomate)', 1.00, 'c/n'),
  (132, 'Queso', 1.00, 'c/n'),

  -- 133. Pizza sin gluten de trigo sarraceno y premezcla
  (133, 'Premezcla sin gluten', 150.00, 'g'),
  (133, 'Harina de trigo sarraceno', 150.00, 'g'),
  (133, 'Polvo para hornear', 1.00, 'cdita'),
  (133, 'Goma xántica', 0.50, 'cdita'),
  (133, 'Sal', 1.00, 'c/n'),
  (133, 'Levadura seca', 10.00, 'g'),
  (133, 'Azúcar', 1.00, 'cdita'),
  (133, 'Agua tibia', 300.00, 'ml'),
  (133, 'Aceite de girasol', 50.00, 'ml'),
  (133, 'Salsa de tomate', 1.00, 'c/n'),

  -- 134. Ñoquis de papa y maicena sin TACC
  (134, 'Papa', 500.00, 'g'),
  (134, 'Almidón de maíz', 100.00, 'g'),
  (134, 'Huevo', 1.00, 'u'),
  (134, 'Sal', 1.00, 'c/n'),
  (134, 'Pimienta', 1.00, 'c/n'),
  (134, 'Nuez moscada', 1.00, 'c/n'),
  (134, 'Diente de ajo', 1.00, 'u'),
  (134, 'Cebolla', 1.00, 'u'),
  (134, 'Perejil', 1.00, 'c/n'),
  (134, 'Portobellos', 100.00, 'g'),
  (134, 'Crema de leche', 100.00, 'ml'),

  -- 135. Capeletis sin gluten
  (135, 'Premezcla sin gluten', 300.00, 'g'),
  (135, 'Goma xántica', 1.00, 'cdita'),
  (135, 'Huevo', 3.00, 'u'),
  (135, 'Aceite', 50.00, 'ml'),
  (135, 'Sal', 1.00, 'c/n'),
  (135, 'Acelga', 1.00, 'c/n'),
  (135, 'Cebolla', 1.00, 'c/n'),

  -- 136. Galletas de queso sin TACC
  (136, 'Premezcla sin gluten', 150.00, 'g'),
  (136, 'Queso semiduro rallado', 50.00, 'g'),
  (136, 'Huevo', 1.00, 'u'),
  (136, 'Aceite', 50.00, 'ml'),
  (136, 'Polvo para hornear', 1.00, 'cdita'),
  (136, 'Sal gruesa', 1.00, 'c/n'),

  -- 137. Pizza sin gluten de trigo sarraceno integral
  (137, 'Harina de trigo sarraceno', 300.00, 'g'),
  (137, 'Polvo para hornear', 1.00, 'cdita'),
  (137, 'Sal', 1.00, 'c/n'),
  (137, 'Levadura seca', 10.00, 'g'),
  (137, 'Azúcar', 1.00, 'cdita'),
  (137, 'Agua tibia', 300.00, 'ml'),
  (137, 'Aceite de girasol', 50.00, 'ml'),
  (137, 'Salsa de tomate', 1.00, 'c/n'),

  -- 138. Scones de queso sin gluten
  (138, 'Premezcla sin gluten', 250.00, 'g'),
  (138, 'Queso semiduro rallado', 100.00, 'g'),
  (138, 'Polvo para hornear', 1.00, 'cdita'),
  (138, 'Sal', 1.00, 'c/n'),
  (138, 'Manteca', 1.00, 'c/n'),
  (138, 'Huevo', 1.00, 'u'),
  (138, 'Leche', 100.00, 'ml'),

  -- 139. Focaccia sin gluten
  (139, 'Premezcla sin gluten', 250.00, 'g'),
  (139, 'Agua tibia', 250.00, 'ml'),
  (139, 'Azúcar', 1.00, 'cdita'),
  (139, 'Levadura', 10.00, 'g'),
  (139, 'Aceite de oliva', 50.00, 'ml'),
  (139, 'Polvo para hornear', 1.00, 'cdita'),
  (139, 'Sal gruesa', 1.00, 'c/n'),
  (139, 'Cebolla morada', 1.00, 'c/n'),
  (139, 'Tomate cherry', 1.00, 'c/n'),
  (139, 'Romero', 1.00, 'c/n'),

  -- 140. Masa para tacos sin TACC
  (140, 'Papa', 500.00, 'g'),
  (140, 'Premezcla sin gluten', 150.00, 'g'),

  -- 141. Masa de tarta sin TACC
  (141, 'Premezcla sin gluten', 150.00, 'g'),
  (141, 'Goma xántica', 1.00, 'cdita'),
  (141, 'Sal', 1.00, 'c/n'),
  (141, 'Aceite', 50.00, 'ml'),
  (141, 'Huevo', 1.00, 'u'),
  (141, 'Agua', 1.00, 'c/n'),

  -- 142. Tortas fritas sin TACC
  (142, 'Premezcla sin gluten', 150.00, 'g'),
  (142, 'Harina de garbanzo', 50.00, 'g'),
  (142, 'Grasa', 1.00, 'cda'),
  (142, 'Sal', 1.00, 'c/n'),
  (142, 'Huevo', 1.00, 'u'),
  (142, 'Polvo para hornear', 0.50, 'cdita'),
  (142, 'Goma xántica', 1.00, 'cdita'),
  (142, 'Agua', 1.00, 'c/n'),

  -- 143. Pizza sin TACC para congelar
  (143, 'Premezcla sin gluten', 500.00, 'g'),
  (143, 'Polvo para hornear', 1.00, 'cdita'),
  (143, 'Levadura seca', 10.00, 'g'),
  (143, 'Azúcar', 1.00, 'cdita'),
  (143, 'Sal', 1.00, 'c/n'),
  (143, 'Aceite', 100.00, 'ml'),
  (143, 'Agua tibia', 400.00, 'ml'),
  (143, 'Puré de tomate', 1.00, 'c/n'),

  -- 144. Muffins de queso sin TACC
  (144, 'Huevo', 1.00, 'u'),
  (144, 'Leche', 100.00, 'ml'),
  (144, 'Aceite', 3.00, 'cda'),
  (144, 'Queso', 100.00, 'g'),
  (144, 'Polvo para hornear', 1.00, 'cdita'),
  (144, 'Premezcla sin gluten', 150.00, 'g'),
  (144, 'Sal', 1.00, 'c/n'),

  -- 145. Galletas saladas sin gluten
  (145, 'Harina de garbanzo', 100.00, 'g'),
  (145, 'Polvo para hornear', 0.50, 'cdita'),
  (145, 'Sal', 1.00, 'c/n'),
  (145, 'Aceite', 3.00, 'cda'),
  (145, 'Agua', 1.00, 'c/n'),

  -- 146. Pizza sin gluten
  (146, 'Premezcla sin gluten', 250.00, 'g'),
  (146, 'Goma xántica', 1.00, 'cdita'),
  (146, 'Sal', 1.00, 'c/n'),
  (146, 'Levadura seca', 1.00, 'c/n'),
  (146, 'Azúcar', 1.00, 'cdita'),
  (146, 'Agua tibia', 250.00, 'ml'),
  (146, 'Aceite', 5.00, 'cda'),
  (146, 'Salsa de tomate', 1.00, 'c/n'),
  (146, 'Queso mozzarella', 1.00, 'c/n'),
  (146, 'Orégano', 1.00, 'c/n'),
  (146, 'Aceitunas', 1.00, 'c/n'),

  -- 147. Pan de campo sin gluten
  (147, 'Premezcla sin gluten', 150.00, 'g'),
  (147, 'Harina de trigo sarraceno', 50.00, 'g'),
  (147, 'Harina de garbanzo', 50.00, 'g'),
  (147, 'Levadura seca', 10.00, 'g'),
  (147, 'Azúcar', 1.00, 'c/n'),
  (147, 'Agua tibia', 1.00, 'c/n'),
  (147, 'Polvo para hornear', 1.00, 'c/n'),
  (147, 'Goma xántica', 1.00, 'c/n'),
  (147, 'Psyllium', 1.00, 'c/n'),
  (147, 'Huevo', 1.00, 'u'),
  (147, 'Aceite', 1.00, 'c/n'),

  -- 148. Pizza sándwich sin gluten
  (148, 'Premezcla sin gluten', 250.00, 'g'),
  (148, 'Levadura seca', 10.00, 'g'),
  (148, 'Azúcar', 1.00, 'cdita'),
  (148, 'Sal', 1.00, 'c/n'),
  (148, 'Agua tibia', 250.00, 'ml'),
  (148, 'Aceite de oliva', 5.00, 'cda'),
  (148, 'Queso mozzarella', 1.00, 'c/n'),
  (148, 'Tomate', 1.00, 'c/n'),
  (148, 'Rúcula', 1.00, 'c/n'),
  (148, 'Bondiola', 1.00, 'c/n'),

  -- 149. Pan sin TACC amasado sin lácteos
  (149, 'Premezcla sin gluten', 300.00, 'g'),
  (149, 'Polvo de hornear sin gluten', 1.00, 'c/n'),
  (149, 'Goma xántica', 1.00, 'c/n'),
  (149, 'Psyllium', 1.00, 'c/n'),
  (149, 'Sal', 1.00, 'c/n'),
  (149, 'Levadura seca', 10.00, 'g'),
  (149, 'Azúcar', 1.00, 'c/n'),
  (149, 'Huevo', 1.00, 'u'),
  (149, 'Aceite de girasol', 1.00, 'c/n'),
  (149, 'Agua tibia', 200.00, 'ml'),

  -- 150. Snacks salados sin gluten
  (150, 'Papa', 1.00, 'u'),
  (150, 'Almidón de maíz', 3.00, 'cda')
) as v(id_receta, nombre, cantidad, abreviatura)
join ingredientes i on i.nombre = v.nombre
join unidades u on u.abreviatura = v.abreviatura
on conflict (id_receta, id_ingrediente) do update
set cantidad = excluded.cantidad,
    id_unidad = excluded.id_unidad;

commit;
