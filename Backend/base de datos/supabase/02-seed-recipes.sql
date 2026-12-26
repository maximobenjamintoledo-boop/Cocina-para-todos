-- ==============================================================================
-- Cocina para Todos: datos iniciales de recetas para Supabase (PostgreSQL)
-- Generado el 2026-11-13 desde Cocina-para-todos/Cocina/app.js (nombres ya corregidos).
--
-- 86 recetas: 17 postres, 50 celíacas, 10 veganas, 9 vegetarianas.
--   * El 2026-12-18 se quitaron las 113 recetas sin ingredientes cargados
--     (121, 151 a 252 y 410 a 419). En una base ya cargada, borrarlas con
--     09-eliminar-recetas-sin-ingredientes.sql.
--   * Conserva los IDs, las URLs de YouTube y los canales del frontend.
--   * Postres -> categoría 'Postres'. Celíaco, Vegana y Vegetariana -> etiquetas.
--     Las veganas también llevan 'Vegetariana' (RN-04).
--   * Etiquetas con validada = FALSE: los ingredientes no están cargados ni verificados (RN-01).
--   * instrucciones queda NULL hasta cargar el paso a paso.
--
-- Seguro de re-ejecutar: ON CONFLICT DO NOTHING (no duplica registros).
-- Ejecutar en: Supabase > SQL Editor, DESPUÉS de 01-schema.sql.
-- ==============================================================================

begin;

-- Catálogos oficiales (domain-and-business-rules.md, sección 3)
insert into categorias (nombre) values ('Postres'), ('Carnes'), ('Pastas'), ('Ensaladas')
on conflict (nombre) do nothing;
insert into etiquetas (nombre) values ('Apto celíacos'), ('Vegetariana'), ('Vegana'), ('Fitness')
on conflict (nombre) do nothing;

-- Recetas
insert into recetas (id_receta, nombre, video_url, canal, publicado) values
  (1, 'Panqueques', 'https://www.youtube.com/watch?v=J45Af6F8l-8', 'Paulina Cocina', true),
  (2, 'Postre en copa', 'https://www.youtube.com/watch?v=BPwXIup_pRo', 'Paulina Cocina', true),
  (3, 'Tiramisú', 'https://www.youtube.com/watch?v=WC6WPofXFNs', 'Paulina Cocina', true),
  (4, 'Torta de manzana', 'https://www.youtube.com/watch?v=g7cVPgseIVI', 'Paulina Cocina', true),
  (5, 'Postre Balcarce', 'https://www.youtube.com/watch?v=rseLyvNPUAA', 'Paulina Cocina', true),
  (6, 'Torta de chocolate', 'https://www.youtube.com/watch?v=tJmODxtj-Sw', 'Paulina Cocina', true),
  (7, 'Barrita de cereal', 'https://www.youtube.com/watch?v=bAxzaHR6CaY', 'Paulina Cocina', true),
  (8, 'Brownie casero', 'https://www.youtube.com/watch?v=HJkHmAfZPKw', 'Paulina Cocina', true),
  (9, 'Receta Nº 9', 'https://www.youtube.com/watch?v=e6rjwAsbyj0', 'Paulina Cocina', true),
  (10, 'Cheesecake', 'https://www.youtube.com/watch?v=Tpx_AyfWwiI', 'Paulina Cocina', true),
  (11, 'Receta Nº 11', 'https://www.youtube.com/watch?v=OVrhs0_UvP4', 'Paulina Cocina', true),
  (12, 'Postre de vainilla', 'https://www.youtube.com/watch?v=DHCcHIK2TpA', 'Paulina Cocina', true),
  (13, 'Pionono dulce mágico', 'https://www.youtube.com/watch?v=daqfmvQ5K0k', 'Paulina Cocina', true),
  (14, 'Postre de limón', 'https://www.youtube.com/watch?v=0AktyBtNIzw', 'Paulina Cocina', true),
  (15, 'Panqueque alemán', 'https://www.youtube.com/watch?v=QG70hbjfuQQ', 'Paulina Cocina', true),
  (16, 'Cheesecake de chocolate', 'https://www.youtube.com/watch?v=XvkIFT2BcX4', 'Paulina Cocina', true),
  (17, 'Alfajores caseros', 'https://www.youtube.com/watch?v=00CzMbUT0Kk', 'Paulina Cocina', true),
  (100, 'Pan casero sin gluten', 'https://www.youtube.com/watch?v=QOsB-Uoppfo', 'Soy Celíaco No Extraterrestre', true),
  (101, 'Pan de pancho sin TACC', 'https://www.youtube.com/watch?v=JRch07K3lV0', 'Soy Celíaco No Extraterrestre', true),
  (102, 'Calzone sin gluten en airfryer', 'https://www.youtube.com/watch?v=3RuyqcVTdy0', 'Soy Celíaco No Extraterrestre', true),
  (103, 'Galletas saladas sin gluten', 'https://www.youtube.com/watch?v=F912KFSqeGA', 'Soy Celíaco No Extraterrestre', true),
  (104, 'Calzone sin gluten al horno', 'https://www.youtube.com/watch?v=ElO7Bz7N7mQ', 'Soy Celíaco No Extraterrestre', true),
  (105, 'Pan sin gluten esponjoso y elástico', 'https://www.youtube.com/watch?v=Z-KMndWYRcU', 'Soy Celíaco No Extraterrestre', true),
  (106, 'Empanada gallega de atún sin gluten', 'https://www.youtube.com/watch?v=wrIuq5jNCSE', 'Soy Celíaco No Extraterrestre', true),
  (107, 'Sánguche de milanesa sin TACC', 'https://www.youtube.com/watch?v=iGbRTkkRios', 'Soy Celíaco No Extraterrestre', true),
  (108, 'Pan lactal sin gluten', 'https://www.youtube.com/watch?v=kshoPUQyvQo', 'Soy Celíaco No Extraterrestre', true),
  (109, 'Pionono sin gluten', 'https://www.youtube.com/watch?v=nahoi0CKdNQ', 'Soy Celíaco No Extraterrestre', true),
  (110, 'Pan de miga sin gluten', 'https://www.youtube.com/watch?v=U6fGPZ4W5Pc', 'Soy Celíaco No Extraterrestre', true),
  (111, 'Pan sanguchero sin TACC', 'https://www.youtube.com/watch?v=Kd76J5UGfB0', 'Soy Celíaco No Extraterrestre', true),
  (112, 'Pan sin gluten para principiantes', 'https://www.youtube.com/watch?v=42mq5IIek1E', 'Soy Celíaco No Extraterrestre', true),
  (113, 'Pizza sin gluten', 'https://www.youtube.com/watch?v=B94q9MJPHdc', 'Soy Celíaco No Extraterrestre', true),
  (114, 'Pizza sin TACC de miga esponjosa', 'https://www.youtube.com/watch?v=luexNmSbu_A', 'Soy Celíaco No Extraterrestre', true),
  (115, 'Pan sin gluten amasado', 'https://www.youtube.com/watch?v=7g2c6LbqyBM', 'Soy Celíaco No Extraterrestre', true),
  (116, 'Pan baguette sin gluten', 'https://www.youtube.com/watch?v=lqKRrOBfJag', 'Soy Celíaco No Extraterrestre', true),
  (117, 'Tapas de empanadas sin gluten', 'https://www.youtube.com/watch?v=RDHiwKBDbFQ', 'Soy Celíaco No Extraterrestre', true),
  (118, 'Pan de hamburguesa sin gluten', 'https://www.youtube.com/watch?v=NYHiv6rD0uA', 'Soy Celíaco No Extraterrestre', true),
  (119, 'Ñoquis de papa sin TACC', 'https://www.youtube.com/watch?v=b0c2lqtZFRc', 'Soy Celíaco No Extraterrestre', true),
  (120, 'Tortas fritas sin TACC', 'https://www.youtube.com/watch?v=w1tFBEsqVsc', 'Soy Celíaco No Extraterrestre', true),
  (122, 'Fideos sin gluten', 'https://www.youtube.com/watch?v=i_eBZN0Kidc', 'Soy Celíaco No Extraterrestre', true),
  (123, 'Fideos caseros sin gluten', 'https://www.youtube.com/watch?v=23ImLm8C4C8', 'Soy Celíaco No Extraterrestre', true),
  (124, 'Pizza sin gluten casera', 'https://www.youtube.com/watch?v=-TCiucDl2ms', 'Soy Celíaco No Extraterrestre', true),
  (125, 'Masa para wraps y burritos sin gluten', 'https://www.youtube.com/watch?v=dy2WatIp4e8', 'Soy Celíaco No Extraterrestre', true),
  (126, 'Pan de molde sin gluten, sin huevo ni leche', 'https://www.youtube.com/watch?v=4XnoF6eTikA', 'Soy Celíaco No Extraterrestre', true),
  (127, 'Masa de empanadas sin gluten y sin huevo', 'https://www.youtube.com/watch?v=q9cXxuMSEG0', 'Soy Celíaco No Extraterrestre', true),
  (128, 'Pan sin gluten de miga elástica', 'https://www.youtube.com/watch?v=qXlwmwWUsno', 'Soy Celíaco No Extraterrestre', true),
  (129, 'Masa de tarta salada sin gluten', 'https://www.youtube.com/watch?v=_K4Remo3odA', 'Soy Celíaco No Extraterrestre', true),
  (130, 'Pan sin gluten esponjoso y elástico', 'https://www.youtube.com/watch?v=wJdPn8BP5Gg', 'Soy Celíaco No Extraterrestre', true),
  (131, 'Pan sin gluten esponjoso y elástico', 'https://www.youtube.com/watch?v=NR_LFXXJ9Dc', 'Soy Celíaco No Extraterrestre', true),
  (132, 'Canelones sin TACC', 'https://www.youtube.com/watch?v=ce1uxcKJkZ0', 'Soy Celíaco No Extraterrestre', true),
  (133, 'Pizza sin gluten de trigo sarraceno y premezcla', 'https://www.youtube.com/watch?v=AtUvOj81YOI', 'Soy Celíaco No Extraterrestre', true),
  (134, 'Ñoquis de papa y maicena sin TACC', 'https://www.youtube.com/watch?v=FljnywG2KT4', 'Soy Celíaco No Extraterrestre', true),
  (135, 'Capeletis sin gluten', 'https://www.youtube.com/watch?v=YyMWYaKwArs', 'Soy Celíaco No Extraterrestre', true),
  (136, 'Galletas de queso sin TACC', 'https://www.youtube.com/watch?v=Il4tf7QXGlM', 'Soy Celíaco No Extraterrestre', true),
  (137, 'Pizza sin gluten de trigo sarraceno integral', 'https://www.youtube.com/watch?v=iueeVdh5tAg', 'Soy Celíaco No Extraterrestre', true),
  (138, 'Scones de queso sin gluten', 'https://www.youtube.com/watch?v=7LgZK4HrD-Q', 'Soy Celíaco No Extraterrestre', true),
  (139, 'Focaccia sin gluten', 'https://www.youtube.com/watch?v=cP6aa-N1oR0', 'Soy Celíaco No Extraterrestre', true),
  (140, 'Masa para tacos sin TACC', 'https://www.youtube.com/watch?v=7hmtO8-Ur4Y', 'Soy Celíaco No Extraterrestre', true),
  (141, 'Masa de tarta sin TACC', 'https://www.youtube.com/watch?v=s2FAfJ_FAw4', 'Soy Celíaco No Extraterrestre', true),
  (142, 'Tortas fritas sin TACC', 'https://www.youtube.com/watch?v=Ljl9a56LGfE', 'Soy Celíaco No Extraterrestre', true),
  (143, 'Pizza sin TACC para congelar', 'https://www.youtube.com/watch?v=vKKnKfsvadM', 'Soy Celíaco No Extraterrestre', true),
  (144, 'Muffins de queso sin TACC', 'https://www.youtube.com/watch?v=sQcdTHDIquo', 'Soy Celíaco No Extraterrestre', true),
  (145, 'Galletas saladas sin gluten', 'https://www.youtube.com/watch?v=xpSquTi5Lp4', 'Soy Celíaco No Extraterrestre', true),
  (146, 'Pizza sin gluten', 'https://www.youtube.com/watch?v=1zChXtreMUM', 'Soy Celíaco No Extraterrestre', true),
  (147, 'Pan de campo sin gluten', 'https://www.youtube.com/watch?v=W1NVd3kUoio', 'Soy Celíaco No Extraterrestre', true),
  (148, 'Pizza sándwich sin gluten', 'https://www.youtube.com/watch?v=kfa0NNps0nI', 'Soy Celíaco No Extraterrestre', true),
  (149, 'Pan sin TACC amasado sin lácteos', 'https://www.youtube.com/watch?v=NdY7e4EF0Dk', 'Soy Celíaco No Extraterrestre', true),
  (150, 'Snacks salados sin gluten', 'https://www.youtube.com/watch?v=J-4vgGxsbW4', 'Soy Celíaco No Extraterrestre', true),
  (400, 'Receta Nº 1', 'https://www.youtube.com/watch?v=9c2fJZ47xXs', 'Vida Vegana', true),
  (401, 'Seitán relleno', 'https://www.youtube.com/watch?v=v6aWMO3UQ08', 'Vida Vegana', true),
  (402, 'Pan de lentejas', 'https://www.youtube.com/watch?v=y-P-7-8ECMQ', 'Vida Vegana', true),
  (403, 'Receta Nº 4', 'https://www.youtube.com/watch?v=c_X5DGnXEto', 'Vida Vegana', true),
  (404, 'Receta Nº 5', 'https://www.youtube.com/watch?v=PRoOYgbn3nM', 'Vida Vegana', true),
  (405, 'Receta Nº 6', 'https://www.youtube.com/watch?v=8N5JDV-hYw8', 'Vida Vegana', true),
  (406, 'Receta Nº 7', 'https://www.youtube.com/watch?v=ocLOAo3CnC0', 'Vida Vegana', true),
  (407, 'Receta Nº 8', 'https://www.youtube.com/watch?v=X6-1H9jakZE', 'Vida Vegana', true),
  (408, 'Hamburguesa vegana de camote y frijoles', 'https://www.youtube.com/watch?v=PxkCjmwuZEE', 'Vida Vegana', true),
  (409, 'Receta Nº 10', 'https://www.youtube.com/watch?v=y9VhaoCA8-A', 'Vida Vegana', true),
  (500, 'Ensalada de la casa con aderezo de ajonjolí', 'https://www.youtube.com/watch?v=yTUWFW5wH0c', 'Cocina Vegetariana', true),
  (501, 'Aderezo de aguacate', 'https://www.youtube.com/watch?v=W31xiZbAQ4g', 'Cocina Vegetariana', true),
  (502, 'Aderezo de mostaza', 'https://www.youtube.com/watch?v=PZ7SYya2qto', 'Cocina Vegetariana', true),
  (503, 'Aderezo de cilantro con tofu', 'https://www.youtube.com/watch?v=GDtz88mH0jE', 'Cocina Vegetariana', true),
  (504, 'Aderezo de mango con cilantro', 'https://www.youtube.com/watch?v=CP6eY3pmRe8', 'Cocina Vegetariana', true),
  (505, 'Salsa de cacahuate estilo morelense', 'https://www.youtube.com/watch?v=pN_0O76x22g', 'Cocina Vegetariana', true),
  (506, 'Mantequilla de ajo sin lácteos', 'https://www.youtube.com/watch?v=PkDN3BS3TKo', 'Cocina Vegetariana', true),
  (507, 'Mantequilla con pimiento morrón', 'https://www.youtube.com/watch?v=9Dn0C6FWw_w', 'Cocina Vegetariana', true),
  (508, 'Mayonesa casera', 'https://www.youtube.com/watch?v=FOn0ucxd7l0', 'Cocina Vegetariana', true)
on conflict (id_receta) do nothing;

-- Que los próximos IDs automáticos continúen después del mayor ID cargado.
select setval(pg_get_serial_sequence('recetas', 'id_receta'), (select max(id_receta) from recetas));

-- Postres -> categoría
insert into receta_categoria (id_receta, id_categoria)
select v.id, c.id_categoria
from (values
    (1), (2), (3), (4), (5), (6), (7), (8), (9), (10), (11), (12),
    (13), (14), (15), (16), (17)
) as v(id)
join categorias c on c.nombre = 'Postres'
on conflict (id_receta, id_categoria) do nothing;

-- Celíaco -> etiqueta 'Apto celíacos' (no validada)
insert into receta_etiqueta (id_receta, id_etiqueta, validada, observaciones)
select v.id, e.id_etiqueta, false, 'Etiqueta tomada del canal de origen; ingredientes sin verificar'
from (values
    (100), (101), (102), (103), (104), (105), (106), (107), (108), (109), (110), (111),
    (112), (113), (114), (115), (116), (117), (118), (119), (120), (122), (123), (124),
    (125), (126), (127), (128), (129), (130), (131), (132), (133), (134), (135), (136),
    (137), (138), (139), (140), (141), (142), (143), (144), (145), (146), (147), (148),
    (149), (150)
) as v(id)
join etiquetas e on e.nombre = 'Apto celíacos'
on conflict (id_receta, id_etiqueta) do nothing;

-- Vegana -> etiqueta 'Vegana' (no validada)
insert into receta_etiqueta (id_receta, id_etiqueta, validada, observaciones)
select v.id, e.id_etiqueta, false, 'Etiqueta tomada del canal de origen; ingredientes sin verificar'
from (values
    (400), (401), (402), (403), (404), (405), (406), (407), (408), (409)
) as v(id)
join etiquetas e on e.nombre = 'Vegana'
on conflict (id_receta, id_etiqueta) do nothing;

-- Vegana y Vegetariana -> etiqueta 'Vegetariana' (RN-04, no validada)
insert into receta_etiqueta (id_receta, id_etiqueta, validada, observaciones)
select v.id, e.id_etiqueta, false, 'Etiqueta tomada del canal de origen; ingredientes sin verificar'
from (values
    (400), (401), (402), (403), (404), (405), (406), (407), (408), (409), (500), (501),
    (502), (503), (504), (505), (506), (507), (508)
) as v(id)
join etiquetas e on e.nombre = 'Vegetariana'
on conflict (id_receta, id_etiqueta) do nothing;

commit;

-- Verificación (opcional):
-- select count(*) from recetas;                    -- 86
-- select count(*) from receta_categoria;           -- 17
-- select count(*) from receta_etiqueta;            -- 79 (50 + 10 + 19)
