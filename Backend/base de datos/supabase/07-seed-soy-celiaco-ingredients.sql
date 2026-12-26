-- ==============================================================================
-- Cocina para Todos: ingredientes de las primeras 21 recetas de
-- "Soy Celíaco No Extraterrestre" (IDs 100 a 120).
-- Inserta unidades faltantes, ingredientes en el catálogo único y su relación
-- en receta_ingredientes.
--
-- Convenciones (mismas que 04, 05 y 06):
--   * "a gusto" / "c/n" / sin cantidad en el video -> 1.00 con unidad c/n.
--   * Rangos (ej. "4 a 5 g") -> se carga el mínimo (4.00 g).
--   * Agua/leche dividida en dos pasos (ej. espumar + masa) -> se consolida el total.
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
  ('Cantidad necesaria', 'c/n', 'Masa'),
  ('Lata', 'lata', 'Masa')
on conflict do nothing;

-- ------------------------------------------------------------------------------
-- 2. Descripciones de contexto para las recetas (IDs 100 a 120)
-- ------------------------------------------------------------------------------
update recetas set descripcion = 'Pan casero sin TACC con premezcla y harina de trigo sarraceno (psyllium opcional)' where id_receta = 100;
update recetas set descripcion = 'Pan de pancho sin TACC (incluye 1 huevo extra para pincelar y harina extra para mesada)' where id_receta = 101;
update recetas set descripcion = 'Calzone sin gluten en airfryer con masa de féculas y relleno a gusto' where id_receta = 102;
update recetas set descripcion = 'Galletas saladas sin gluten (100 g premezcla + 50 g harina de garbanzo, o 150 g de premezcla)' where id_receta = 103;
update recetas set descripcion = 'Calzone sin gluten al horno con masa elástica y relleno a gusto' where id_receta = 104;
update recetas set descripcion = 'Pan sin gluten esponjoso y elástico (levadura espumada y psyllium opcional)' where id_receta = 105;
update recetas set descripcion = 'Empanada gallega de atún sin TACC (masa casera y relleno de atún, pimientos y huevo duro)' where id_receta = 106;
update recetas set descripcion = 'Sánguche de milanesa sin TACC (pan casero y armado completo)' where id_receta = 107;
update recetas set descripcion = 'Pan lactal sin gluten (100 ml leche para espumar + 300 ml leche o agua adicional)' where id_receta = 108;
update recetas set descripcion = 'Pionono sin gluten (masa base y relleno salado de pollo, salsa golf y vegetales)' where id_receta = 109;
update recetas set descripcion = 'Pan de miga sin gluten (100 ml + 200 ml de agua tibia)' where id_receta = 110;
update recetas set descripcion = 'Pan sanguchero sin TACC (300 g de harinas totales)' where id_receta = 111;
update recetas set descripcion = 'Pan sin gluten para principiantes (150 ml agua tibia + 100 ml agua adicional)' where id_receta = 112;
update recetas set descripcion = 'Pizza sin gluten con salsa de tomate, queso, aceitunas y orégano' where id_receta = 113;
update recetas set descripcion = 'Pizza sin TACC de miga esponjosa (100 ml agua tibia + 150 ml agua temp. ambiente)' where id_receta = 114;
update recetas set descripcion = 'Pan sin gluten amasado con harina de trigo sarraceno' where id_receta = 115;
update recetas set descripcion = 'Pan baguette sin gluten (más agua tibia adicional para espumar la levadura)' where id_receta = 116;
update recetas set descripcion = 'Tapas de empanadas sin gluten con harina de garbanzo y leche en polvo' where id_receta = 117;
update recetas set descripcion = 'Pan de hamburguesa sin gluten con fécula de mandioca y queso semiduro' where id_receta = 118;
update recetas set descripcion = 'Ñoquis de papa sin TACC con queso rallado y premezcla o almidón de maíz' where id_receta = 119;
update recetas set descripcion = 'Tortas fritas sin TACC con harina de garbanzos (azúcar o miel opcional)' where id_receta = 120;

-- ------------------------------------------------------------------------------
-- 3. Catálogo de ingredientes
-- ------------------------------------------------------------------------------
insert into ingredientes (nombre, origen_animal, contiene_carne_pescado, estado_gluten) values
  ('Aceite', false, false, 'Desconocido'),
  ('Aceite de oliva', false, false, 'Sin gluten verificado'),
  ('Aceite para freír', false, false, 'Desconocido'),
  ('Aceitunas', false, false, 'Desconocido'),
  ('Agua', false, false, 'Sin gluten verificado'),
  ('Agua tibia', false, false, 'Sin gluten verificado'),
  ('Ají', false, false, 'Sin gluten verificado'),
  ('Alcaparras', false, false, 'Desconocido'),
  ('Almidón de maíz', false, false, 'Desconocido'),
  ('Azúcar', false, false, 'Desconocido'),
  ('Cebolla', false, false, 'Sin gluten verificado'),
  ('Cebollines', false, false, 'Sin gluten verificado'),
  ('Cúrcuma', false, false, 'Desconocido'),
  ('Esencia de vainilla', false, false, 'Desconocido'),
  ('Fécula de mandioca', false, false, 'Desconocido'),
  ('Fécula de papa', false, false, 'Desconocido'),
  ('Goma xántica', false, false, 'Desconocido'),
  ('Harina de arroz', false, false, 'Desconocido'),
  ('Harina de arroz integral', false, false, 'Desconocido'),
  ('Harina de garbanzo', false, false, 'Desconocido'),
  ('Harina de trigo sarraceno', false, false, 'Desconocido'),
  ('Huevo', true, false, 'Sin gluten verificado'),
  ('Huevo duro', true, false, 'Sin gluten verificado'),
  ('Jamón', true, true, 'Desconocido'),
  ('Leche', true, false, 'Desconocido'),
  ('Leche en polvo', true, false, 'Desconocido'),
  ('Leche entera tibia', true, false, 'Desconocido'),
  ('Leche tibia', true, false, 'Desconocido'),
  ('Lechuga crespa', false, false, 'Sin gluten verificado'),
  ('Levadura', false, false, 'Desconocido'),
  ('Levadura seca', false, false, 'Desconocido'),
  ('Lomo de atún', true, true, 'Desconocido'),
  ('Manteca', true, false, 'Desconocido'),
  ('Miel', true, false, 'Desconocido'),
  ('Milanesa sin TACC', true, true, 'Sin gluten verificado'),
  ('Nuez moscada', false, false, 'Desconocido'),
  ('Orégano', false, false, 'Desconocido'),
  ('Papa', false, false, 'Sin gluten verificado'),
  ('Picante', false, false, 'Desconocido'),
  ('Pimienta', false, false, 'Desconocido'),
  ('Pimientos (rojo, verde y amarillo)', false, false, 'Sin gluten verificado'),
  ('Pollo', true, true, 'Sin gluten verificado'),
  ('Polvo para hornear', false, false, 'Desconocido'),
  ('Premezcla sin gluten', false, false, 'Sin gluten verificado'),
  ('Psyllium', false, false, 'Desconocido'),
  ('Queso', true, false, 'Desconocido'),
  ('Queso crema', true, false, 'Desconocido'),
  ('Queso muzzarella', true, false, 'Desconocido'),
  ('Queso rallado', true, false, 'Desconocido'),
  ('Queso semiduro rallado', true, false, 'Desconocido'),
  ('Sal', false, false, 'Desconocido'),
  ('Salsa de tomate', false, false, 'Desconocido'),
  ('Salsa golf', true, false, 'Desconocido'),
  ('Tomate', false, false, 'Sin gluten verificado'),
  ('Vinagre de manzana', false, false, 'Desconocido')
on conflict (nombre) do nothing;

-- ------------------------------------------------------------------------------
-- 4. Ingredientes por receta (IDs 100 a 120)
-- ------------------------------------------------------------------------------
insert into receta_ingredientes (id_receta, id_ingrediente, cantidad, id_unidad)
select v.id_receta, i.id_ingrediente, v.cantidad, u.id_unidad
from (values
  -- 100. Pan casero sin gluten
  (100, 'Premezcla sin gluten', 300.00, 'g'),
  (100, 'Goma xántica', 1.00, 'cdita'),
  (100, 'Harina de trigo sarraceno', 50.00, 'g'),
  (100, 'Sal', 1.00, 'c/n'),
  (100, 'Polvo para hornear', 1.00, 'cdita'),
  (100, 'Psyllium', 1.00, 'cda'),
  (100, 'Levadura', 10.00, 'g'),
  (100, 'Azúcar', 1.00, 'cdita'),
  (100, 'Agua', 200.00, 'ml'),
  (100, 'Huevo', 1.00, 'u'),
  (100, 'Aceite', 50.00, 'ml'),
  (100, 'Harina de arroz', 1.00, 'c/n'),

  -- 101. Pan de pancho sin TACC
  (101, 'Psyllium', 12.00, 'g'),
  (101, 'Agua tibia', 160.00, 'ml'),
  (101, 'Leche entera tibia', 160.00, 'ml'),
  (101, 'Huevo', 2.00, 'u'),
  (101, 'Aceite', 60.00, 'ml'),
  (101, 'Vinagre de manzana', 1.00, 'cda'),
  (101, 'Harina de arroz integral', 160.00, 'g'),
  (101, 'Fécula de mandioca', 115.00, 'g'),
  (101, 'Fécula de papa', 75.00, 'g'),
  (101, 'Goma xántica', 6.00, 'g'),
  (101, 'Azúcar', 50.00, 'g'),
  (101, 'Sal', 8.00, 'g'),
  (101, 'Levadura seca', 10.00, 'g'),
  (101, 'Polvo para hornear', 7.00, 'g'),

  -- 102. Calzone sin gluten en airfryer
  (102, 'Fécula de mandioca', 60.00, 'g'),
  (102, 'Almidón de maíz', 60.00, 'g'),
  (102, 'Harina de garbanzo', 60.00, 'g'),
  (102, 'Harina de trigo sarraceno', 40.00, 'g'),
  (102, 'Goma xántica', 4.00, 'g'),
  (102, 'Psyllium', 8.00, 'g'),
  (102, 'Levadura seca', 10.00, 'g'),
  (102, 'Polvo para hornear', 1.00, 'c/n'),
  (102, 'Sal', 1.00, 'c/n'),
  (102, 'Azúcar', 1.00, 'cda'),
  (102, 'Agua tibia', 200.00, 'ml'),
  (102, 'Aceite de oliva', 2.00, 'cda'),
  (102, 'Harina de arroz', 1.00, 'c/n'),
  (102, 'Queso muzzarella', 1.00, 'c/n'),
  (102, 'Aceitunas', 1.00, 'c/n'),
  (102, 'Jamón', 1.00, 'c/n'),
  (102, 'Cebollines', 1.00, 'c/n'),

  -- 103. Galletas saladas sin gluten
  (103, 'Premezcla sin gluten', 100.00, 'g'),
  (103, 'Harina de garbanzo', 50.00, 'g'),
  (103, 'Goma xántica', 4.00, 'g'),
  (103, 'Polvo para hornear', 4.00, 'g'),
  (103, 'Sal', 1.00, 'c/n'),
  (103, 'Queso rallado', 20.00, 'g'),
  (103, 'Huevo', 1.00, 'u'),
  (103, 'Aceite', 3.00, 'cda'),
  (103, 'Agua', 1.00, 'c/n'),

  -- 104. Calzone sin gluten al horno
  (104, 'Fécula de mandioca', 60.00, 'g'),
  (104, 'Almidón de maíz', 60.00, 'g'),
  (104, 'Harina de trigo sarraceno', 40.00, 'g'),
  (104, 'Harina de garbanzo', 60.00, 'g'),
  (104, 'Polvo para hornear', 4.00, 'g'),
  (104, 'Levadura seca', 10.00, 'g'),
  (104, 'Azúcar', 1.00, 'cda'),
  (104, 'Sal', 1.00, 'c/n'),
  (104, 'Goma xántica', 4.00, 'g'),
  (104, 'Psyllium', 8.00, 'g'),
  (104, 'Agua tibia', 200.00, 'ml'),
  (104, 'Aceite de oliva', 2.00, 'cda'),
  (104, 'Queso', 1.00, 'c/n'),
  (104, 'Aceitunas', 1.00, 'c/n'),
  (104, 'Jamón', 1.00, 'c/n'),

  -- 105. Pan sin gluten esponjoso y elástico
  (105, 'Premezcla sin gluten', 300.00, 'g'),
  (105, 'Goma xántica', 1.00, 'cdita'),
  (105, 'Harina de trigo sarraceno', 50.00, 'g'),
  (105, 'Sal', 1.00, 'c/n'),
  (105, 'Polvo para hornear', 1.00, 'cdita'),
  (105, 'Psyllium', 1.00, 'cda'),
  (105, 'Levadura', 1.00, 'c/n'),
  (105, 'Huevo', 1.00, 'u'),
  (105, 'Aceite', 1.00, 'c/n'),
  (105, 'Agua', 50.00, 'ml'),
  (105, 'Harina de arroz', 1.00, 'c/n'),

  -- 106. Empanada gallega de atún sin gluten
  (106, 'Premezcla sin gluten', 350.00, 'g'),
  (106, 'Goma xántica', 1.00, 'cdita'),
  (106, 'Sal', 1.00, 'c/n'),
  (106, 'Polvo para hornear', 0.50, 'cdita'),
  (106, 'Cúrcuma', 0.33, 'cdita'),
  (106, 'Huevo', 2.00, 'u'),
  (106, 'Aceite', 100.00, 'ml'),
  (106, 'Leche', 150.00, 'ml'),
  (106, 'Aceite de oliva', 1.00, 'c/n'),
  (106, 'Cebolla', 1.00, 'c/n'),
  (106, 'Pimientos (rojo, verde y amarillo)', 1.00, 'c/n'),
  (106, 'Tomate', 1.00, 'u'),
  (106, 'Pimienta', 1.00, 'c/n'),
  (106, 'Lomo de atún', 1.00, 'lata'),
  (106, 'Aceitunas', 1.00, 'c/n'),
  (106, 'Huevo duro', 1.00, 'c/n'),

  -- 107. Sánguche de milanesa sin TACC
  (107, 'Premezcla sin gluten', 250.00, 'g'),
  (107, 'Harina de trigo sarraceno', 1.00, 'c/n'),
  (107, 'Polvo para hornear', 4.00, 'g'),
  (107, 'Psyllium', 4.00, 'g'),
  (107, 'Goma xántica', 4.00, 'g'),
  (107, 'Sal', 1.00, 'c/n'),
  (107, 'Levadura seca', 1.00, 'c/n'),
  (107, 'Azúcar', 1.00, 'cdita'),
  (107, 'Agua', 250.00, 'ml'),
  (107, 'Huevo', 2.00, 'u'),
  (107, 'Aceite', 50.00, 'ml'),
  (107, 'Milanesa sin TACC', 1.00, 'c/n'),
  (107, 'Lechuga crespa', 1.00, 'c/n'),
  (107, 'Tomate', 1.00, 'c/n'),
  (107, 'Picante', 1.00, 'c/n'),

  -- 108. Pan lactal sin gluten
  (108, 'Premezcla sin gluten', 350.00, 'g'),
  (108, 'Levadura seca', 10.00, 'g'),
  (108, 'Azúcar', 1.00, 'cdita'),
  (108, 'Leche tibia', 400.00, 'ml'),
  (108, 'Sal', 1.00, 'c/n'),
  (108, 'Psyllium', 1.00, 'cdita'),
  (108, 'Goma xántica', 1.00, 'cdita'),
  (108, 'Huevo', 2.00, 'u'),
  (108, 'Aceite', 50.00, 'ml'),

  -- 109. Pionono sin gluten
  (109, 'Huevo', 4.00, 'u'),
  (109, 'Azúcar', 40.00, 'g'),
  (109, 'Miel', 4.00, 'g'),
  (109, 'Premezcla sin gluten', 40.00, 'g'),
  (109, 'Goma xántica', 0.50, 'cdita'),
  (109, 'Polvo para hornear', 4.00, 'g'),
  (109, 'Manteca', 1.00, 'c/n'),
  (109, 'Esencia de vainilla', 1.00, 'c/n'),
  (109, 'Salsa golf', 1.00, 'c/n'),
  (109, 'Pollo', 1.00, 'c/n'),
  (109, 'Aceitunas', 1.00, 'c/n'),
  (109, 'Alcaparras', 1.00, 'c/n'),
  (109, 'Ají', 1.00, 'c/n'),
  (109, 'Huevo duro', 1.00, 'c/n'),
  (109, 'Queso crema', 1.00, 'c/n'),

  -- 110. Pan de miga sin gluten
  (110, 'Levadura seca', 10.00, 'g'),
  (110, 'Azúcar', 1.00, 'cdita'),
  (110, 'Agua tibia', 300.00, 'ml'),
  (110, 'Premezcla sin gluten', 400.00, 'g'),
  (110, 'Polvo para hornear', 1.00, 'cdita'),
  (110, 'Sal', 1.00, 'c/n'),
  (110, 'Goma xántica', 1.00, 'cdita'),
  (110, 'Huevo', 2.00, 'u'),
  (110, 'Aceite', 50.00, 'ml'),

  -- 111. Pan sanguchero sin TACC
  (111, 'Premezcla sin gluten', 250.00, 'g'),
  (111, 'Harina de trigo sarraceno', 50.00, 'g'),
  (111, 'Polvo para hornear', 4.00, 'g'),
  (111, 'Psyllium', 4.00, 'g'),
  (111, 'Goma xántica', 4.00, 'g'),
  (111, 'Sal', 1.00, 'c/n'),
  (111, 'Levadura seca', 1.00, 'c/n'),
  (111, 'Azúcar', 1.00, 'cdita'),
  (111, 'Agua', 250.00, 'ml'),
  (111, 'Huevo', 2.00, 'u'),
  (111, 'Aceite', 50.00, 'ml'),

  -- 112. Pan sin gluten para principiantes
  (112, 'Premezcla sin gluten', 300.00, 'g'),
  (112, 'Polvo para hornear', 1.00, 'cdita'),
  (112, 'Psyllium', 1.00, 'cdita'),
  (112, 'Goma xántica', 1.00, 'cdita'),
  (112, 'Sal', 1.00, 'c/n'),
  (112, 'Levadura seca', 10.00, 'g'),
  (112, 'Azúcar', 1.00, 'cdita'),
  (112, 'Agua', 250.00, 'ml'),
  (112, 'Huevo', 2.00, 'u'),
  (112, 'Aceite', 50.00, 'ml'),

  -- 113. Pizza sin gluten
  (113, 'Premezcla sin gluten', 250.00, 'g'),
  (113, 'Polvo para hornear', 1.00, 'cdita'),
  (113, 'Goma xántica', 1.00, 'cdita'),
  (113, 'Sal', 1.00, 'c/n'),
  (113, 'Levadura seca', 10.00, 'g'),
  (113, 'Azúcar', 1.00, 'cdita'),
  (113, 'Agua tibia', 250.00, 'ml'),
  (113, 'Aceite', 50.00, 'ml'),
  (113, 'Harina de arroz', 1.00, 'c/n'),
  (113, 'Salsa de tomate', 1.00, 'c/n'),
  (113, 'Queso', 1.00, 'c/n'),
  (113, 'Aceitunas', 1.00, 'c/n'),
  (113, 'Orégano', 1.00, 'c/n'),

  -- 114. Pizza sin TACC de miga esponjosa
  (114, 'Levadura seca', 5.00, 'g'),
  (114, 'Azúcar', 1.00, 'c/n'),
  (114, 'Agua', 250.00, 'ml'),
  (114, 'Premezcla sin gluten', 150.00, 'g'),
  (114, 'Harina de trigo sarraceno', 100.00, 'g'),
  (114, 'Sal', 1.00, 'c/n'),
  (114, 'Polvo para hornear', 4.00, 'g'),
  (114, 'Psyllium', 1.00, 'cdita'),
  (114, 'Aceite', 30.00, 'ml'),
  (114, 'Harina de arroz', 1.00, 'c/n'),
  (114, 'Salsa de tomate', 1.00, 'c/n'),
  (114, 'Queso', 1.00, 'c/n'),
  (114, 'Aceitunas', 1.00, 'c/n'),

  -- 115. Pan sin gluten amasado
  (115, 'Levadura seca', 10.00, 'g'),
  (115, 'Azúcar', 1.00, 'cdita'),
  (115, 'Agua', 200.00, 'ml'),
  (115, 'Premezcla sin gluten', 250.00, 'g'),
  (115, 'Harina de trigo sarraceno', 50.00, 'g'),
  (115, 'Polvo para hornear', 4.00, 'g'),
  (115, 'Psyllium', 4.00, 'g'),
  (115, 'Goma xántica', 1.00, 'cdita'),
  (115, 'Sal', 1.00, 'c/n'),
  (115, 'Huevo', 1.00, 'u'),
  (115, 'Aceite', 50.00, 'ml'),
  (115, 'Harina de arroz', 1.00, 'c/n'),

  -- 116. Pan baguette sin gluten
  (116, 'Levadura seca', 10.00, 'g'),
  (116, 'Azúcar', 1.00, 'c/n'),
  (116, 'Agua tibia', 100.00, 'ml'),
  (116, 'Premezcla sin gluten', 200.00, 'g'),
  (116, 'Harina de garbanzo', 50.00, 'g'),
  (116, 'Sal', 1.00, 'c/n'),
  (116, 'Polvo para hornear', 4.00, 'g'),
  (116, 'Psyllium', 1.00, 'cdita'),
  (116, 'Goma xántica', 1.00, 'cdita'),
  (116, 'Huevo', 1.00, 'u'),
  (116, 'Aceite', 50.00, 'ml'),
  (116, 'Harina de arroz', 1.00, 'c/n'),

  -- 117. Tapas de empanadas sin gluten
  (117, 'Premezcla sin gluten', 200.00, 'g'),
  (117, 'Harina de garbanzo', 25.00, 'g'),
  (117, 'Leche en polvo', 20.00, 'g'),
  (117, 'Goma xántica', 1.00, 'cdita'),
  (117, 'Psyllium', 1.00, 'cdita'),
  (117, 'Sal', 1.00, 'c/n'),
  (117, 'Huevo', 1.00, 'u'),
  (117, 'Aceite', 3.00, 'cda'),
  (117, 'Agua', 100.00, 'ml'),

  -- 118. Pan de hamburguesa sin gluten
  (118, 'Levadura seca', 5.00, 'g'),
  (118, 'Azúcar', 1.00, 'cdita'),
  (118, 'Leche tibia', 120.00, 'ml'),
  (118, 'Huevo', 2.00, 'u'),
  (118, 'Aceite', 80.00, 'ml'),
  (118, 'Fécula de mandioca', 250.00, 'g'),
  (118, 'Polvo para hornear', 1.00, 'cdita'),
  (118, 'Queso semiduro rallado', 150.00, 'g'),

  -- 119. Ñoquis de papa sin TACC
  (119, 'Papa', 300.00, 'g'),
  (119, 'Queso semiduro rallado', 1.00, 'c/n'),
  (119, 'Sal', 1.00, 'c/n'),
  (119, 'Pimienta', 1.00, 'c/n'),
  (119, 'Nuez moscada', 1.00, 'c/n'),
  (119, 'Huevo', 1.00, 'u'),
  (119, 'Premezcla sin gluten', 1.00, 'c/n'),

  -- 120. Tortas fritas sin TACC
  (120, 'Premezcla sin gluten', 150.00, 'g'),
  (120, 'Harina de garbanzo', 50.00, 'g'),
  (120, 'Huevo', 1.00, 'u'),
  (120, 'Aceite', 3.00, 'cda'),
  (120, 'Sal', 1.00, 'c/n'),
  (120, 'Polvo para hornear', 0.50, 'cdita'),
  (120, 'Goma xántica', 0.50, 'cdita'),
  (120, 'Agua', 1.00, 'c/n'),
  (120, 'Aceite para freír', 1.00, 'c/n'),
  (120, 'Azúcar', 1.00, 'c/n')
) as v(id_receta, nombre, cantidad, abreviatura)
join ingredientes i on i.nombre = v.nombre
join unidades u on u.abreviatura = v.abreviatura
on conflict (id_receta, id_ingrediente) do update
set cantidad = excluded.cantidad,
    id_unidad = excluded.id_unidad;

commit;
