-- ============================================================
--  COPIA DE SEGURIDAD DE LA CARTA — Dairus Rosario
--  Generada automáticamente el 10/12/2026, 11:26:45
--  30 secciones · 183 productos
--
--  PARA VOLVER ATRÁS:
--  Supabase → SQL Editor → New query → pegar todo → Run.
--  ⚠️  Reemplaza la carta que haya en ese momento.
-- ============================================================

begin;

delete from public.categoria_opcion;
delete from public.products;
delete from public.categories;
delete from public.opciones;

-- opciones de la carta (el cliente elige una al abrir)
insert into public.opciones (id, name, description, image_url, sort_order, visible) values
  ('acb016e5-3f84-428f-ac42-b11ba407784d', 'Dairus', 'Día', 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/opcion-1790449707896.jpg', 1, true),
  ('6da8601a-aea1-4350-8fd0-fd59fa55cfd3', 'Secret Garden', 'Noche', 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/opcion-1790448792230.jpg', 2, true);

-- 1. Desayunos
with c as (
  insert into public.categories (id, name, description, sort_order, visible, image_url)
  values ('29d30163-4fe3-4856-b798-fb0e57f9e093', 'Desayunos', '', 1, true, 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/seccion-1789097344940.jpg') returning id
)
insert into public.products (category_id, name, description, price, price_note, sort_order, visible, sold_out, featured, image_url)
select c.id, v.name, v.descr, v.price, v.nota, v.ord, v.vis, v.agot, v.dest, v.foto from c, (values
  ('Clásico', 'Infusión con 2 medias lunas/facturas', 5000::numeric, '', 1, true, false, false, null::text),
  ('Tostadas', 'Infusión con 2 tostadas, mermelada y queso crema/dulce de leche/manteca', 6000, '', 2, true, false, false, null),
  ('Tostón', 'Infusión con 1 tostón con huevos revueltos, 2 fetas de jamón cocido, 2 fetas de queso, yogurt y granolas', 9500, '', 3, true, false, false, null),
  ('Avocado', 'Infusión con 2 huevos revueltos, palta, tomates cherry y semillas', 9500, '', 4, true, false, false, null),
  ('Rosarino', 'Infusión con ½ tostado/carlito', 9000, '', 5, true, false, false, null),
  ('Proteico', 'Infusión con 1 tostón, 2 huevos revueltos, 2 fetas de panceta a la plancha, 2 fetas de queso y mix de frutos secos', 10000, '', 6, true, false, false, null),
  ('Saludable', 'Yogurt con granolas, frutas, dips de miel y exprimido/licuado', 10000, '', 7, true, false, false, null),
  ('Campestre', 'Infusión en tazón de 750cc de café filtrado, pan flauta con manteca, rodajas de salamín y jugo exprimido', 14000, '', 8, true, false, false, null),
  ('Tostón del garden', 'Infusión con una tostada crujiente de base, queso untable sobre un colchón de rúcula, trozos de roquefort y pera', 15000, '', 9, true, false, false, null)
) as v(name, descr, price, nota, ord, vis, agot, dest, foto);

-- 2. Cafetería
with c as (
  insert into public.categories (id, name, description, sort_order, visible, image_url)
  values ('c01ec70b-0a5a-4dde-a321-b4912f4a6479', 'Cafetería', '', 2, true, 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/seccion-1788574561019.jpg') returning id
)
insert into public.products (category_id, name, description, price, price_note, sort_order, visible, sold_out, featured, image_url)
select c.id, v.name, v.descr, v.price, v.nota, v.ord, v.vis, v.agot, v.dest, v.foto from c, (values
  ('Americano', 'Doble shot de café, agua caliente', 3500::numeric, '', 1, true, false, false, null::text),
  ('Espresso', 'Shot de café', 2000, '', 2, true, false, false, null),
  ('Flat White/Cortado doble', 'Doble shot de café, leche texturizada', 3500, '', 3, true, false, false, null),
  ('Jarrita', 'Americano, cortado, lágrima', 2500, '', 4, true, false, false, null),
  ('Lágrima doble', 'Leche texturizada, ½ shot de café', 3500, '', 5, true, false, false, null),
  ('Latte/Café con leche', 'Shot de café, leche texturizada', 3500, '', 6, true, false, false, null),
  ('Pocillo', 'Americano, cortado, lágrima', 2000, '', 7, true, false, false, null),
  ('Remo', 'Leche texturizada, barrita de chocolate', 4500, '', 8, true, false, false, null),
  ('Té/Mate cocido', 'Con o sin leche', 2500, '', 9, true, false, false, null)
) as v(name, descr, price, nota, ord, vis, agot, dest, foto);

-- 3. Especialidad
with c as (
  insert into public.categories (id, name, description, sort_order, visible, image_url)
  values ('06ed7588-d422-4288-be2d-f4c845646ef2', 'Especialidad', '', 3, true, 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/seccion-1789096145418.jpg') returning id
)
insert into public.products (category_id, name, description, price, price_note, sort_order, visible, sold_out, featured, image_url)
select c.id, v.name, v.descr, v.price, v.nota, v.ord, v.vis, v.agot, v.dest, v.foto from c, (values
  ('Capuccino de pistacho', 'Shot de café, ½ oz syrup pistacho, leche texturizada', 4500::numeric, '', 1, true, false, false, null::text),
  ('Capuccino tricolor', 'Leche texturizada, café, cacao y canela', 4500, '', 2, true, false, false, null),
  ('Caramel Machiatto', 'Doble shot de café, ½ oz de syrup de caramelo, leche texturizada', 4500, '', 3, true, false, false, null),
  ('Cookie Coffee', '2 shot de café, espuma de leche', 6000, '', 4, true, false, false, null),
  ('Cookie Cup Afogatto', 'Vasito de galletitas de vainilla y baño de chocolate, relleno de helado de americana o vainilla, shot de café', 8000, '', 5, true, false, false, null),
  ('Mokaccino', 'Shot de café, ½ oz chocolate, leche texturizada', 4500, '', 6, true, false, false, null),
  ('Vainilla Latte', 'Shot de café, ½ oz syrup de vainilla, leche texturizada', 4500, '', 7, true, false, false, null)
) as v(name, descr, price, nota, ord, vis, agot, dest, foto);

-- 4. Iced Coffe
with c as (
  insert into public.categories (id, name, description, sort_order, visible, image_url)
  values ('186d1490-e55a-4338-a8ab-66620480c11d', 'Iced Coffe', '', 4, true, 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/seccion-1789096885104.jpg') returning id
)
insert into public.products (category_id, name, description, price, price_note, sort_order, visible, sold_out, featured, image_url)
select c.id, v.name, v.descr, v.price, v.nota, v.ord, v.vis, v.agot, v.dest, v.foto from c, (values
  ('Iced Americano', 'Doble shot de espresso, agua/hielo', 5500::numeric, '', 1, true, false, false, null::text),
  ('Iced Caramel Machiatto', 'Shot de espresso, ¼ oz syrup de caramelo, leche/hielo', 5500, '', 2, true, false, false, null),
  ('Iced Flat White', 'Doble shot de espresso, leche/hielo', 5500, '', 3, true, false, false, null),
  ('Iced Latte', 'Shot de espresso, leche/hielo', 5500, '', 4, true, false, false, null),
  ('Iced Pistacho', 'Shot de espresso, ½ oz syrup pistacho, leche/hielo', 5500, '', 5, true, false, false, null),
  ('Iced coffe avellana', 'Syrup de avellana, hielo, leche texturizada y cafe', 7000, '', 6, true, false, false, null)
) as v(name, descr, price, nota, ord, vis, agot, dest, foto);

-- 5. Sándwiches calientes
with c as (
  insert into public.categories (id, name, description, sort_order, visible, image_url)
  values ('9fdb560f-0aae-4c4b-926c-651869760fdd', 'Sándwiches calientes', '', 5, true, 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/seccion-1789095220032.jpg') returning id
)
insert into public.products (category_id, name, description, price, price_note, sort_order, visible, sold_out, featured, image_url)
select c.id, v.name, v.descr, v.price, v.nota, v.ord, v.vis, v.agot, v.dest, v.foto from c, (values
  ('Calentito', 'Pan de campo, manteca, jamón y queso', 6000::numeric, '', 1, true, false, false, null::text),
  ('Carlito/Tostado', '', 10000, '', 2, true, false, false, null),
  ('Carlito especial', '', 16000, '', 3, true, false, false, null),
  ('Carlito pollo', '', 18000, '', 4, true, false, false, null),
  ('Dairus', 'Carne vacuna desmechada a las finas hierbas, con cebolla y queso gratinado, en pan de lomo con semillas', 18000, '', 5, true, false, false, null)
) as v(name, descr, price, nota, ord, vis, agot, dest, foto);

-- 6. Sándwiches fríos
with c as (
  insert into public.categories (id, name, description, sort_order, visible, image_url)
  values ('05ba652f-29c1-4011-94af-cf9929acde49', 'Sándwiches fríos', 'Pan de campo', 6, true, 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/seccion-1788577653198.jpg') returning id
)
insert into public.products (category_id, name, description, price, price_note, sort_order, visible, sold_out, featured, image_url)
select c.id, v.name, v.descr, v.price, v.nota, v.ord, v.vis, v.agot, v.dest, v.foto from c, (values
  ('Atún', '', 5000::numeric, '', 1, true, false, false, null::text),
  ('Chipá de jamón y queso', 'Pan de chipa jamón y queso', 7500, '', 3, true, false, false, null),
  ('Pollo', '', 6500, '', 4, true, false, false, null),
  ('Primavera', 'Pan de cámpora con j y , lechuga y tomate', 5000, '', 5, true, false, false, null),
  ('Primavera (Miga)', '', 10000, '', 6, true, false, false, null),
  ('Vegetariano', '', 6500, '', 7, true, false, false, null),
  ('Chipa crudo y rucula', '', 12000, '', 8, true, false, false, null)
) as v(name, descr, price, nota, ord, vis, agot, dest, foto);

-- 7. Focaccias
with c as (
  insert into public.categories (id, name, description, sort_order, visible, image_url)
  values ('6328258a-f7dc-4635-9af2-fa4094de1137', 'Focaccias', 'acompañadas de papas', 7, true, 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/seccion-1789097834482.jpg') returning id
)
insert into public.products (category_id, name, description, price, price_note, sort_order, visible, sold_out, featured, image_url)
select c.id, v.name, v.descr, v.price, v.nota, v.ord, v.vis, v.agot, v.dest, v.foto from c, (values
  ('Amor', 'Mortadela c/pistacho, queso Pategras c/manteca', 15000::numeric, '', 1, true, false, false, null::text),
  ('Campo', 'Salamín picado grueso y queso Pategras c/manteca', 15000, '', 2, true, false, false, null),
  ('Mediterránea', 'Jamón crudo, queso Patregras, rúcula, tomates cherrys, lluvia de Parmesano c/manteca y oliva', 15000, '', 3, true, false, false, null),
  ('Romántica', 'Escabeche de verduras, queso Tybo c/manteca', 13000, '', 4, true, false, false, null),
  ('Hongos', 'Focaccia, aceite de oliva,queso y hongos pino,portobello y champignone', 15000, '', 5, true, false, false, null),
  ('Mariscos', 'salteado de mariscos con salsa golf y queso gratinado', 20000, '', 6, true, false, false, null)
) as v(name, descr, price, nota, ord, vis, agot, dest, foto);

-- 8. Croissants
with c as (
  insert into public.categories (id, name, description, sort_order, visible, image_url)
  values ('c05c378a-0482-4589-91c4-681182d9567f', 'Croissants', '', 8, true, 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/seccion-1788578503635.jpg') returning id
)
insert into public.products (category_id, name, description, price, price_note, sort_order, visible, sold_out, featured, image_url)
select c.id, v.name, v.descr, v.price, v.nota, v.ord, v.vis, v.agot, v.dest, v.foto from c, (values
  ('Croiffle', 'Croissant cocido en wafflera con crema diplomata con mix de frutas', 8000::numeric, '', 1, true, false, false, null::text),
  ('El cuore de Ella', 'Croissant Calentito por afuera y helado dentro', 8000, '', 2, true, false, false, null),
  ('Dulce de leche', '', 7000, '', 3, true, false, false, null),
  ('Nutella', '', 10000, '', 4, true, false, false, null),
  ('Pastelera', '', 7500, '', 5, true, false, false, null),
  ('mediterranea', 'Crudo, rúcula, manteca, queso y cherry', 8000, '', 6, true, false, false, null),
  ('Salado con jamón y queso', '', 6000, '', 7, true, false, false, null),
  ('Croiffle con pistachio', 'Croissant cocido con wafflera con ganache de pistachio y pistachio picados', 10000, '', 8, true, false, false, null)
) as v(name, descr, price, nota, ord, vis, agot, dest, foto);

-- 9. Cuchariables Rosario
with c as (
  insert into public.categories (id, name, description, sort_order, visible, image_url)
  values ('46eccbb1-43e0-4bfe-bb37-d8b13dcb758d', 'Cuchariables Rosario', '', 9, true, 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/seccion-1790253915070.jpg') returning id
)
insert into public.products (category_id, name, description, price, price_note, sort_order, visible, sold_out, featured, image_url)
select c.id, v.name, v.descr, v.price, v.nota, v.ord, v.vis, v.agot, v.dest, v.foto from c, (values
  ('Cheescake Rosario', 'Galletitas, vainillas, cheescake y frutos rojos', 6000::numeric, '', 1, true, false, false, null::text),
  ('Chocotorta Rosario', 'Chocolinas y chocotorta', 6000, '', 2, true, false, false, null),
  ('Oreo Rosario', 'Galletitas oreo, dulce de leche y crema oreo', 6000, '', 3, true, false, false, null)
) as v(name, descr, price, nota, ord, vis, agot, dest, foto);

-- 10. Waffles
with c as (
  insert into public.categories (id, name, description, sort_order, visible, image_url)
  values ('c0440f1a-41e9-4d47-879f-9956e33d0f17', 'Waffles', '', 10, true, 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/seccion-1788579546316.jpg') returning id
)
insert into public.products (category_id, name, description, price, price_note, sort_order, visible, sold_out, featured, image_url)
select c.id, v.name, v.descr, v.price, v.nota, v.ord, v.vis, v.agot, v.dest, v.foto from c, (values
  ('Choco Oreo', '', 8500::numeric, '', 1, true, false, false, null::text),
  ('Dulce de leche y banana', '', 8500, '', 2, true, false, false, null),
  ('Frutilla y chantilly', '', 8500, '', 3, true, false, false, null),
  ('Helado americana, frutos rojos y salsa de caramelo', '', 8500, '', 4, true, false, false, null),
  ('Waffles salado', 'Waffles, queso crema, tomate, palta y huevo frito', 9500, '', 5, true, false, false, null),
  ('Waffles Americano', 'Waffles , palta, huevos revueltos, panceta y cheddar', 12000, '', 6, true, false, false, null)
) as v(name, descr, price, nota, ord, vis, agot, dest, foto);

-- 11. Tortas (Individuales)
with c as (
  insert into public.categories (id, name, description, sort_order, visible, image_url)
  values ('53b88b24-25ad-49cd-a65e-b9834884825b', 'Tortas (Individuales)', '', 11, true, 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/seccion-1789097047265.jpg') returning id
)
insert into public.products (category_id, name, description, price, price_note, sort_order, visible, sold_out, featured, image_url)
select c.id, v.name, v.descr, v.price, v.nota, v.ord, v.vis, v.agot, v.dest, v.foto from c, (values
  ('Baby quaker', '', 8000::numeric, '', 1, true, false, false, null::text),
  ('Brownie', 'Dulce de leche, chantilly o merengue y frutas o golosinas', 7000, '', 2, true, false, false, null),
  ('Chesse cake', '', 8000, '', 3, true, false, false, null),
  ('Chocotorta - Choco Oreo', '', 7500, '', 4, true, false, false, null),
  ('Crumble manzana', '', 6000, '', 5, true, false, false, null),
  ('Lima Key', '', 7500, '', 6, true, false, false, null),
  ('Tarta frutal / frutilla', '', 7500, '', 7, true, false, false, null),
  ('Tiramisú', '', 7000, '', 8, true, false, false, null),
  ('Tres chocolates', '', 8000, '', 9, true, false, false, null)
) as v(name, descr, price, nota, ord, vis, agot, dest, foto);

-- 12. Tortas (Porciones)
with c as (
  insert into public.categories (id, name, description, sort_order, visible, image_url)
  values ('90001afc-6cc4-461a-91b0-f181771371cc', 'Tortas (Porciones)', '', 12, true, 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/seccion-1789097169811.jpg') returning id
)
insert into public.products (category_id, name, description, price, price_note, sort_order, visible, sold_out, featured, image_url)
select c.id, v.name, v.descr, v.price, v.nota, v.ord, v.vis, v.agot, v.dest, v.foto from c, (values
  ('Brownie Ferrero', '', 10000::numeric, '', 1, true, false, false, null::text),
  ('Budín de limón y arándanos', '', 5500, '', 2, true, false, false, null),
  ('Dairus', 'Torta de vainilla, rellenos ganache de choco blanco con f. Rojos y ganache de pistachio', 9500, '', 3, true, false, false, null),
  ('Lemon Pie', '', 7000, '', 4, true, false, false, null),
  ('Matilda', '', 8500, '', 5, true, false, false, null),
  ('Red velvet', '', 8500, '', 6, true, false, false, null),
  ('Ricota', '', 5500, '', 7, true, false, false, null)
) as v(name, descr, price, nota, ord, vis, agot, dest, foto);

-- 13. Cookies
with c as (
  insert into public.categories (id, name, description, sort_order, visible, image_url)
  values ('142d5a9c-95fc-4d09-9c57-3f0f828dac17', 'Cookies', '', 13, true, 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/seccion-1788578223922.jpg') returning id
)
insert into public.products (category_id, name, description, price, price_note, sort_order, visible, sold_out, featured, image_url)
select c.id, v.name, v.descr, v.price, v.nota, v.ord, v.vis, v.agot, v.dest, v.foto from c, (values
  ('Brownie', '', 4500::numeric, '', 1, true, false, false, null::text),
  ('Nutella', '', 5000, '', 5, true, false, false, null),
  ('Pistachio', '', 5000, '', 6, true, false, false, null),
  ('Red Velvet', '', 5000, '', 7, true, false, false, null)
) as v(name, descr, price, nota, ord, vis, agot, dest, foto);

-- 14. Donas
with c as (
  insert into public.categories (id, name, description, sort_order, visible, image_url)
  values ('aabd9d8f-68d0-46df-8479-67bf8b44ac07', 'Donas', '', 14, true, 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/seccion-1789097241742.jpg') returning id
)
insert into public.products (category_id, name, description, price, price_note, sort_order, visible, sold_out, featured, image_url)
select c.id, v.name, v.descr, v.price, v.nota, v.ord, v.vis, v.agot, v.dest, v.foto from c, (values
  ('Clásicas', '', 3000::numeric, '', 1, true, false, false, null::text),
  ('Coron', 'Frutillas y chantilly', 6000, '', 2, true, false, false, null),
  ('Dairus', 'Rellena con Nutella, baño de chocolate con cubos de brownie y Ferrero en el centro', 9000, '', 3, true, false, false, null),
  ('Pista', 'Bañada con choco saborizado, rellena con crema de pistacho y lluvia de pistacho', 9000, '', 4, true, false, false, null),
  ('Rellenas de dulce de leche', '', 4000, '', 5, true, false, false, null)
) as v(name, descr, price, nota, ord, vis, agot, dest, foto);

-- 15. Fritos
with c as (
  insert into public.categories (id, name, description, sort_order, visible, image_url)
  values ('526cdf35-e291-4f78-9b4f-bdf2d687b345', 'Fritos', '', 15, true, 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/seccion-1789100891388.jpg') returning id
)
insert into public.products (category_id, name, description, price, price_note, sort_order, visible, sold_out, featured, image_url)
select c.id, v.name, v.descr, v.price, v.nota, v.ord, v.vis, v.agot, v.dest, v.foto from c, (values
  ('Churro', '', 1000::numeric, '', 1, true, false, false, null::text),
  ('Churro acompan̈ado', 'Dulce de leche o pastelera', 1200, '', 2, true, false, false, null),
  ('Churro oreo', '', 1200, '', 3, true, false, false, null),
  ('Minis', 'Mini churros con tres dip, dulce de leche, pastelera y Nutella opcional con almíbar', 15000, '', 4, true, false, false, null),
  ('Pastelitos criollos', '', 2000, '', 5, true, false, false, null),
  ('Tortas fritas', '', 500, '', 6, true, false, false, null)
) as v(name, descr, price, nota, ord, vis, agot, dest, foto);

-- 16. Panadería
with c as (
  insert into public.categories (id, name, description, sort_order, visible, image_url)
  values ('bbc8e402-33e7-4fc9-b224-ce08f961f65e', 'Panadería', '', 16, true, 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/seccion-1788577324647.jpg') returning id
)
insert into public.products (category_id, name, description, price, price_note, sort_order, visible, sold_out, featured, image_url)
select c.id, v.name, v.descr, v.price, v.nota, v.ord, v.vis, v.agot, v.dest, v.foto from c, (values
  ('Medialunas, facturas, bizcochos', '', 1200::numeric, '', 1, true, false, false, null::text),
  ('Chipá', '', 1200, '', 2, true, false, false, null),
  ('Chocolatoso', '', 3000, '', 3, true, false, false, null)
) as v(name, descr, price, nota, ord, vis, agot, dest, foto);

-- 17. Brunch
with c as (
  insert into public.categories (id, name, description, sort_order, visible, image_url)
  values ('7ff8d9f1-20ee-4059-9608-70a27f9c813c', 'Brunch', '', 17, true, 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/seccion-1788579166827.jpg') returning id
)
insert into public.products (category_id, name, description, price, price_note, sort_order, visible, sold_out, featured, image_url)
select c.id, v.name, v.descr, v.price, v.nota, v.ord, v.vis, v.agot, v.dest, v.foto from c, (values
  ('Brunch Dairus', '2 alfajorcitos de maicena, 1 brownie, 1 cheese cake, 1 dona coron, 2 chipá, 1 focaccia a elección, 2 tazones y 2 vasos de limonada o jugo', 57000::numeric, 'Para 2 personas', 1, true, false, false, null::text)
) as v(name, descr, price, nota, ord, vis, agot, dest, foto);

-- 18. Copetín
with c as (
  insert into public.categories (id, name, description, sort_order, visible, image_url)
  values ('cf82aa5a-0866-470b-9471-f0ca6bdbd61b', 'Copetín', '', 18, true, 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/seccion-1789099271530.jpg') returning id
)
insert into public.products (category_id, name, description, price, price_note, sort_order, visible, sold_out, featured, image_url)
select c.id, v.name, v.descr, v.price, v.nota, v.ord, v.vis, v.agot, v.dest, v.foto from c, (values
  ('Dados de queso saborizados', '', 5000::numeric, '', 1, true, false, false, null::text),
  ('Maní', '', 3000, '', 2, true, false, false, null),
  ('Olivas', '', 3500, '', 3, true, false, false, null),
  ('Palitos', '', 2500, '', 4, true, false, false, null),
  ('Papas copetín', '', 3000, '', 5, true, false, false, null),
  ('Papas de la casa', 'Papas con panceta, huevo y verdeo', 15000, '', 6, true, false, false, null),
  ('Cheddar', '', 3000, 'Adicional', 7, true, false, false, null)
) as v(name, descr, price, nota, ord, vis, agot, dest, foto);

-- 19. Para picar en el garden
with c as (
  insert into public.categories (id, name, description, sort_order, visible, image_url)
  values ('4d364f60-c0ab-467e-ba40-0c5358c4b3b9', 'Para picar en el garden', '', 19, true, 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/seccion-1789098892523.jpg') returning id
)
insert into public.products (category_id, name, description, price, price_note, sort_order, visible, sold_out, featured, image_url)
select c.id, v.name, v.descr, v.price, v.nota, v.ord, v.vis, v.agot, v.dest, v.foto from c, (values
  ('Alitas de pollo', 'Alitas de pollo rebozadas', 10000::numeric, '', 1, true, false, false, null::text),
  ('Bastones de muzarella', '', 20000, '', 2, true, false, false, null),
  ('Rabas', '', 25000, '', 3, true, false, false, null),
  ('Rebozados', '4 Bastones de muzzarella, papas, tiras de rebozados de carne y pollo, 2 empanadas y 2 vasos de vermut', 50000, 'Para 2 personas', 4, true, false, false, null)
) as v(name, descr, price, nota, ord, vis, agot, dest, foto);

-- 20. Menú infantil
with c as (
  insert into public.categories (id, name, description, sort_order, visible, image_url)
  values ('c19a7eff-a68b-4368-9750-4c1554f17883', 'Menú infantil', '', 20, true, 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/seccion-1789099891270.jpg') returning id
)
insert into public.products (category_id, name, description, price, price_note, sort_order, visible, sold_out, featured, image_url)
select c.id, v.name, v.descr, v.price, v.nota, v.ord, v.vis, v.agot, v.dest, v.foto from c, (values
  ('Infantil', '8 nuggets con papas fritas', 12000::numeric, '', 1, true, false, false, null::text)
) as v(name, descr, price, nota, ord, vis, agot, dest, foto);

-- 21. Tablas
with c as (
  insert into public.categories (id, name, description, sort_order, visible, image_url)
  values ('8c15a364-2626-4bac-bdd9-2a514bd6b9b4', 'Tablas', '', 21, true, 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/seccion-1789098602468.jpg') returning id
)
insert into public.products (category_id, name, description, price, price_note, sort_order, visible, sold_out, featured, image_url)
select c.id, v.name, v.descr, v.price, v.nota, v.ord, v.vis, v.agot, v.dest, v.foto from c, (values
  ('Picada', 'Tortilla de papas, salamin, queso en cubos y olivas', 25000::numeric, 'Para 2 personas', 1, true, false, false, null::text),
  ('Picada fiambre', 'Tres tipos de queso, jamón cocido, jamón crudo, mortadela, salamín, olivas verdes y negras.', 50000, '', 2, true, false, false, null),
  ('Tabla de mar', 'Rabas, cornalitos, 3 langostinos, tres brochet de camarones con panceta y papas fritas', 60000, 'Para 3 personas', 3, true, false, false, null),
  ('Tabla de rebozados', 'Rabas, bastones de muzza, nuggets de pollo, milanesa, suprema, alitas de pollo, olivas y pickles. Todo sobre un colchón de papas fritas', 70000, 'Comen 4. Pican 5', 4, true, false, false, null)
) as v(name, descr, price, nota, ord, vis, agot, dest, foto);

-- 22. Hamburguesas/Lomitos
with c as (
  insert into public.categories (id, name, description, sort_order, visible, image_url)
  values ('da84f5f6-cba4-4bcb-8537-4121d5554c31', 'Hamburguesas/Lomitos', '', 22, true, 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/seccion-1789098145586.jpg') returning id
)
insert into public.products (category_id, name, description, price, price_note, sort_order, visible, sold_out, featured, image_url)
select c.id, v.name, v.descr, v.price, v.nota, v.ord, v.vis, v.agot, v.dest, v.foto from c, (values
  ('Hamburguesa especial', 'Hamburguesa, jamón, queso, lechuga, tomate y huevo en pan de papas acompañado con papas', 15000::numeric, '', 1, true, false, false, null::text),
  ('La de la casa', 'Cebolla caramelizada, bacon en lonjas y cheddar, con papas de la casa', 20000, 'Opcional 2 hamburguesas', 2, true, false, false, null),
  ('La estrella de la noche', 'Donas glaseada, hamburguesas Xl, queso cheddar en feta,3 tiras bacon  y 8 churros de papas', 20000, 'Opcional 2 hamburguesas', 3, true, false, false, null),
  ('Lomito del garden', 'Pan de lomo, jamón, queso, lechuga, tomate, huevo y lomo tiernizado acompañado con churros de papas', 23000, '', 4, true, false, false, null)
) as v(name, descr, price, nota, ord, vis, agot, dest, foto);

-- 23. Pizzas
with c as (
  insert into public.categories (id, name, description, sort_order, visible, image_url)
  values ('e5424797-d38b-4dd2-880b-216fd5471cb1', 'Pizzas', '', 23, true, 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/seccion-1789098526514.jpg') returning id
)
insert into public.products (category_id, name, description, price, price_note, sort_order, visible, sold_out, featured, image_url)
select c.id, v.name, v.descr, v.price, v.nota, v.ord, v.vis, v.agot, v.dest, v.foto from c, (values
  ('Ananá', 'Tomate, muzzarella, ananá y azúcar rubia', 22000::numeric, 'Entera', 1, true, false, false, null::text),
  ('Ananá', 'Tomate, muzzarella, jamón, ananá y azúcar rubia', 15000, '½ pizza', 2, true, false, false, null),
  ('Cantimpalo', '', 22000, 'Entera', 3, true, false, false, null),
  ('Cantimpalo', '', 12000, '½ pizza', 4, true, false, false, null),
  ('Especial', '', 20000, 'Entera', 5, true, false, false, null),
  ('Especial', '', 11000, '½ pizza', 6, true, false, false, null),
  ('La bomba del garden', 'muzzarella, colchón de rúcula, peras, acompan̈ado con trozos de roquefort y detalles de nueces mariposas', 25000, 'Entera', 7, true, false, false, null),
  ('Mariscos', '', 35000, 'Entera', 8, true, false, false, null),
  ('Mariscos', '', 18000, '½ pizza', 9, true, false, false, null),
  ('Muzzarella', '', 15000, 'Entera', 10, true, false, false, null),
  ('Muzzarella', '', 9000, '½ pizza', 11, true, false, false, null),
  ('Napolitana', '', 20000, 'Entera', 12, true, false, false, null),
  ('Napolitana', '', 12000, '½ pizza', 13, true, false, false, null),
  ('La bomba del garden', 'muzzarella, colchón de rúcula, peras, acompan̈ado con trozos de roquefort y detalles de nueces mariposas', 15000, '1/2 pizza', 14, true, false, false, null)
) as v(name, descr, price, nota, ord, vis, agot, dest, foto);

-- 24. Bebidas sin alcohol
with c as (
  insert into public.categories (id, name, description, sort_order, visible, image_url)
  values ('8a651ff6-4dae-434f-9595-5c567828af7e', 'Bebidas sin alcohol', '', 24, true, 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/seccion-1789101655106.jpg') returning id
)
insert into public.products (category_id, name, description, price, price_note, sort_order, visible, sold_out, featured, image_url)
select c.id, v.name, v.descr, v.price, v.nota, v.ord, v.vis, v.agot, v.dest, v.foto from c, (values
  ('Agua sin y con gas', '', 3500::numeric, '', 1, true, false, false, null::text),
  ('Exprimido', 'Natural de naranja', 5000, '', 2, true, false, false, null),
  ('Gaseosas', '', 4000, '', 3, true, false, false, null),
  ('Jarra Frutal', 'Hielo, seven up, frutillas, limón, naranja, arándanos y hoja de menta', 18000, '', 4, true, false, false, null),
  ('Licuado con agua', 'frutilla, durazno', 4000, '', 5, true, false, false, null),
  ('Licuado con leche', 'Banana, frutilla, durazno', 6500, '', 6, true, false, false, null),
  ('Limonada', 'Jugo de limón, almíbar simple, soda, menta y jengibre', 4000, '', 7, true, false, false, null),
  ('Milkshake', 'helado ( americana chocolate )leche crema', 9000, '', 8, true, false, false, null),
  ('Limonada', 'Jugo de limón, almíbar simple, soda, jengibre y flores de jamaica', 12000, '1 Lt.', 9, true, false, false, null),
  ('Pomelada', 'Jugo de pomelo, almíbar simple, soda, menta y albahaca', 6000, '', 10, true, false, false, null),
  ('Pomelada', 'Jugo de pomelo, almíbar simple, soda, menta y albahaca', 12000, '1 Lt.', 11, true, false, false, null),
  ('Shootines', '', 6000, '', 12, true, false, false, null),
  ('Limonada Lavanda', 'jugo de limon exprimido syrus de lavanda agua de jamaica', 4500, '', 13, true, false, false, null)
) as v(name, descr, price, nota, ord, vis, agot, dest, foto);

-- 25. Cervezas
with c as (
  insert into public.categories (id, name, description, sort_order, visible, image_url)
  values ('fd8b5e28-1024-4e34-be6e-c50b4e7a0e15', 'Cervezas', '', 25, true, 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/seccion-1789100599914.jpg') returning id
)
insert into public.products (category_id, name, description, price, price_note, sort_order, visible, sold_out, featured, image_url)
select c.id, v.name, v.descr, v.price, v.nota, v.ord, v.vis, v.agot, v.dest, v.foto from c, (values
  ('Amstel 1 Lt.', '', 9000::numeric, '', 1, true, false, false, null::text),
  ('porroncito Heineken 0 330 cc', '', 6500, '', 2, true, false, false, null),
  ('Heineken 1 Lt.', '', 13000, '', 3, true, false, false, null),
  ('porroncito Heineken 330 cc', '', 6500, '', 4, true, false, false, null),
  ('Imperial Especiales 1 Lt.', '', 11000, '', 5, true, false, false, null),
  ('Imperial Golden 1 Lt.', '', 11000, '', 6, true, false, false, null),
  ('Porroncito 340 cc', '', 6500, '', 7, true, false, false, null),
  ('Imperial IPA 1 lt.', '', 12000, '', 8, true, false, false, null),
  ('Latas consultar stock', '', null, '', 9, true, false, false, null)
) as v(name, descr, price, nota, ord, vis, agot, dest, foto);

-- 26. Vinos
with c as (
  insert into public.categories (id, name, description, sort_order, visible, image_url)
  values ('2dc4e497-6de8-4a6a-b3e7-c4d724e66fd7', 'Vinos', '', 26, true, 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/seccion-1789100442658.jpg') returning id
)
insert into public.products (category_id, name, description, price, price_note, sort_order, visible, sold_out, featured, image_url)
select c.id, v.name, v.descr, v.price, v.nota, v.ord, v.vis, v.agot, v.dest, v.foto from c, (values
  ('Copa de vino', '', 7000::numeric, '', 1, true, false, false, null::text),
  ('Bournett Malbec Rose', '', 10000, '', 2, true, false, false, null),
  ('Partridge malbec', '', 10000, '', 3, true, false, false, null),
  ('Trumpeter malbec', '', 16000, '', 4, true, false, false, null),
  ('Santa Julia Chenin Blanco Dulce', '', 11000, '', 5, true, false, false, null)
) as v(name, descr, price, nota, ord, vis, agot, dest, foto);

-- 27. Jarras
with c as (
  insert into public.categories (id, name, description, sort_order, visible, image_url)
  values ('5b440d24-1c5c-42d3-bde5-b9114573d05d', 'Jarras', '', 27, true, 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/seccion-1789100379082.jpg') returning id
)
insert into public.products (category_id, name, description, price, price_note, sort_order, visible, sold_out, featured, image_url)
select c.id, v.name, v.descr, v.price, v.nota, v.ord, v.vis, v.agot, v.dest, v.foto from c, (values
  ('Lemon Champ', '', 28000::numeric, '', 1, true, false, false, null::text),
  ('TINTO DE VERANO', 'Vino de la casa, Sprite, frutas, exprimido y azúcar', 22000, '1 Lt. Para compartir', 2, true, false, false, null)
) as v(name, descr, price, nota, ord, vis, agot, dest, foto);

-- 28. Tragos
with c as (
  insert into public.categories (id, name, description, sort_order, visible, image_url)
  values ('6636147b-6d19-4bdc-ab54-730f983f3097', 'Tragos', '', 28, true, 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/seccion-1789099979196.jpg') returning id
)
insert into public.products (category_id, name, description, price, price_note, sort_order, visible, sold_out, featured, image_url)
select c.id, v.name, v.descr, v.price, v.nota, v.ord, v.vis, v.agot, v.dest, v.foto from c, (values
  ('Aperol Spritz', 'Aperol, champagne, soda y gajos de naranja', 8500::numeric, 'Vermut', 1, true, false, false, null::text),
  ('Caramel Ice', 'Helado de americano, caramel y Nutella', 8500, '', 2, true, false, false, null),
  ('Cynar Julep', 'Cynar, gaseosa pomelo, menta y azúcar', 8000, 'Vermut', 3, true, false, false, null),
  ('Daiquiri', 'Ron, frutas naturales, limón y azúcar', 8500, '', 4, true, false, false, null),
  ('Fernet Branca', 'Fernet Branca y Coca Cola', 8000, 'Vermut', 5, true, false, false, null),
  ('Ferroviario', 'Fernet, soda, Carpano Rosso', 8500, 'Vermut', 6, true, false, false, null),
  ('Gancia', 'Gancia y Sprite', 7500, 'Vermut', 7, true, false, false, null),
  ('Garibaldi', 'Campari y exprimido de naranja', 8000, 'Vermut', 8, true, false, false, null),
  ('Gin Citric', 'Gin, tónica y gajos de cítricos', 8000, '', 9, true, false, false, null),
  ('Gin Frutos Rojos', 'Gin, tónica, frutos rojos y flor de Jamaica', 8500, '', 10, true, false, false, null),
  ('Gin Tonic', 'Gin, tónica y gajos de limón', 8000, '', 11, true, false, false, null),
  ('Lemon Champ', '', 8500, '', 12, true, false, false, null),
  ('Negroni', 'Cinzano Rosso, gin y Campari', 8500, 'Vermut', 13, true, false, false, null),
  ('Rosarino', 'Amargo Obrero y gaseosa pomelo', 7500, 'Vermut', 14, true, false, false, null)
) as v(name, descr, price, nota, ord, vis, agot, dest, foto);

-- 29. Espumantes
with c as (
  insert into public.categories (id, name, description, sort_order, visible, image_url)
  values ('58a7fd69-3ea1-4f70-8630-494481d02902', 'Espumantes', '', 29, true, 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/seccion-1789102136911.jpg') returning id
)
insert into public.products (category_id, name, description, price, price_note, sort_order, visible, sold_out, featured, image_url)
select c.id, v.name, v.descr, v.price, v.nota, v.ord, v.vis, v.agot, v.dest, v.foto from c, (values
  ('Sidra 1888', '', 18000::numeric, '', 1, true, false, true, null::text),
  ('dada 7 espumante dulce', '', 20000, '', 2, true, false, true, null),
  ('Salentein', '', 22000, '', 3, true, false, false, null)
) as v(name, descr, price, nota, ord, vis, agot, dest, foto);

-- 30. Whiskys
with c as (
  insert into public.categories (id, name, description, sort_order, visible, image_url)
  values ('080b2727-2c7f-407c-afeb-923ae8c745bf', 'Whiskys', '', 30, true, 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/seccion-1789100182078.jpg') returning id
)
insert into public.products (category_id, name, description, price, price_note, sort_order, visible, sold_out, featured, image_url)
select c.id, v.name, v.descr, v.price, v.nota, v.ord, v.vis, v.agot, v.dest, v.foto from c, (values
  ('Jameson', '', 9000::numeric, '', 2, true, false, true, null::text),
  ('Johnnie Walker Red Label', '', 8000, '', 3, true, false, false, null)
) as v(name, descr, price, nota, ord, vis, agot, dest, foto);

-- nombre, colores, logo, fondo, horarios y contactos
update public.settings set
  bar_name = 'Dairus Rosario',
  tagline = 'Viví la experiencia',
  logo_url = 'https://kkvtsodkmkxxmklsdlru.supabase.co/storage/v1/object/public/carta/logo-1789441648989.jpg',
  bg_url = null,
  bg_dim = 0.5,
  accent = '#2ab49c',
  font = 'serif',
  currency_symbol = '$',
  footer_text = 'Abierto de lunes a viernes, de 7 a 20 hs. Fines de semana y feriados, de 8 a 13 y de 16 a 20 hs.',
  theme = 'claro',
  sec_alpha = 0.5,
  whatsapp = '+54 9 341 339-0659',
  instagram = 'dairus.rosario',
  facebook = 'dairus.rosario',
  direccion = 'Rueda 1040, Rosario',
  mapa_url = 'https://www.google.com/maps/place/Rueda+1040,+S2001+Rosario,+Santa+Fe/@-32.9710023,-60.6434725,17z/data=!3m1!4b1!4m6!3m5!1s0x95b7aba43140ed11:0x716be98d501ce6b5!8m2!3d-32.9710023!4d-60.6434725!16s%2Fg%2F11k4hk0y2v',
  dos_cartas = true,
  dia_nombre = 'Dairus',
  dia_bajada = 'Día',
  noche_nombre = 'Secret Garden',
  noche_bajada = 'Noche',
  reservas_activas = true,
  reservas_max = 50,
  reservas_anticipacion = 12,
  reservas_sectores = '[object Object],[object Object]',
  reservas_turnos = '[object Object]',
  reservas_bloqueadas = '',
  reservas_texto = '',
  reservas_whatsapp = '+54 9 341 339-0659'
where id = 1;

-- en qué opción aparece cada sección (sin fila = en todas)
insert into public.categoria_opcion (category_id, opcion_id, sort_order) values
  ('cf82aa5a-0866-470b-9471-f0ca6bdbd61b', '6da8601a-aea1-4350-8fd0-fd59fa55cfd3', 1),
  ('4d364f60-c0ab-467e-ba40-0c5358c4b3b9', '6da8601a-aea1-4350-8fd0-fd59fa55cfd3', 2),
  ('c19a7eff-a68b-4368-9750-4c1554f17883', '6da8601a-aea1-4350-8fd0-fd59fa55cfd3', 3),
  ('8c15a364-2626-4bac-bdd9-2a514bd6b9b4', '6da8601a-aea1-4350-8fd0-fd59fa55cfd3', 4),
  ('da84f5f6-cba4-4bcb-8537-4121d5554c31', '6da8601a-aea1-4350-8fd0-fd59fa55cfd3', 5),
  ('e5424797-d38b-4dd2-880b-216fd5471cb1', '6da8601a-aea1-4350-8fd0-fd59fa55cfd3', 6),
  ('8a651ff6-4dae-434f-9595-5c567828af7e', '6da8601a-aea1-4350-8fd0-fd59fa55cfd3', 7),
  ('fd8b5e28-1024-4e34-be6e-c50b4e7a0e15', '6da8601a-aea1-4350-8fd0-fd59fa55cfd3', 8),
  ('2dc4e497-6de8-4a6a-b3e7-c4d724e66fd7', '6da8601a-aea1-4350-8fd0-fd59fa55cfd3', 9),
  ('5b440d24-1c5c-42d3-bde5-b9114573d05d', '6da8601a-aea1-4350-8fd0-fd59fa55cfd3', 10),
  ('6636147b-6d19-4bdc-ab54-730f983f3097', '6da8601a-aea1-4350-8fd0-fd59fa55cfd3', 11),
  ('58a7fd69-3ea1-4f70-8630-494481d02902', '6da8601a-aea1-4350-8fd0-fd59fa55cfd3', 12),
  ('080b2727-2c7f-407c-afeb-923ae8c745bf', '6da8601a-aea1-4350-8fd0-fd59fa55cfd3', 13),
  ('29d30163-4fe3-4856-b798-fb0e57f9e093', 'acb016e5-3f84-428f-ac42-b11ba407784d', 1),
  ('c01ec70b-0a5a-4dde-a321-b4912f4a6479', 'acb016e5-3f84-428f-ac42-b11ba407784d', 2),
  ('06ed7588-d422-4288-be2d-f4c845646ef2', 'acb016e5-3f84-428f-ac42-b11ba407784d', 3),
  ('186d1490-e55a-4338-a8ab-66620480c11d', 'acb016e5-3f84-428f-ac42-b11ba407784d', 4),
  ('9fdb560f-0aae-4c4b-926c-651869760fdd', 'acb016e5-3f84-428f-ac42-b11ba407784d', 5),
  ('05ba652f-29c1-4011-94af-cf9929acde49', 'acb016e5-3f84-428f-ac42-b11ba407784d', 6),
  ('6328258a-f7dc-4635-9af2-fa4094de1137', 'acb016e5-3f84-428f-ac42-b11ba407784d', 7),
  ('c05c378a-0482-4589-91c4-681182d9567f', 'acb016e5-3f84-428f-ac42-b11ba407784d', 8),
  ('46eccbb1-43e0-4bfe-bb37-d8b13dcb758d', 'acb016e5-3f84-428f-ac42-b11ba407784d', 9),
  ('c0440f1a-41e9-4d47-879f-9956e33d0f17', 'acb016e5-3f84-428f-ac42-b11ba407784d', 10),
  ('53b88b24-25ad-49cd-a65e-b9834884825b', 'acb016e5-3f84-428f-ac42-b11ba407784d', 11),
  ('90001afc-6cc4-461a-91b0-f181771371cc', 'acb016e5-3f84-428f-ac42-b11ba407784d', 12),
  ('142d5a9c-95fc-4d09-9c57-3f0f828dac17', 'acb016e5-3f84-428f-ac42-b11ba407784d', 13),
  ('aabd9d8f-68d0-46df-8479-67bf8b44ac07', 'acb016e5-3f84-428f-ac42-b11ba407784d', 14),
  ('526cdf35-e291-4f78-9b4f-bdf2d687b345', 'acb016e5-3f84-428f-ac42-b11ba407784d', 15),
  ('bbc8e402-33e7-4fc9-b224-ce08f961f65e', 'acb016e5-3f84-428f-ac42-b11ba407784d', 16),
  ('7ff8d9f1-20ee-4059-9608-70a27f9c813c', 'acb016e5-3f84-428f-ac42-b11ba407784d', 17),
  ('8a651ff6-4dae-434f-9595-5c567828af7e', 'acb016e5-3f84-428f-ac42-b11ba407784d', 18);

commit;
