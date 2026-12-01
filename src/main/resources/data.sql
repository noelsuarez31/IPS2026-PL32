
delete from Entrada;
delete from Venta;
delete from Partido;
delete from Butaca;
delete from HorarioPeriodico;
delete from HorarioEspecifico;
delete from FranjaAperturaTienda;
delete from HorarioAperturaTienda;

delete from EmpleadoDeportivo;
delete from Miembro;
delete from EmpleadoNoDeportivo;
delete from BaseEmpleado;
delete from Equipo;
delete from CategoriaEquipo;
delete from Entrenamiento;
delete from FranjaHoraria;
delete from Entrevista;
delete from Producto;
delete from LineaVenta;

delete from Reserva;
delete from Usuario;
delete from Instalacion;

delete from Abono;
delete from Abonado;
delete from PrecioSeccion;
delete from TareaMantenimientoJardinero;
delete from TareaMantenimiento;
delete from Accion;
delete from CampanaAccionista;
delete from Campana;
delete from Accionista;

delete from Noticia;
delete from ImagenNoticia;

delete from EvolucionLesion;
delete from Lesion;
delete from AlertaGerente;
delete from ElementoInvalidadoAsuntoPropio;
delete from AsuntoPropioEmpleado;
delete from ElementoInvalidadoVacacion;
delete from VacacionEmpleado;

--------------------------------------------------------------------------------
-- 2. PRODUCTOS Y BUTACAS
--------------------------------------------------------------------------------
INSERT INTO "Producto" ("nombre", "tipo", "precio") VALUES 
('Sudadera', 'ParteArriba', 65.00),
('Camiseta local', 'ParteArriba', 35.00),
('Pantalon', 'ParteAbajo', 35.00),
('Taza', 'Accesorios', 12.00),
('Gorra', 'Accesorios', 16.00),
('Mochila', 'Accesorios', 19.00),
('Bufanda', 'Accesorios', 15.00),
('Pantalon de chandal', 'ParteAbajo',38.00),
('Camiseta visitante', 'ParteArriba', 35.00);

with recursive tri(c) as (values ('A'),('B'),('C'),('D')), sec(c) as (values ('A'),('B'),('C'),('D'),('E'),('F')), num(x) as (select 1 union all select x + 1 from num where x < 15) insert into Butaca (tribuna, seccion, fila, asiento) select tri.c, sec.c, f.x, a.x from tri, sec, num f, num a where f.x <= 10 order by tri.c, sec.c, f.x, a.x;

--------------------------------------------------------------------------------
-- 3. VENTAS Y ENTRADAS
--------------------------------------------------------------------------------
INSERT INTO "venta" VALUES (1,'2026-10-05','Entradas partido 1','ENTRADAS',120.0);
INSERT INTO "venta" VALUES (2,'2026-10-05','Entradas partido 1','ENTRADAS',90.0);
INSERT INTO "venta" VALUES (3,'2026-10-06','Entradas partido 1','ENTRADAS',450.0);
INSERT INTO "venta" VALUES (4,'2026-10-06','Entradas partido 1','ENTRADAS',60.0);
INSERT INTO "venta" VALUES (5,'2026-10-07','Entradas partido 1','ENTRADAS',120.0);
INSERT INTO "venta" VALUES (6,'2026-10-07','Entradas partido 1','ENTRADAS',60.0);
INSERT INTO "venta" VALUES (7,'2026-10-08','Entradas partido 1','ENTRADAS',180.0);
INSERT INTO "venta" VALUES (8,'2026-10-08','Entradas partido 1','ENTRADAS',300.0);
INSERT INTO "venta" VALUES (9,'2026-10-08','Entradas partido 1','ENTRADAS',300.0);
INSERT INTO "venta" VALUES (10,'2026-10-20','Entradas partido 2','ENTRADAS',150.0);
INSERT INTO "venta" VALUES (11,'2026-10-21','Entradas partido 2','ENTRADAS',90.0);
INSERT INTO "venta" VALUES (12,'2026-10-22','Camiseta y bufanda','MERCHANDISING',55.0);
INSERT INTO "venta" VALUES (13,'2026-10-03','ENTRADAS PARA EL PARTIDO 1','ENTRADAS',180.0);
INSERT INTO "venta" VALUES (14,'2026-10-03','ENTRADAS PARA EL PARTIDO 1','ENTRADAS',450.0);
INSERT INTO "venta" VALUES (15,'2026-10-03','ENTRADAS PARA EL PARTIDO 1','ENTRADAS',30.0);
INSERT INTO "venta" VALUES (16,'2026-10-03','ENTRADAS PARA EL PARTIDO 1','ENTRADAS',30.0);
INSERT INTO "venta" VALUES (17,'2026-10-04','ENTRADAS PARA EL PARTIDO 1','ENTRADAS',30.0);
INSERT INTO "venta" VALUES (18,'2026-10-04','ENTRADAS PARA EL PARTIDO 1','ENTRADAS',30.0);
INSERT INTO "venta" VALUES (19,'2026-10-04','ENTRADAS PARA EL PARTIDO 1','ENTRADAS',30.0);
INSERT INTO "venta" VALUES (20,'2026-10-04','ENTRADAS PARA EL PARTIDO 1','ENTRADAS',60.0);
INSERT INTO "venta" VALUES (21,'2026-10-04','ENTRADAS PARA EL PARTIDO 1','ENTRADAS',30.0);
INSERT INTO "venta" VALUES (22,'2026-10-04','ENTRADAS PARA EL PARTIDO 1','ENTRADAS',30.0);
INSERT INTO "venta" VALUES (23,'2026-10-04','ENTRADAS PARA EL PARTIDO 1','ENTRADAS',30.0);
INSERT INTO "venta" VALUES (24,'2026-10-04','ENTRADAS PARA EL PARTIDO 1','ENTRADAS',30.0);
INSERT INTO "venta" VALUES (25,'2026-10-04','ENTRADAS PARA EL PARTIDO 1','ENTRADAS',30.0);
INSERT INTO "venta" VALUES (26,'2026-10-04','ENTRADAS PARA EL PARTIDO 1','ENTRADAS',30.0);
INSERT INTO "venta" VALUES (27,'2026-10-06','ENTRADAS PARA EL PARTIDO 1','ENTRADAS',120.0);
INSERT INTO "venta" VALUES (28,'2026-10-09 10:15','Abono de temporada','ABONOS',350.0);
INSERT INTO "venta" VALUES (29,'2026-10-12 16:40','Campaña de accionistas','CAMPANAS_ACCIONISTAS',1200.0);
INSERT INTO "venta" VALUES (30,'2026-10-23 17:45','Venta Merchandising','MERCHANDISING',97.0);

INSERT INTO "LineaVenta" ("id_venta", "id_producto", "unidades", "precio_unitario") VALUES
(12, (SELECT id_producto FROM Producto WHERE nombre='Camiseta local'), 1, 35.0),
(12, (SELECT id_producto FROM Producto WHERE nombre='Pantalon'), 1, 35.0),
(12, (SELECT id_producto FROM Producto WHERE nombre='Taza'), 1, 12.0),
(30, (SELECT id_producto FROM Producto WHERE nombre='Sudadera'), 1, 65.0),
(30, (SELECT id_producto FROM Producto WHERE nombre='Gorra'), 2, 16.0);

INSERT INTO "venta" VALUES (35,'2026-10-28','ENTRADAS PARA EL PARTIDO 4','ENTRADAS',80.0);
INSERT INTO "venta" VALUES (36,'2026-10-29','ENTRADAS PARA EL PARTIDO 4','ENTRADAS',140.0);
INSERT INTO "venta" VALUES (37,'2026-10-29','ENTRADAS PARA EL PARTIDO 5','ENTRADAS',135.0);
INSERT INTO "venta" VALUES (38,'2026-10-30','ENTRADAS PARA EL PARTIDO 5','ENTRADAS',70.0);
INSERT INTO "venta" VALUES (39,'2026-10-30','ENTRADAS PARA EL PARTIDO 6','ENTRADAS',80.0);

INSERT INTO "entrada" VALUES (1,1,1,1,30.0), (2,1,1,2,30.0), (3,1,1,3,30.0), (4,1,1,4,30.0), (5,1,2,9,30.0), (6,1,2,10,30.0), (7,1,2,11,30.0), (8,1,3,16,30.0), (9,1,3,17,30.0), (10,1,3,18,30.0), (11,1,3,19,30.0), (12,1,3,20,30.0), (13,1,3,21,30.0), (14,1,3,22,30.0), (15,1,3,23,30.0), (16,1,3,24,30.0), (17,1,3,25,30.0), (18,1,3,26,30.0), (19,1,3,27,30.0), (20,1,3,28,30.0), (21,1,3,29,30.0), (22,1,3,30,30.0), (23,1,4,33,30.0), (24,1,4,34,30.0), (25,1,5,5,30.0), (26,1,5,6,30.0), (27,1,5,7,30.0), (28,1,5,8,30.0), (29,1,6,31,30.0), (30,1,6,32,30.0), (31,1,7,35,30.0), (32,1,7,36,30.0), (33,1,7,37,30.0), (34,1,7,38,30.0), (35,1,7,39,30.0), (36,1,7,40,30.0), (37,1,8,155,30.0), (38,1,8,170,30.0), (39,1,8,185,30.0), (40,1,8,200,30.0), (41,1,8,215,30.0), (42,1,8,230,30.0), (43,1,8,245,30.0), (44,1,8,260,30.0), (45,1,8,275,30.0), (46,1,8,290,30.0), (47,1,9,160,30.0), (48,1,9,175,30.0), (49,1,9,190,30.0), (50,1,9,205,30.0), (51,1,9,220,30.0), (52,1,9,235,30.0), (53,1,9,250,30.0), (54,1,9,265,30.0), (55,1,9,280,30.0), (56,1,9,295,30.0), (57,2,10,1,30.0), (58,2,10,2,30.0), (59,2,10,3,30.0), (60,2,10,4,30.0), (61,2,10,5,30.0), (62,2,11,23,30.0), (63,2,11,24,30.0), (64,2,11,25,30.0), (65,1,13,65,30.0), (66,1,13,66,30.0), (67,1,13,67,30.0), (68,1,13,68,30.0), (69,1,13,69,30.0), (70,1,13,70,30.0), (71,1,14,121,30.0), (72,1,14,122,30.0), (73,1,14,123,30.0), (74,1,14,124,30.0), (75,1,14,125,30.0), (76,1,14,126,30.0), (77,1,14,127,30.0), (78,1,14,128,30.0), (79,1,14,129,30.0), (80,1,14,130,30.0), (81,1,14,131,30.0), (82,1,14,132,30.0), (83,1,14,133,30.0), (84,1,14,134,30.0), (85,1,14,135,30.0), (86,1,15,95,30.0), (87,1,16,102,30.0), (88,1,17,101,30.0), (89,1,18,90,30.0), (90,1,19,71,30.0), (91,1,20,97,30.0), (92,1,20,98,30.0), (93,1,21,139,30.0), (94,1,22,118,30.0), (95,1,23,117,30.0), (96,1,24,119,30.0), (97,1,25,53,30.0), (98,1,26,112,30.0), (99,1,27,80,30.0), (100,1,27,81,30.0), (101,1,27,82,30.0), (102,1,27,83,30.0), (103,4,35,35,40.0), (104,4,35,36,40.0), (105,4,36,166,35.0), (106,4,36,167,35.0), (107,4,36,168,35.0), (108,4,36,169,35.0), (109,5,37,3,45.0), (110,5,37,4,45.0), (111,5,37,5,45.0), (112,5,38,307,35.0), (113,5,38,308,35.0), (114,6,39,22,40.0), (115,6,39,23,40.0);

--------------------------------------------------------------------------------
-- 4. CATEGORÍAS Y EQUIPOS
--------------------------------------------------------------------------------
INSERT INTO "CategoriaEquipo" ("nombre", "edad_minima", "edad_maxima", "tipo_equipo") VALUES 
('Primer equipo', 19, 40, 'Profesional'),
('Filial', 19, 40, 'Profesional'),
('Regional', 19, 40, 'En formacion'),
('Juvenil', 16, 18, 'En formacion'),
('Cadete', 14, 15, 'En formacion'),
('Infantil', 12, 13, 'En formacion'),
('Alevin', 10, 11, 'En formacion'),
('Benjamin', 8, 9, 'En formacion'),
('Prebenjamin', 6, 7, 'En formacion');

INSERT INTO "Equipo" ("id_equipo", "nombre", "es_propio", "tipo_equipo", "id_categoria") VALUES 
(1, 'Real Oviedo A', 1, 'Primer equipo', 1),
(2, 'Real Oviedo B', 1, 'Filial', 2);

insert into Equipo (nombre, es_propio, tipo_equipo, id_categoria) values ('Real Oviedo', 1, 'Profesional', (select id_categoria from CategoriaEquipo where nombre = 'Primer equipo'));
insert into Equipo (nombre, es_propio, tipo_equipo, id_categoria) values ('Real Oviedo C', 1, 'Profesional', (select id_categoria from CategoriaEquipo where nombre = 'Primer equipo'));
insert into Equipo (nombre, es_propio, tipo_equipo, id_categoria) values ('Sporting', 0, 'Profesional', (select id_categoria from CategoriaEquipo where nombre = 'Primer equipo'));
insert into Equipo (nombre, es_propio, tipo_equipo, id_categoria) values ('Racing', 0, 'Profesional', (select id_categoria from CategoriaEquipo where nombre = 'Primer equipo'));
insert into Equipo (nombre, es_propio, tipo_equipo, id_categoria) values ('Levante', 0, 'Profesional', (select id_categoria from CategoriaEquipo where nombre = 'Primer equipo'));
insert into Equipo (nombre, es_propio, tipo_equipo, id_categoria) values ('Alavés', 0, 'Profesional', (select id_categoria from CategoriaEquipo where nombre = 'Primer equipo'));

--------------------------------------------------------------------------------
-- 5. MIEMBROS (Credenciales Argon2id)
--------------------------------------------------------------------------------
INSERT INTO "Miembro" ("dni", "nombre_usuario", "contrasena") VALUES 
('11111111A', 'borja.baston', '$argon2id$v=19$m=65536,t=3,p=4$w0WzrcPszGiSZVKMkOc/7g$VVcgYsDNypRyIaqK1fLkgWguytFoPU2cS/nT7bmVQWc'),
('22222222B', 'jimmy.suarez', '$argon2id$v=19$m=65536,t=3,p=4$ILq9wU+QOMXuKef8dyiasg$ONTVvI/v5xMekwmO+Pd4VxMb8u1E4tiJ8fwPu6dNUMg'),
('33333333C', 'javier.calleja', '$argon2id$v=19$m=65536,t=3,p=4$l4+uPq0StJiyK1kN5NwHug$mbDsMnL35IxPKK0xDeQIRvx97+Bi8DdJotCH7djWxRU'),
('44444444D', 'nacho.gonzalez', '$argon2id$v=19$m=65536,t=3,p=4$JknyKtCtfZFqpoUSkUfHWg$x4HkT+pbjUyJU7BHFcE6kxOxR+LEg+Oh8uiCISjeCkE'),
('55555555E', 'sergio.tella', '$argon2id$v=19$m=65536,t=3,p=4$JNI8T9MAfrbQxN0t6vx4FA$hLyo2G5V0n05Twlw5pssG6KChg9lCjjnwv8Akbtm2As'),
('66666666F', 'daniel.tellado', '$argon2id$v=19$m=65536,t=3,p=4$1PwrRUCjY7+AHY63eWa36A$9M7yR35Yw09EE/PJCSZvj+XbzMPP82F/A6lD67QhAds'),
('77777777G', 'lucas.vazquez', '$argon2id$v=19$m=65536,t=3,p=4$kYnmujn2CxhVtL4uxMoW/w$qkvG3vACbVDPviO4NbC3aG+fx4k8gCbom9K5Z3kaA7g'),
('88888888H', 'mateo.alonso', '$argon2id$v=19$m=65536,t=3,p=4$nB8frWBfR5xQY6VaPy3jpg$6dY2GwSFRgzbw2b2OdnO4i08MxB6UTFNJnxdQ0zYdYA'),
('99999999I', 'alejandro.perez', '$argon2id$v=19$m=65536,t=3,p=4$CDvdEHGSD3X/fi8Kt2kD1g$4Gc9B6XuHf+EHsYOzpRq0eLqwel7/gSESHFPk9dcgEM'),
('12345678J', 'david.villa', '$argon2id$v=19$m=65536,t=3,p=4$g6iYttmBU+j1SEhmEErKTw$A4YWFhjX7BBwWW9lxol0lr+qWtWFNiAfpXfOBZa8mGE'),
('87654321K', 'santi.cazorla', '$argon2id$v=19$m=65536,t=3,p=4$FrFujF6utWY9Nl95iJbmPQ$BpYnx8n9EXqI3BbU1mAvZLDBns4OS60cXuJ0mUlOkoU'),
('11223344L', 'diego.marino', '$argon2id$v=19$m=65536,t=3,p=4$cJiBz0wOpRH7+cBmfQ/b4Q$EhzJKGqla77RACvY1s4RrFvloxg8926bgJ7/1PYXVlg'),
('55667788M', 'manu.garcia', '$argon2id$v=19$m=65536,t=3,p=4$Wh0Z0Okd40anrDnwkxrGlg$+TKPj2Io4hOFgmc12ICzG+cJq68cI+sQVXlt8Yxmuxo'),
('99887766N', 'pelayo.fernandez', '$argon2id$v=19$m=65536,t=3,p=4$2+mwfgMONvSm96g75GJC3Q$UqmR+yIsxmJZI8vWlPfJv20aAiKwGJk2PArZ10thdd0'),
('33445566O', 'pablo.alvarez', '$argon2id$v=19$m=65536,t=3,p=4$EwGl+9kT2rzuUvRQvXv7TQ$62xnDoZGy0yNlBLLrz7UE4T5n4n6xoZakYICzv/8410'),
('77889900P', 'gaspar.campos', '$argon2id$v=19$m=65536,t=3,p=4$dNguZkISpZkOrjhn2R70tw$TWojOd58gOSlYwGMl3zD9VFD117BILe8IU74AVK9QpI'),
('10101010X', 'luis.garcia', '$argon2id$v=19$m=65536,t=3,p=4$CqP98qjMQzN125yII6t1Sg$6qabtcRpYhh99euYatGjlGgeaYplYLh9av4A6V1OknI'),
('20202020Y', 'roberto.martinez', '$argon2id$v=19$m=65536,t=3,p=4$Lsk/5nxXY4CFABG57Gqpgw$v+ZXV7iEnkHt+Kz5etuiMBVuL9bGEPtj4SQerPz6bKU'),
('30303030Z', 'alberto.lopez', '$argon2id$v=19$m=65536,t=3,p=4$DTPz5FdZq3GKjHQKnwL/IQ$bWvj3lI8+03BAjvslmIuXNAznxBRJ5VT58sC2lh35JQ'),
('40404040W', 'carlos.sanchez', '$argon2id$v=19$m=65536,t=3,p=4$7NDCTeLp7ac1Sc7cpCVCxg$3K992W0wh5ZE6KBNYdDLNsTxcaWb5+Ajo5U49+VL+Es'),
('50505050A', 'mario.suarez', '$argon2id$v=19$m=65536,t=3,p=4$LMcofO2fPz/FIp2ggxNWaA$JDXzIR4sMgdLwSQ5P2heoWpRm6Dlva0zl1MRsEq8n+Q'),
('50505050B', 'jorge.resurreccion', '$argon2id$v=19$m=65536,t=3,p=4$gqLsFf4hOIajOXuv4GnNyA$f58rcMZ8kUlS6b1wpI7NuoKCbhKJR2ikd6pezwokZvM'),
('50505050C', 'ruben.pardo', '$argon2id$v=19$m=65536,t=3,p=4$Cw0Bi8TkL4ooWJaBK5RZZQ$TadYztpu/ZlkZ9iCJdmxCMCD26FmHgEyFn6hpKgz1sg'),
('50505050D', 'borja.sainz', '$argon2id$v=19$m=65536,t=3,p=4$t+5GqBcOiOmmrihYGSabcA$vMzuTJrm0gENzfnRqUDahOEtEd6MYIZr+WsuXmbTbzs'),
('50505050E', 'abel.bretones', '$argon2id$v=19$m=65536,t=3,p=4$0EcgBCMNOZloyQC7DIqC6Q$p/2e3reNeL8fzxr37m/koh8QpbR6M1hIoH+vjqXMjSI'),
('50505050F', 'quentin.braat', '$argon2id$v=19$m=65536,t=3,p=4$EYt/26dH4u6b5fVAzx4yhg$nsOuq7sfRzq63n+qMQisuStvW+Ke8S3+khlKnlumbak'),
('50505050G', 'dani.calvo', '$argon2id$v=19$m=65536,t=3,p=4$bteOOuOHEhur76DJX+O2xQ$NeJnboOOvjAsJJHgeDalxzmx4DTAHSQusSe6D55Pk/8'),
('60606060A', 'jon.bautista', '$argon2id$v=19$m=65536,t=3,p=4$/UniJz9srnmz6RXunqSX9g$Ul9oxsc3pXLyBbm4c7oPv0Fn2nYZnlNLoKKdI4hTji8'),
('60606060B', 'victor.campuzano', '$argon2id$v=19$m=65536,t=3,p=4$F5WvegO9qw765WbI2ydScQ$kh5XtCDeG4gBJm7y7PBn8g+VTWCgywfdVzhNY9L9E8Q'),
('60606060C', 'luka.romero', '$argon2id$v=19$m=65536,t=3,p=4$MstsLfPwd6ngbRt2nuMHDw$WE/tDDCDmicYefQX3nmeBjRm9wYv57nKSQ/5C+2yd1U'),
('60606060D', 'paulino.delafuente', '$argon2id$v=19$m=65536,t=3,p=4$Trce1VthDie01wZAHZwwcQ$KSwZZPLc1/1hrLIolixGPiweBZMCw/CtaroS9oa1sS0'),
('60606060E', 'jimmy.g', '$argon2id$v=19$m=65536,t=3,p=4$dHfWg3LhF49SF0sH2OL1fw$dn+Fos8YbzoAhZrKfH0lm9p08JA12m7rLURoMdQl4e4'),
('60606060F', 'lucas.ahijado', '$argon2id$v=19$m=65536,t=3,p=4$vqZn1eY/3sFIPq40zoS7Bw$9S/c0f0sAq+mohGv+BBRBf8nUh9TBfhJYfcCxum4JFc'),
('60606060G', 'oier.luengo', '$argon2id$v=19$m=65536,t=3,p=4$y+Qxzq9l9AhJvq+sGtKwgw$4jhmbUGIR9o3lGMfbqVEYmJXlMyRNpvmRcejhe+FXH4'),
('70707070A', 'gerente', '$argon2id$v=19$m=65536,t=3,p=4$emgt/kv4dXK3uSBTYmdODQ$xeFzN6JXxA7gviT5NoX9/iPrIRqqoU/udlop6ckGCxw'),
('70707070B', 'maria.lopez', '$argon2id$v=19$m=65536,t=3,p=4$AyMhXYggSUXk5g/t0C+PWg$u/UToWvfPPiqeEsCUK7D8+Yi85amKRK9ZwczfRJERZU'),
('70707070C', 'roberto.martinez.70707070c', '$argon2id$v=19$m=65536,t=3,p=4$ntitjOH1pttHM0i+KISQgQ$fazb9Gdfw4/je+JsRDccDzfj49fdLRsN9vJKdb70jxk'),
('70707070D', 'laura.sanchez', '$argon2id$v=19$m=65536,t=3,p=4$KqiUl9PhwHw7P/Pp33KrHw$2aLJBrQvvV7lRL2ecHDSePYmkBMGVJXsa5fxVBzyRXg'),
('70707070E', 'javier.fernandez', '$argon2id$v=19$m=65536,t=3,p=4$InyJ6rUDOyCnh86QG2D3yw$cUYRzBlUlBLvJesfdev2mV2yisM3q3A/LmKDM3QuXC4'),
('70707070F', 'elena.perez', '$argon2id$v=19$m=65536,t=3,p=4$Ooe2QMK7fa/N6IyTVkWiQQ$J3bDuhkEoIA5y0+9ernEtXse8obqIY2J3UHP8/FQNoA'),
('70707070G', 'david.gomez', '$argon2id$v=19$m=65536,t=3,p=4$4jY9IgBdr/49I/pEovK8YQ$j4h6l5OkO+bmz4iTvoaXNn8peyEPRvnA2Yfx7ko6epA'),
('70707070H', 'ana.ruiz', '$argon2id$v=19$m=65536,t=3,p=4$fyxr8XsfcJNrfHVuJqC5Yg$uCXIHrfmc8WWXrKOwQp0+GI/lglGY2Y/MtZwJeAFPWg'),
('70707070I', 'miguel.torres', '$argon2id$v=19$m=65536,t=3,p=4$+SmiDCfCc8GTQ+ERmfvohg$1t1SIGnGE+VH7+h/qfk74dNy2R9d3N2QVwiSqSJjPG8'),
('70707070J', 'sofia.diaz', '$argon2id$v=19$m=65536,t=3,p=4$HvAr0XW3iQCp04ovmgMJNw$84CRS4gh6JEOa+Hkes87iGGB78w91AA+RpWTH7UH45A'),
('70707070K', 'marcos.vega', '$argon2id$v=19$m=65536,t=3,p=4$38pIxoRV+QdgDqYXnHPyvg$8O9RKaT/t7giLygicHviMC57lvyK2j2Ekn/NbIcLqm0'),
('70707070L', 'lucia.molina', '$argon2id$v=19$m=65536,t=3,p=4$FLQU80UUvRItitBWy3Tx2w$gPQBjaUgPNC9NYZAXltWQp/JRfDyYhhiUYl7Nggt+u4'),
('70707070M', 'raul.ortega', '$argon2id$v=19$m=65536,t=3,p=4$KqiUl9PhwHw7P/Pp33KrHw$2aLJBrQvvV7lRL2ecHDSePYmkBMGVJXsa5fxVBzyRXg'),
-- Juveniles
('81000001A', 'hugo.alvarez', '$argon2id$v=19$m=65536,t=3,p=4$IN6fA2iFYdIskUpQcJf6Jg$V08bYVZHwq5ljar/cL+jK0g+vnvF4t0IWXTTyFhseoQ'),
('81000002B', 'marcos.fernandez', '$argon2id$v=19$m=65536,t=3,p=4$LuHmVpmURLJql8gj1PGZAQ$6UB2J/Roh0v/vvJmEYecy0Iy2poCnOjqurPEyI8mw0A'),
('81000003C', 'adrian.gomez', '$argon2id$v=19$m=65536,t=3,p=4$yvfLmn4eDdluHQP2wEjioA$ba7WM5JAcBNQNfE5aRiTnY8JGQwmYzsDhaQs353Crrk'),
('81000004D', 'iker.lopez', '$argon2id$v=19$m=65536,t=3,p=4$RdMD7rEqjEz7+/AtqPNrcA$jeDou14H5dKsjOVcisAzHF1MFbHaSMK5/+6GhY75iao'),
('81000005E', 'rodrigo.martin', '$argon2id$v=19$m=65536,t=3,p=4$X7XSabtZSyZnZ7n9MpVJ9g$OMd+cw9zgYQ8K9f8FAJ81IW9KtZVNdCtsNQ5+pQOYnM'),
('81000006F', 'alvaro.garcia', '$argon2id$v=19$m=65536,t=3,p=4$LTuQTaT89cY7oJH4KWG/WA$OFQ6KJAgduHEMPsNq5Ju7J3yPTVp1wQw/PibnnfIJAI'),
('81000007G', 'nicolas.diaz', '$argon2id$v=19$m=65536,t=3,p=4$y+GYtVm5nDOHJJ4BShsPyw$gUYShUHnOpTmp0LL+BbFRc6Nf/6W1nVHWjwTs5dsq2k'),
('81000008H', 'pablo.sanchez', '$argon2id$v=19$m=65536,t=3,p=4$i+jOR+RGsjGtmj0mO7pKRw$/fNXqJVkUxOe6GTmMAV9h64r6KLv7aKpIm8Fg18hBBc'),
('81000009I', 'samuel.romero', '$argon2id$v=19$m=65536,t=3,p=4$BNOfytij2zwkTjDCRkTS2Q$HcGzg8YOUPmwL3njKZxfRele0l6J6vMXnxPTSPF51aA'),
('81000010J', 'diego.navarro', '$argon2id$v=19$m=65536,t=3,p=4$aHFVXjCKihcsVuepac5HUQ$iQHc/VlrX+S/NlokLlNuzaMIQssVHmMDChz5jC5+lEo'),
('81000011K', 'dario.benitez', '$argon2id$v=19$m=65536,t=3,p=4$P+z+6PblyiBiuLPXVB2uaw$kCfpWxrXdiN31gYQdTDMj3nryU58mPtdZP1dMmQvO24'),
('81000012L', 'joel.cano', '$argon2id$v=19$m=65536,t=3,p=4$CP56rAsLgB60Zucyh2Zuvw$5+TFLT/uLypGvZFUlOgztAw4TuJSnAlq+RMIRAj+7tU'),
('81000013M', 'saul.vazquez', '$argon2id$v=19$m=65536,t=3,p=4$I4LLTAxsqdLzGkr+aF+0kw$N0MjGkfk8rqwLG4flAoKKxfKwki6UtNNJKupLpfwY2M'),
('81000014N', 'victor.ramos', '$argon2id$v=19$m=65536,t=3,p=4$AZ8bux9NL3bVS/tl6pQkNQ$+xyImoS14STY8eA7c433bf3cAOBFDCbORjCMO1io+AY'),
('81000015O', 'guillermo.blanco', '$argon2id$v=19$m=65536,t=3,p=4$+w4XLp7S/BqhPToXuc3p1w$refLrCZgmoQWAzQUv69Z5Yp2qKpP5Lt6SLc6kMvXrhw'),
('81000016P', 'pau.gil', '$argon2id$v=19$m=65536,t=3,p=4$aDpX7kbu46uitYJ29lG9vg$WutrPBbDr6KI5+eSiwmlU3T81ZEf9QOJ84tWUfG6Jcs'),
('81000017Q', 'aitor.serrano', '$argon2id$v=19$m=65536,t=3,p=4$MKykpf135lVTFckenWmVyg$pu5CFk6sAE2+1ozcPiuOPfUhYK6Zi13+z6uMfyzVJL8'),
('81000018R', 'ruben.castro', '$argon2id$v=19$m=65536,t=3,p=4$GymuJUr1gtlWOAAViJG0wA$v6i9r/dcTQZxp9l4MJQ7NlQxOUiCibCI0OO1LuvemC4'),
-- Cadetes
('82000001A', 'mario.serrano', '$argon2id$v=19$m=65536,t=3,p=4$D15uoC3W3NwgRkDMiNzHjA$9vTsNkBMTzhUtn9UA4MS/SY5fbXJ2EzlBdL7tgQDG4Q'),
('82000002B', 'daniel.molina', '$argon2id$v=19$m=65536,t=3,p=4$zBMbMYExYuH20nCOXFuJ1Q$CeDmGttEpRlQHkn4qw4ksTCXzASJwwjK0Qi4Y9XrpAk'),
('82000003C', 'david.morales', '$argon2id$v=19$m=65536,t=3,p=4$aM0cAig/evx5D9kAI5cB4w$co3fxP2uKE125hUHGw8vGld4eUWXSmuSyR5DALyjCzM'),
('82000004D', 'javier.ortega', '$argon2id$v=19$m=65536,t=3,p=4$AQCl0Z+nZwy6Be0VxJSJ/g$nu7lQbw1XFVsmieonJhpj2J/bTFliOim1HiDTCPOPOg'),
('82000005E', 'alejandro.delgado', '$argon2id$v=19$m=65536,t=3,p=4$zk+C/DTJeIG4bW8nFuBmCQ$3FlLdpOg1wmwa/PswEHamnNI+U29gp/3IBlid0umUF0'),
('82000006F', 'manuel.castro', '$argon2id$v=19$m=65536,t=3,p=4$n/T3nIAOoXrW1W/9w7RB9w$CR/chKniHkAxHYooC+PfKIAR4wqhc2W6inPWQVRVu+8'),
('82000007G', 'ruben.ortiz', '$argon2id$v=19$m=65536,t=3,p=4$5G+6IvvnnhiZPXPUclE2NQ$T61aFhnDswuISdS755Z/OZcZhTPTAby/6ZFP1wJWghI'),
('82000008H', 'carlos.rubio', '$argon2id$v=19$m=65536,t=3,p=4$gGxEDKY8qud1wADON+AFxA$cz9WfoushAcrXAtSQSYIQIpNnn5oroBHgrHUbdiDdgE'),
('82000009I', 'jorge.marin', '$argon2id$v=19$m=65536,t=3,p=4$2ceTNLrA39yG6YoU6ZVg6A$IDRN3Pi5lR+TEQqP9I9i05VbTRxu1N3VQx08klDUcs0'),
('82000010J', 'ivan.sanz', '$argon2id$v=19$m=65536,t=3,p=4$2CpYhlwKfhZze12hYtI/FA$2f4NhtbOcCYHoqUusylxhuO/mTG1SZQK8ZLcwhHiUSg'),
('82000011K', 'oscar.mendoza', '$argon2id$v=19$m=65536,t=3,p=4$3z1YwUN8CPtH+h7Px35HUw$KYJsVXdmcxYbJVTfTeYmRKq6KI8joJkv3LvOxT83jpg'),
('82000012L', 'jaime.guerrero', '$argon2id$v=19$m=65536,t=3,p=4$xBOGDT3cg33gecydOsTkzg$aJs/GELqjrwUdIrDyo0qqOiw+IMOFPsnMzAdxnQHysk'),
('82000013M', 'gabriel.reyes', '$argon2id$v=19$m=65536,t=3,p=4$L5KqdVw6zRR3OYjyflJlqA$8wgLMqVG/ylbJq8GRdCUrhvLCOeHObYz0TYgoCAAdS4'),
('82000014N', 'marcos.cortes', '$argon2id$v=19$m=65536,t=3,p=4$XwsxmwbjUO4lt4/i+dyFTQ$08Am/MnRNfnUCrBKHt4jHaWKuBypTDDzBgsNgliRLT0'),
('82000015O', 'lucas.paredes', '$argon2id$v=19$m=65536,t=3,p=4$0CY0o5jUsJqnuUBzR5XsdA$oMa61QUTKmDtjd4zvAtG0uugQUa7GSy6daSloPv/VLE'),
('82000016P', 'adrian.suarez', '$argon2id$v=19$m=65536,t=3,p=4$kteAdUYsNwDdQJl4Gcx2Vw$B90cEUbbS/DkqoDJY+SIW/CcpbqlwHRm/CDtX2Rmf1M'),
('82000017Q', 'eric.vargas', '$argon2id$v=19$m=65536,t=3,p=4$gNQQNe7EYhdS/yJ34QpsJA$5RKgH/hyHe5HY9SWCfPmL7MvOym85gRYsmfzmOfxIcs'),
('82000018R', 'samuel.lara', '$argon2id$v=19$m=65536,t=3,p=4$/SPQ/1n2IHngjtCddDCXVw$MUi/wNsMec3uFjE6RTb9ua7TAWhei7q3NSYud4dAWeA'),
-- Infantiles
('83000001A', 'gonzalo.iglesias', '$argon2id$v=19$m=65536,t=3,p=4$G6G1IihydIeitXNIGWLnIw$ecXO79ht4t7ACAtAPO9kkFU33uazpVxmA7KYa4gGFM'),
('83000002B', 'hector.medina', '$argon2id$v=19$m=65536,t=3,p=4$38RKHfHfsUPNhb3N7vm8cQ$D63PGpq1+J04XKjcmO8q3DG2sp9pPAPGL3mcoW3ITbU'),
('83000003C', 'guillermo.cortes', '$argon2id$v=19$m=65536,t=3,p=4$GH4pUiSYunWG78rly2ey9A$c796aPX9r7W2hvVUlARFw9ow3t250Pr3PiGEgOmnvAo'),
('83000004D', 'jaime.castillo', '$argon2id$v=19$m=65536,t=3,p=4$zXLjaalH+3Rtxm2hPwAmqA$62zl8rI4A+550/+TBaqBPRujzWwp3FY6066dYpav874'),
('83000005E', 'raul.santos', '$argon2id$v=19$m=65536,t=3,p=4$oPJp0ZTdPKrXF3/U9REVnw$1kKKJG7Ipy4sc27m5Ik9bRLiAMq2tnr9UhwASzBOBFY'),
('83000006F', 'victor.lozano', '$argon2id$v=19$m=65536,t=3,p=4$IP5SH+qrzTbiTUoolcSeZQ$yVj1scME0Tkn8Pfrpo3r/Qo7onH7yusjQvjbqXgw/7g'),
('83000007G', 'martin.guerrero', '$argon2id$v=19$m=65536,t=3,p=4$p7MJ92PQ/rvkzRb6YBtSYg$WtfqGdZMqjPyCsq9B+DMntsTkz2Bc+i2bcTetg/i7ec'),
('83000008H', 'cesar.cano', '$argon2id$v=19$m=65536,t=3,p=4$V1apBlJCMsE0zM2ZMe3RQw$TdvptMLCBuy7yHpdudbcc4nVKUQSg259iu2Bo6iBPpM'),
('83000009I', 'angel.prieto', '$argon2id$v=19$m=65536,t=3,p=4$L4FPi6YoaiwRiHYOxEvszQ$ZvXJtXT+BjI4JnNBpTa2QY1jPQK/RH2xlf3Z0v2H4WY'),
('83000010J', 'leo.mendez', '$argon2id$v=19$m=65536,t=3,p=4$J7hzcCLRs7jPCl7eTon2dg$DbP1o/XZZk/fnPmb+3zNNjfxq9ThGqV/qFqhILLVXAg'),
('83000011K', 'ismael.medina', '$argon2id$v=19$m=65536,t=3,p=4$BV3mlbolMxG5MMBIveXuAA$vlGZ+3KulBw4qoRSSgi9w3fzT91OuYw9aYtX0Z76/J0'),
('83000012L', 'bruno.navas', '$argon2id$v=19$m=65536,t=3,p=4$+Q2AVkrjqpniUaSn+TnL9Q$WrKGO1sf9T73Mi+5rFwSMjl6PDjBnOFTH46tdFifErM'),
('83000013M', 'fabian.rojas', '$argon2id$v=19$m=65536,t=3,p=4$Tjr2IZCQCu1wBpUAMkBHCQ$vRYRhNrKN+vE8wasUYPylyAJzPoa1SfxMDwZYgYi/fc'),
('83000014N', 'oliver.santana', '$argon2id$v=19$m=65536,t=3,p=4$HAgrABofi7t7upKpY57rIg$wkPMWOvzQ0pyMRj85MvgIqxE9JQnb6htsLN91A+dSl0'),
('83000015O', 'nicolas.aguilar', '$argon2id$v=19$m=65536,t=3,p=4$6P8IrbPwXF5H8JSVBwndaQ$PjX7meQwNeNo3Fk8cLqL7iWBvux6DpSHUgmz1CX6Su0'),
('83000016P', 'mateo.bravo', '$argon2id$v=19$m=65536,t=3,p=4$K1iwZDETKhoCu3/u82sLZA$VeA8pAmR6KQxeRcHrA5BtOhIAEXlM5XMI5cBkAA6b0w'),
('83000017Q', 'daniel.pacheco', '$argon2id$v=19$m=65536,t=3,p=4$NVhguR7GcCceiYPhMcOykQ$0oy9Q7/7ad8M2w8o325/dAvVkirzvFtJrGH/wJ96vu8'),
('83000018R', 'hugo.moran', '$argon2id$v=19$m=65536,t=3,p=4$CZDFBQnT70MqZ9CzGn7PNw$x3xdzJGFtm64VFW7uAiVWm+1aHCnh04hs4hWlabnjzc'),
-- Alevines
('84000001A', 'enzo.cruz', '$argon2id$v=19$m=65536,t=3,p=4$rx4CJWQbkkxXDPMAG+Xa8A$c7xo+YKnRPjpwklxVkQGH/jKTfd72Is20hff17YmYrU'),
('84000002B', 'bruno.calvo', '$argon2id$v=19$m=65536,t=3,p=4$QQLGwKWz1vgpUipysN97lg$BYd37bA/TGT2o6zwIplTNa3tWyJSvk0cpLBKWva8PUM'),
('84000003C', 'oliver.gallego', '$argon2id$v=19$m=65536,t=3,p=4$DZawgDf3TV3Qq9Q5RWwmoA$yWa6JF8DQGW/isuTs74rql3WEpXzkiDmvHmipuU1aMM'),
('84000004D', 'mateo.vidal', '$argon2id$v=19$m=65536,t=3,p=4$wFj6GldqhuEz+M7o75Tzpg$e4SLGy2XmE+Ptc5c9hyMQGkQ0aZ+yMhQe0GG7fdLAJs'),
('84000005E', 'lucas.leon', '$argon2id$v=19$m=65536,t=3,p=4$rloB7zHI/oGhYzmgJLIUIg$Pdi6ycc4dJmw1fdmdacgukNMo8QANOowfFeXxRAAsOQ'),
('84000006F', 'hugo.herrera', '$argon2id$v=19$m=65536,t=3,p=4$rcB9m2/iTlINs5KHGgnm7Q$EQ+sbi57KE5ox8Dhq0USo9KX906jEyamHGdFwxfeqOA'),
('84000007G', 'dylan.marquez', '$argon2id$v=19$m=65536,t=3,p=4$dcocFbYA2ZP71TUXOhXO9Q$fytQooX3TH5JgBRJCYLLyvDQdt8w4v6k2J7ZFs201ME'),
('84000008H', 'thiago.pena', '$argon2id$v=19$m=65536,t=3,p=4$xSQtnDL1UHUHH2/682E2fQ$96AeV9sklHxKnGyG7oiLDzGXnJOt/9+Zh8d8Qhtgg6c'),
('84000009I', 'gael.flores', '$argon2id$v=19$m=65536,t=3,p=4$XHYdz0OdlbbHPXl+sljEiw$68LrETwSM7pkQ8h8wqX808tRb68rrfmyLD8x2cAQk0k'),
('84000010J', 'ian.cabrera', '$argon2id$v=19$m=65536,t=3,p=4$g+ffBj7bos3gYEwCdyBDqw$cd55RmVLogPE198Aj5jvUyEz3NHTxL5xVOrQus0fJ2Y'),
('84000011K', 'alonso.valero', '$argon2id$v=19$m=65536,t=3,p=4$jOxkEPh4V7+H2LY5fBeH8g$e1NfwJXmHcE9+foIYvdEMrsX+mIqMYrRUlaAsn1aQ+k'),
('84000012L', 'marcos.cifuentes', '$argon2id$v=19$m=65536,t=3,p=4$TFGn3DMvhVHczV+gWL4LOw$ng7GDoZfVGn5lyLPogrEJ9D6jbYzIvxSbakthtom3hs'),
('84000013M', 'biel.carreno', '$argon2id$v=19$m=65536,t=3,p=4$1pGyTz2V8upDYCXfM3rigw$wQwqoT1HYK7Hee4WDNZres/YH+us/GgMf2XfJsl7bvA'),
('84000014N', 'rodrigo.pallares', '$argon2id$v=19$m=65536,t=3,p=4$OjL2hOzdzYuZcWZO8YnJ9g$jIVxgh6iF/4bOh763PTK+jpouL4RNXQmuv4BEo0+Hco'),
('84000015O', 'leo.salas', '$argon2id$v=19$m=65536,t=3,p=4$ZdNn291Rn61+QHWJ6itrTg$uC4Do7tNzjVh4HzYqahygMFWqzlrlc4G5jQIHC+zOAA'),
('84000016P', 'iker.soler', '$argon2id$v=19$m=65536,t=3,p=4$xIGPqeX8M6WL5R0WgHGbjA$6B866TLf6UJFvijHJBNkrb+hT+Io1B7N4DKVCmLChSg'),
('84000017Q', 'alex.moya', '$argon2id$v=19$m=65536,t=3,p=4$0LxPXawwLnZSHw1pvnNs1A$zmZUy443HJFUhERxKdaJERLwO+CaqILwRWpP33MuHHU'),
('84000018R', 'luca.bermejo', '$argon2id$v=19$m=65536,t=3,p=4$vIQp0Ylz3zf4/freu5Oa+w$UDHtA9jh1EgGFwM242E4vLx2/Aa9ZK7avHZWML0aq90'),
-- Benjamines
('85000001A', 'eric.campos', '$argon2id$v=19$m=65536,t=3,p=4$hAlV3v0dyMw1jaPJ3Nt5lA$6UjS/eGx9TZAMJHm6kMRfpIqhboSzkdGwpY5giTEqTs'),
('85000002B', 'luca.vega', '$argon2id$v=19$m=65536,t=3,p=4$K43D1RkF0/ZI6eHD8TiMTA$fsQBB8TYmM8PyAvlU5AyV0Uqw6rBABRd+aj2MAWQ7u0'),
('85000003C', 'liam.fuentes', '$argon2id$v=19$m=65536,t=3,p=4$clKf0VqApfJDIxkGdxTwtQ$0eQ26fMPs7eelzbrDCFed164W+bW4aoEdqDo4+DYRi4'),
('85000004D', 'noah.carrasco', '$argon2id$v=19$m=65536,t=3,p=4$fduOb+ijnBjoeOAPobmzOg$zwU3h5upV10QFTOVKXBbs8RTm2ux8VbZkpuPiBsaykA'),
('85000005E', 'marc.diez', '$argon2id$v=19$m=65536,t=3,p=4$aerjZLuZt1V2Ck0rTvq8MQ$KsZ6SpahjW9SQAEqrruS3se55D5Py61AYBoO8iIz52s'),
('85000006F', 'pau.caballero', '$argon2id$v=19$m=65536,t=3,p=4$QrtuJlU8myI8aKB5wh43cQ$5Kkq2aNCpP3OX/VoyMOnv/hJx+1daMNQpcKnOIYM0ls'),
('85000007G', 'biel.reyes', '$argon2id$v=19$m=65536,t=3,p=4$Ra3jOkJBSZwcv2MF2TU6gg$GoteKjinuQqgeso0Jyu7VpSJQIui/6hP2/hfygRMBQQ'),
('85000008H', 'nil.nieto', '$argon2id$v=19$m=65536,t=3,p=4$qsekhh/H+NDWYFGIGe0kvA$N5yJV/yEUi8um6+pvyq52oLZvaoES0MJdTjk3CsgcPc'),
('85000009I', 'pol.aguilar', '$argon2id$v=19$m=65536,t=3,p=4$qMtR/W8xjbVExR5lBRvKtQ$JblvGuYZph1HQs/C+RrRquimGyOj9ep/Ph20429zgIY'),
('85000010J', 'arnau.pascual', '$argon2id$v=19$m=65536,t=3,p=4$1wU1cxK3Vb9C3JX4zNhUbg$BLfPEgNleoibVOOrE0ij2ZN32xhVOwR7jQHIWnTF+ws'),
('85000011K', 'jan.calero', '$argon2id$v=19$m=65536,t=3,p=4$Rc6hZnIgJ0Hd2cIyY0pe9w$D6V5RYZm0gxbJ8HfeeB46iVvoTqNOzmj4HBpV/mitpY'),
('85000012L', 'teo.bernal', '$argon2id$v=19$m=65536,t=3,p=4$RC08YKHa+dL/M1ulP1j/EQ$gQIOYipfxvuRenoq5saPGNzWVME/zp7G815++i8hCGs'),
('85000013M', 'max.gimeno', '$argon2id$v=19$m=65536,t=3,p=4$3uwt1s+Oub+/jj6oBiSUaQ$95FJseu/jxBncGygcEIudP/WgQVzYBawDppsJEOm+BA'),
('85000014N', 'marti.roldan', '$argon2id$v=19$m=65536,t=3,p=4$uGQKnl52YGuQkeEOFTUSJw$gh36n1Ta7mgSIbMv0WAW940vsIgWayo4QlAM/uVnQqY'),
('85000015O', 'pol.esteban', '$argon2id$v=19$m=65536,t=3,p=4$s6+j8UJZWtfYMZP2kwKGGA$3WMHW2rzLENPgchf24MQ9xtzdf9Ie3tBMpCP5qu4ZbM'),
('85000016P', 'roc.chaves', '$argon2id$v=19$m=65536,t=3,p=4$rYsh/B1mCUg2GaB81XqPjA$ChBAJTfqwOYx8jkOdfnBa2DKdJCU1nNwW51uS3/0dmM'),
('85000017Q', 'nil.montes', '$argon2id$v=19$m=65536,t=3,p=4$WkHoLMta/gHjNoS4Awr1xg$8axQ1CdUkVzIj0f1PHeGqiU9I0Yhno6sAg7aJ+qAy5E'),
('85000018R', 'unai.casas', '$argon2id$v=19$m=65536,t=3,p=4$RmAI0Sn8CROtEzLzmMOc8w$bLseE9QAQSqXym/mcstW3RkECPBvaExp9NS0++3ZUGk'),
-- Prebenjamines
('86000001A', 'teo.santana', '$argon2id$v=19$m=65536,t=3,p=4$hblgoceTm2isKLdb0aL0Ww$vbiQtyGle8cT0EoBDEAbEZNM1YFiKuNlJleO7Rj7V+I'),
('86000002B', 'jan.herrero', '$argon2id$v=19$m=65536,t=3,p=4$ESzZrFHbg6cxAh/Is+L8Jw$AiT5m1jiG59J8C2mIc0zN0bb0WxPd1/tgf2FPfuWj4o'),
('86000003C', 'alex.lorenzo', '$argon2id$v=19$m=65536,t=3,p=4$2yk/mYYh46QcXSlqAgGeGA$2cwj41A0xeeZuYhYDJkOjqC2vSsggWHa0kIi6jnj4AY'),
('86000004D', 'jon.montero', '$argon2id$v=19$m=65536,t=3,p=4$PdwhKW8CWarQUgg+3Dz76Q$xfukO4q737tedDXOIOHbqGGuIPV8ZppLjEBlQLbIWzg'),
('86000005E', 'max.hidalgo', '$argon2id$v=19$m=65536,t=3,p=4$VSFAId6XsZgKX4bSCG2WaA$aHD9g3+yX87TTeoXi4Y2NqgxqFNEaBZr5qN6GAxf1Rw'),
('86000006F', 'roc.gimenez', '$argon2id$v=19$m=65536,t=3,p=4$4Rh0NBqwntXHmXdWbAeimQ$ZtAhL6J0YXQ9XiITI3v80hNH28dvSNFagaefe9u96J8'),
('86000007G', 'marti.ibanez', '$argon2id$v=19$m=65536,t=3,p=4$y95n80p6VL9A1GIy4XkndQ$nA2sl4L/m10clNr79cwOZZ8jRXSoK6UGZR5QyZ5UKw8'),
('86000008H', 'aleix.ferrer', '$argon2id$v=19$m=65536,t=3,p=4$Boj5niyUvzbSxCt2dHvsrg$k/qFuJTLTOgXkm95F9T9QHW9ACgaySIkwtxASYB1z/s'),
('86000009I', 'brais.duran', '$argon2id$v=19$m=65536,t=3,p=4$EVuyix9shdKLY37nywtpxA$y0e2jSHQkddZvYq2Ul623IIVj0MCTJMIdUyIKSnpZyo'),
('86000010J', 'unai.santiago', '$argon2id$v=19$m=65536,t=3,p=4$Erql7YWOvK7DTGUHIZ3q4Q$BuM2EmavKyXl8C3nuQufjZXuzmGkyBOfvZss7rzkZdc'),
('86000011K', 'brais.salguero', '$argon2id$v=19$m=65536,t=3,p=4$6dMQFkmjavYPTeGr3zF00w$0usVvCQfSbVpjadL1s7IXHVoBZ20+Yqx38c5CSBUcZI'),
('86000012L', 'aleix.vergara', '$argon2id$v=19$m=65536,t=3,p=4$TVQ7HAHtsSdTBRMBl9CxuQ$BlDDYm/uKj8FN+CrM+mlGT95Z6npq+COX4+J/RMX+Zk'),
('86000013M', 'enzo.noguera', '$argon2id$v=19$m=65536,t=3,p=4$nCv4ivdJDm4l/PE6JeT1pQ$4sqYWRKwQLLsjmId88KqJIll7JCngtHJSQs+f7Nb+Qc'),
('86000014N', 'gael.pineda', '$argon2id$v=19$m=65536,t=3,p=4$DyHVsVOHXcmhUruxwHda5A$PbXgppDkIRRxzaOMsBO7Og1Qenzrfy0k/lGRhPAQMDk'),
('86000015O', 'thiago.godoy', '$argon2id$v=19$m=65536,t=3,p=4$wPF3RHQCzmt6Y4oq9nKdhQ$VGmkaBBRTkWwyofhSdl2M91wp3iFdkyfczWMxnvTye4'),
('86000016P', 'noah.beltran', '$argon2id$v=19$m=65536,t=3,p=4$P9j4tlyefbdStWINhUGzbQ$AQO4K+UXQ4ip/CoWHsgYKZHQ+C1JfgWzrKvP9H20Z0I'),
('86000017Q', 'liam.alcaide', '$argon2id$v=19$m=65536,t=3,p=4$kZOSO2HdvLs2XxFVj7u+Zg$e/LesvjhlnzHw2J31SnyplwoVcDwIODSnUtGNigJsek'),
('86000018R', 'eric.castano', '$argon2id$v=19$m=65536,t=3,p=4$C5jJR1KO3qB1wofGw7qnnA$MVPT9W4lNU/5nK2ZVVgyyRF6fyEhbuYuDuHUFDetUjI'),
-- Técnicos adicionales
('91000001A', 'raul.hernandez', '$argon2id$v=19$m=65536,t=3,p=4$ynIwjwIK7eccmik9om+Y0w$Yp4SMoJrD8QV5pjyr+vqgdrCEmwzYqEOcZLbykU6rm8'),
('91000002B', 'marcos.iglesias', '$argon2id$v=19$m=65536,t=3,p=4$PJznTRNi8HfVaszfYufv9A$wtxhbD0hMNUuR/7juGH2YnG7XZz9sv5QkHzjm8xWbV8'),
('91000003C', 'adrian.cano', '$argon2id$v=19$m=65536,t=3,p=4$y5u367p6Qhx2mxTCCFSDOg$LSonj9LYEr37y23iiBINBi8Iiswk52tt/QtBFSkUpaw'),
('91000004D', 'david.gimenez', '$argon2id$v=19$m=65536,t=3,p=4$up0pTTfeL989mOA74URVpw$AceH6VmDC+r7i+fuVbb/uMpbx1FlIc40p7yvOQNCuuc'),
('91000005E', 'pablo.vidal', '$argon2id$v=19$m=65536,t=3,p=4$gNboTKBUugNUlX0OnULQrQ$o8pmZihYvr8hgaF3xDcLwHshh230WXWH7rhFcAsPpOY'),
('91000006F', 'fernando.romero', '$argon2id$v=19$m=65536,t=3,p=4$SHD7Hwp3WlbxCG56yjvqfw$wpwE7QTVFsAV9oot1LUdbQP0n61udC6l7Xgqx0yRAwI'),
('91000007G', 'javier.santos', '$argon2id$v=19$m=65536,t=3,p=4$dDaog6KuWyPKAtzidjOdEg$fn1SIT8TZhX1HgRvMCoBU0yBGT9Nt9GtY8xAX1xJvrE'),
('91000008H', 'alvaro.morales', '$argon2id$v=19$m=65536,t=3,p=4$VS1MG5kwz2PWcyfCR2P6bw$ZVEuuIwfX8oxnJgl8XCzL6xSm96QPLW9O2KSB9zCDD8'),
('91000009I', 'gonzalo.molina', '$argon2id$v=19$m=65536,t=3,p=4$hU3QwzQCJHwjQHEcqNemtg$OjBZEGE2Z+Cj4HwrXKbPtvQrmtaIavIDg77hLdShhUM'),
('91000010J', 'santiago.delgado', '$argon2id$v=19$m=65536,t=3,p=4$FyheHQ4pVWmMh/y9ckK01Q$48XGWxen2qw2hqd572EZnn5/ISsxHixGXsqj7x8u90g'),
-- Nuevos entrenadores
('92000001A', 'alvaro.cervera', '$argon2id$v=19$m=65536,t=3,p=4$vJcnFizuud3Nifaguuj7Eg$elXVsvVHdQXn3vBkp1Jv6xRQW7P8lEWmiJ90IAiONGw'),
('92000002B', 'roberto.perera', '$argon2id$v=19$m=65536,t=3,p=4$qj/eI6VuZsrj2uDBdJoqWg$pzN5c+ThLbLkyEu+niFfma4n2OLtLOgv21G7n4g8kkc'),
('92000003C', 'jaime.alvarez', '$argon2id$v=19$m=65536,t=3,p=4$3vvHzIQALNuGU8Ejam2Uug$YgdFG5M+5wuPKbRa21B/xNivQDJkrYUA2q7BtuECtF4'),
('92000004D', 'andres.vallina', '$argon2id$v=19$m=65536,t=3,p=4$nzoNJUqN8U2iuWpRENQARA$30N+oVJzyzUPLeepjZFEmHTRADASG4kcdBL+DXQTIBI'),
-- Jugadores equipo 1
('93000001A', 'carlos.martinez', '$argon2id$v=19$m=65536,t=3,p=4$IA/5wRnggSOYI1fQL8bAPg$kNjVGeMow/ivEOXZsoZFyJxeuDAa9KEaxLyGqfXqTfc'),
('93000002B', 'david.costas', '$argon2id$v=19$m=65536,t=3,p=4$d78V09RdwrZaHGJudweKfA$BR5R2qbRKoMSbB/wAgzeswVUIUnoswzIiJI/rPgR59s'),
('93000003C', 'dani.calvo.93000003c', '$argon2id$v=19$m=65536,t=3,p=4$1werWSIGjezVi27HMhAPIw$pZrzAeLetqc06yXSo4W7lc7tc4bahV8Af0acVcyzhpk'),
('93000004D', 'rodri.tarin', '$argon2id$v=19$m=65536,t=3,p=4$wOLlsvSQhLxDHgtE0kOofw$FFwqCyUy/4tRl0GPzwcp2M0/D84UhqBae0UO5Of9EbU'),
('93000005E', 'lucas.ahijado.93000005e', '$argon2id$v=19$m=65536,t=3,p=4$1gP2aToJU8Ap+2mBPV+fSA$ao1nnjSXWjba2t+fRARb69iwiCMIbpXj/XNSaPxTIa4'),
('93000006F', 'luismi.sanchez', '$argon2id$v=19$m=65536,t=3,p=4$i+3X5aU2A2z7nY1awBiG6w$dfxDEKVdrm0PyPSDCBrIFkdL3+UXA224zFl6yjJmKhk'),
('93000007G', 'victor.camarasa', '$argon2id$v=19$m=65536,t=3,p=4$dRkUxdOXs6ahusGpjl83GA$eJ85vEuOfDMirFHgV0EdPctIndytlD9Y1XMWPDfW+YQ'),
('93000008H', 'hugo.rama', '$argon2id$v=19$m=65536,t=3,p=4$R4VQM3K7slVP8cwbZsdo2Q$Vdn2dX6vjVnNXL/WD1k0FtbZJykv51n3G0QPigV6R1Y'),
('93000009I', 'viti.rozada', '$argon2id$v=19$m=65536,t=3,p=4$9G6V9t4qvNBGv4weNcvuPA$KY5d1siBQkjrF89UhnUGsq8RFIFf3RBMVoJwFA3QH08'),
('93000010J', 'masca.gomez', '$argon2id$v=19$m=65536,t=3,p=4$hPh0UvpBMX7p2rlmsAwSlA$ur5aXrGP3IDGbX0iM582bIJX+Z3lvlGmEPdUGVHuHgw'),
-- Jugadores equipo 2
('94000001A', 'marco.suarez', '$argon2id$v=19$m=65536,t=3,p=4$bU0UwOvVmLcum42vlH61xw$NwcEbJforwDNYgT0esQyLlPvQSZVwVbG99nAlwrLTKM'),
('94000002B', 'charbel.gomez', '$argon2id$v=19$m=65536,t=3,p=4$zi3pJsrh34nIh6d50fPBIw$wI84AR7Pb9oHgTj+AywnKutz1ldB3OxFjzCo0AX2l/c'),
('94000003C', 'jaime.vazquez', '$argon2id$v=19$m=65536,t=3,p=4$iCubMEflxVV5g4/fHnzQEw$4OC+ifwz2UKl4ghsFIj4bnitvEcelmjztlcSe4NJ1qM'),
('94000004D', 'osky.menendez', '$argon2id$v=19$m=65536,t=3,p=4$DanADICK/Mh1dNPHBK03tg$4GXVzwLoCn7jCKytG0FstrmQCB6vqjYscZFnAexOxeg'),
('94000005E', 'yayo.gonzalez', '$argon2id$v=19$m=65536,t=3,p=4$1dIcJ+pmhrknlekYW5elAA$rdUB5usBEnEcv71qeTM/bIXdOPBZGMHMgw96wBF+vyc'),
('94000006F', 'victor.blanco', '$argon2id$v=19$m=65536,t=3,p=4$Yy4RIE5cNNhrQt+xFMdKOA$1QJtAvNQYqJyXTjlJtAVbgIiwIh/FtlHSRSZ9WiENW8'),
('94000007G', 'nacho.estrada', '$argon2id$v=19$m=65536,t=3,p=4$XREQdXDyD92rRS79XNccig$1/ga4jVLclY1vodF+aUJ6oXV8ImZjPb+67J6c746qh0'),
('94000008H', 'mario.fuente', '$argon2id$v=19$m=65536,t=3,p=4$zbDn382prsS90aOPp6l/Ng$SADpdMjAsHLqG+CJWgqLDQT9N9uFz/9mDyyg+EPe7OI'),
('94000009I', 'enric.baquero', '$argon2id$v=19$m=65536,t=3,p=4$lTA+e8BAwBnRdieYIWXZBA$VAAejS7xJhT14XCW+9oj76AhJGxBGtBKev23QT8zLEI'),
('94000010J', 'pelayo.rey', '$argon2id$v=19$m=65536,t=3,p=4$N3l/t2vqeioVHX4l6feSDQ$22btH4squsFW1vHOW45JigCVBwescomCqGg31Eypu6E'),
-- Jugadores adicionales
('95000001A', 'adrian.lopez', '$argon2id$v=19$m=65536,t=3,p=4$3Wcg6VDRp15IHIfbmjO26w$l4nCvF+hKzbRk2Ahpk0yRg87+rsmjbYhhjUuhl/7kRU'),
('95000002B', 'cristian.rivera', '$argon2id$v=19$m=65536,t=3,p=4$tLczxyqZgdWF7ICuf2sFjw$KIVEKKq8lWwhYF/3f13ozTBtQIt5pFWMIFcu1ATQm60'),
('95000003C', 'carlos.dotor', '$argon2id$v=19$m=65536,t=3,p=4$aURin1F6maAosK6vEcayuw$7EdMG2R9lGdSZob5Yai+ARMXlLRZIx3DzNgac3yC0Oo'),
('95000004D', 'sebas.moyano', '$argon2id$v=19$m=65536,t=3,p=4$iuexT8tSRJAXs8YbTTjCLw$7VA0dAraKv1f42IN/aCtanfeLMyOC5hwjWMBbQhhYX0'),
('95000005E', 'alemao.silva', '$argon2id$v=19$m=65536,t=3,p=4$2veUUm9AR7uiiEwRcWrLmA$YjQ9ejXtbrqTIYO5IMLYf3DloIiG9GqIrN6gsuF/d28'),
('95000006F', 'paulino.guerra', '$argon2id$v=19$m=65536,t=3,p=4$n06H71n2JJWpEH++6Eie7w$A/89/K4KoX7EdZwDEW9IUiGDa+65L9ipkarK37K7qP4'),
('95000007G', 'alex.millan', '$argon2id$v=19$m=65536,t=3,p=4$u9DZ+Kpemr7snCCYHojjdQ$yCKjUY5qCZ8y7GZvJsIZPug8CqTU1xIXZErK5C5vFA8'),
('95000008H', 'ilyas.chaira', '$argon2id$v=19$m=65536,t=3,p=4$Oa0k+xbVN8xswiMJKvephg$vQT6f3W1TC7DbzNmf6EeEW6moSWOKUTZwcnxGIZ+Qp4'),
('95000009I', 'rahim.alhassan', '$argon2id$v=19$m=65536,t=3,p=4$OOjs9cpsb7pHM6oSFNeINw$TTrhhc83RgT8N71SbBDKfR7UjtOMIoRjDWygE1bbs+Q'),
('95000010J', 'kwasi.sibo', '$argon2id$v=19$m=65536,t=3,p=4$WS3vm6OuHt1QkMFGCcxMew$RQ+bG0yAly19AxtXfgs/oSXUpnb6pq+kGwocaxJqdXk'),
-- Accionistas
('71987654A', 'lucas.vega2', '$argon2id$v=19$m=65536,t=3,p=4$w0WzrcPszGiSZVKMkOc/7g$VVcgYsDNypRyIaqK1fLkgWguytFoPU2cS/nT7bmVQWc'),
('71876543B', 'lucia.fernandez', '$argon2id$v=19$m=65536,t=3,p=4$ILq9wU+QOMXuKef8dyiasg$ONTVvI/v5xMekwmO+Pd4VxMb8u1E4tiJ8fwPu6dNUMg'),
('71765432C', 'carlos.rodriguez', '$argon2id$v=19$m=65536,t=3,p=4$l4+uPq0StJiyK1kN5NwHug$mbDsMnL35IxPKK0xDeQIRvx97+Bi8DdJotCH7djWxRU'),
('71654321D', 'elena.garcia', '$argon2id$v=19$m=65536,t=3,p=4$JknyKtCtfZFqpoUSkUfHWg$x4HkT+pbjUyJU7BHFcE6kxOxR+LEg+Oh8uiCISjeCkE');

UPDATE Miembro
SET tipo = 'ACCIONISTA'
WHERE nombre_usuario IN (
    'lucas.vega2',
    'lucia.fernandez',
    'carlos.rodriguez',
    'elena.garcia'
);

--------------------------------------------------------------------------------
-- 6. BASE EMPLEADO
--------------------------------------------------------------------------------
INSERT INTO "BaseEmpleado"
("dni", "nombre", "apellido", "id_miembro", "salario",
 "fecha_nacimiento", "numero_de_telefono")
VALUES

('11111111A', 'Borja', 'Bastón',
 (SELECT id_miembro FROM Miembro WHERE dni = '11111111A' AND tipo = 'EMPLEADO'),
 3000.00, '1992-08-24', '611223344'),

('22222222B', 'Jimmy', 'Suárez',
 (SELECT id_miembro FROM Miembro WHERE dni = '22222222B' AND tipo = 'EMPLEADO'),
 2500.00, '1996-12-31', '622334455'),

('33333333C', 'Javier', 'Calleja',
 (SELECT id_miembro FROM Miembro WHERE dni = '33333333C' AND tipo = 'EMPLEADO'),
 6000.00, '1978-05-12', '633445566'),

('44444444D', 'Nacho', 'González',
 (SELECT id_miembro FROM Miembro WHERE dni = '44444444D' AND tipo = 'EMPLEADO'),
 2200.00, '1985-03-15', '644556677'),

('55555555E', 'Sergio', 'Tella',
 (SELECT id_miembro FROM Miembro WHERE dni = '55555555E' AND tipo = 'EMPLEADO'),
 1900.00, '1990-07-20', '655667788'),

('66666666F', 'Daniel', 'Tellado',
 (SELECT id_miembro FROM Miembro WHERE dni = '66666666F' AND tipo = 'EMPLEADO'),
 1400.00, '1990-05-05', '632437172'),

('77777777G', 'Lucas', 'Vázquez',
 (SELECT id_miembro FROM Miembro WHERE dni = '77777777G' AND tipo = 'EMPLEADO'),
 1500.00, '2008-03-10', '677889900'),

('88888888H', 'Mateo', 'Alonso',
 (SELECT id_miembro FROM Miembro WHERE dni = '88888888H' AND tipo = 'EMPLEADO'),
 1200.00, '2009-05-14', '688990011'),

('99999999I', 'Alejandro', 'Pérez',
 (SELECT id_miembro FROM Miembro WHERE dni = '99999999I' AND tipo = 'EMPLEADO'),
 1300.00, '2007-01-20', '699001122'),

('12345678J', 'David', 'Villa',
 (SELECT id_miembro FROM Miembro WHERE dni = '12345678J' AND tipo = 'EMPLEADO'),
 2800.00, '2000-12-03', '612345678'),

('87654321K', 'Santi', 'Cazorla',
 (SELECT id_miembro FROM Miembro WHERE dni = '87654321K' AND tipo = 'EMPLEADO'),
 3200.00, '1990-06-15', '687654321'),

('11223344L', 'Diego', 'Mariño',
 (SELECT id_miembro FROM Miembro WHERE dni = '11223344L' AND tipo = 'EMPLEADO'),
 2100.00, '1990-05-09', '611223355'),

('55667788M', 'Manu', 'García',
 (SELECT id_miembro FROM Miembro WHERE dni = '55667788M' AND tipo = 'EMPLEADO'),
 2400.00, '1998-01-02', '655667799'),

('99887766N', 'Pelayo', 'Fernández',
 (SELECT id_miembro FROM Miembro WHERE dni = '99887766N' AND tipo = 'EMPLEADO'),
 1100.00, '2008-09-18', '699887766'),

('33445566O', 'Pablo', 'Álvarez',
 (SELECT id_miembro FROM Miembro WHERE dni = '33445566O' AND tipo = 'EMPLEADO'),
 2000.00, '1995-11-25', '633445577'),

('77889900P', 'Gaspar', 'Campos',
 (SELECT id_miembro FROM Miembro WHERE dni = '77889900P' AND tipo = 'EMPLEADO'),
 2600.00, '2000-03-30', '677889911'),

('10101010X', 'Luis', 'García',
 (SELECT id_miembro FROM Miembro WHERE dni = '10101010X' AND tipo = 'EMPLEADO'),
 5000.00, '1980-04-10', '600111222'),

('20202020Y', 'Roberto', 'Martínez',
 (SELECT id_miembro FROM Miembro WHERE dni = '20202020Y' AND tipo = 'EMPLEADO'),
 4000.00, '1983-09-15', '600222333'),

('30303030Z', 'Alberto', 'López',
 (SELECT id_miembro FROM Miembro WHERE dni = '30303030Z' AND tipo = 'EMPLEADO'),
 4800.00, '1979-01-22', '600333444'),

('40404040W', 'Carlos', 'Sánchez',
 (SELECT id_miembro FROM Miembro WHERE dni = '40404040W' AND tipo = 'EMPLEADO'),
 3800.00, '1986-11-05', '600444556'),

('50505050A', 'Mario', 'Suárez',
 (SELECT id_miembro FROM Miembro WHERE dni = '50505050A' AND tipo = 'EMPLEADO'),
 2000.00, '1995-02-10', '610111111'),

('50505050B', 'Jorge', 'Resurrección',
 (SELECT id_miembro FROM Miembro WHERE dni = '50505050B' AND tipo = 'EMPLEADO'),
 2200.00, '1992-01-08', '610222222'),

('50505050C', 'Rubén', 'Pardo',
 (SELECT id_miembro FROM Miembro WHERE dni = '50505050C' AND tipo = 'EMPLEADO'),
 1800.00, '1994-10-22', '610333333'),

('50505050D', 'Borja', 'Sainz',
 (SELECT id_miembro FROM Miembro WHERE dni = '50505050D' AND tipo = 'EMPLEADO'),
 1700.00, '2001-02-01', '610444444'),

('50505050E', 'Abel', 'Bretones',
 (SELECT id_miembro FROM Miembro WHERE dni = '50505050E' AND tipo = 'EMPLEADO'),
 1900.00, '2000-05-21', '610555555'),

('50505050F', 'Quentin', 'Braat',
 (SELECT id_miembro FROM Miembro WHERE dni = '50505050F' AND tipo = 'EMPLEADO'),
 2100.00, '1997-07-06', '610666666'),

('50505050G', 'Dani', 'Calvo',
 (SELECT id_miembro FROM Miembro WHERE dni = '50505050G' AND tipo = 'EMPLEADO'),
 2300.00, '1994-04-01', '610777777'),
 
('60606060A', 'Jon', 'Bautista',
 (SELECT id_miembro FROM Miembro WHERE dni = '60606060A' AND tipo = 'EMPLEADO'),
 2000.00, '1995-07-03', '620111111'),

('60606060B', 'Víctor', 'Campuzano',
 (SELECT id_miembro FROM Miembro WHERE dni = '60606060B' AND tipo = 'EMPLEADO'),
 1900.00, '1997-05-31', '620222222'),

('60606060C', 'Luka', 'Romero',
 (SELECT id_miembro FROM Miembro WHERE dni = '60606060C' AND tipo = 'EMPLEADO'),
 2500.00, '2004-11-18', '620333333'),

('60606060D', 'Paulino', 'de la Fuente',
 (SELECT id_miembro FROM Miembro WHERE dni = '60606060D' AND tipo = 'EMPLEADO'),
 2100.00, '1997-06-27', '620444444'),

('60606060E', 'Jimmy', 'G.',
 (SELECT id_miembro FROM Miembro WHERE dni = '60606060E' AND tipo = 'EMPLEADO'),
 1800.00, '1999-03-12', '620555555'),

('60606060F', 'Lucas', 'Ahijado',
 (SELECT id_miembro FROM Miembro WHERE dni = '60606060F' AND tipo = 'EMPLEADO'),
 2200.00, '1995-01-30', '620666666'),

('60606060G', 'Oier', 'Luengo',
 (SELECT id_miembro FROM Miembro WHERE dni = '60606060G' AND tipo = 'EMPLEADO'),
 2000.00, '1996-11-11', '620777777'),

('70707070A', 'Carlos', 'García',
 (SELECT id_miembro FROM Miembro WHERE dni = '70707070A' AND tipo = 'EMPLEADO'),
 45000.00, '1980-05-12', '700111222'),

('70707070B', 'María', 'López',
 (SELECT id_miembro FROM Miembro WHERE dni = '70707070B' AND tipo = 'EMPLEADO'),
 22000.00, '1995-08-23', '700222333'),

('70707070C', 'Roberto', 'Martínez',
 (SELECT id_miembro FROM Miembro WHERE dni = '70707070C' AND tipo = 'EMPLEADO'),
 28000.00, '1988-11-05', '700333444'),

('70707070D', 'Laura', 'Sánchez',
 (SELECT id_miembro FROM Miembro WHERE dni = '70707070D' AND tipo = 'EMPLEADO'),
 20000.00, '1998-02-14', '700444555'),

('70707070E', 'Javier', 'Fernández',
 (SELECT id_miembro FROM Miembro WHERE dni = '70707070E' AND tipo = 'EMPLEADO'),
 32000.00, '1982-07-30', '700555666'),

('70707070F', 'Elena', 'Pérez',
 (SELECT id_miembro FROM Miembro WHERE dni = '70707070F' AND tipo = 'EMPLEADO'),
 19000.00, '1990-09-15', '700666777'),

('70707070G', 'David', 'Gómez',
 (SELECT id_miembro FROM Miembro WHERE dni = '70707070G' AND tipo = 'EMPLEADO'),
 21000.00, '1985-04-20', '700777888'),

('70707070H', 'Ana', 'Ruiz',
 (SELECT id_miembro FROM Miembro WHERE dni = '70707070H' AND tipo = 'EMPLEADO'),
 35000.00, '1987-12-01', '700888999'),

('70707070I', 'Miguel', 'Torres',
 (SELECT id_miembro FROM Miembro WHERE dni = '70707070I' AND tipo = 'EMPLEADO'),
 22000.00, '1996-03-10', '700999000'),

('70707070J', 'Sofía', 'Díaz',
 (SELECT id_miembro FROM Miembro WHERE dni = '70707070J' AND tipo = 'EMPLEADO'),
 20000.00, '1999-06-18', '700000111'),

('70707070K', 'Marcos', 'Vega',
 (SELECT id_miembro FROM Miembro WHERE dni = '70707070K' AND tipo = 'EMPLEADO'),
 21500.00, '1992-04-10', '700000222'),

('70707070L', 'Lucía', 'Molina',
 (SELECT id_miembro FROM Miembro WHERE dni = '70707070L' AND tipo = 'EMPLEADO'),
 21000.00, '1995-11-20', '700000333'),
 
('70707070M', 'Raúl', 'Ortega',
 (SELECT id_miembro FROM Miembro WHERE dni = '70707070M' AND tipo = 'EMPLEADO'),
 19500.00, '1997-03-22', '700000444'),

-- Juveniles Base

('81000001A', 'Hugo', 'Álvarez',
 (SELECT id_miembro FROM Miembro WHERE dni = '81000001A' AND tipo = 'EMPLEADO'),
 1000.00, '2008-01-15', '681000001'),

('81000002B', 'Marcos', 'Fernández',
 (SELECT id_miembro FROM Miembro WHERE dni = '81000002B' AND tipo = 'EMPLEADO'),
 1000.00, '2008-03-20', '681000002'),

('81000003C', 'Adrián', 'Gómez',
 (SELECT id_miembro FROM Miembro WHERE dni = '81000003C' AND tipo = 'EMPLEADO'),
 1000.00, '2008-05-10', '681000003'),

('81000004D', 'Iker', 'López',
 (SELECT id_miembro FROM Miembro WHERE dni = '81000004D' AND tipo = 'EMPLEADO'),
 1000.00, '2009-01-12', '681000004'),

('81000005E', 'Rodrigo', 'Martín',
 (SELECT id_miembro FROM Miembro WHERE dni = '81000005E' AND tipo = 'EMPLEADO'),
 1000.00, '2009-02-18', '681000005'),

('81000006F', 'Álvaro', 'García',
 (SELECT id_miembro FROM Miembro WHERE dni = '81000006F' AND tipo = 'EMPLEADO'),
 1000.00, '2009-04-25', '681000006'),

('81000007G', 'Nicolás', 'Díaz',
 (SELECT id_miembro FROM Miembro WHERE dni = '81000007G' AND tipo = 'EMPLEADO'),
 1000.00, '2009-06-30', '681000007'),

('81000008H', 'Pablo', 'Sánchez',
 (SELECT id_miembro FROM Miembro WHERE dni = '81000008H' AND tipo = 'EMPLEADO'),
 1000.00, '2010-01-10', '681000008'),

('81000009I', 'Samuel', 'Romero',
 (SELECT id_miembro FROM Miembro WHERE dni = '81000009I' AND tipo = 'EMPLEADO'),
 1000.00, '2010-02-14', '681000009'),

('81000010J', 'Diego', 'Navarro',
 (SELECT id_miembro FROM Miembro WHERE dni = '81000010J' AND tipo = 'EMPLEADO'),
 1000.00, '2010-03-22', '681000010'),

('81000011K', 'Darío', 'Benítez',
 (SELECT id_miembro FROM Miembro WHERE dni = '81000011K' AND tipo = 'EMPLEADO'),
 1000.00, '2008-02-14', '681000011'),

('81000012L', 'Joel', 'Cano',
 (SELECT id_miembro FROM Miembro WHERE dni = '81000012L' AND tipo = 'EMPLEADO'),
 1000.00, '2008-06-18', '681000012'),

('81000013M', 'Saúl', 'Vázquez',
 (SELECT id_miembro FROM Miembro WHERE dni = '81000013M' AND tipo = 'EMPLEADO'),
 1000.00, '2008-08-22', '681000013'),

('81000014N', 'Víctor', 'Ramos',
 (SELECT id_miembro FROM Miembro WHERE dni = '81000014N' AND tipo = 'EMPLEADO'),
 1000.00, '2009-01-25', '681000014'),

('81000015O', 'Guillermo', 'Blanco',
 (SELECT id_miembro FROM Miembro WHERE dni = '81000015O' AND tipo = 'EMPLEADO'),
 1000.00, '2009-05-14', '681000015'),

('81000016P', 'Pau', 'Gil',
 (SELECT id_miembro FROM Miembro WHERE dni = '81000016P' AND tipo = 'EMPLEADO'),
 1000.00, '2009-09-03', '681000016'),

('81000017Q', 'Aitor', 'Serrano',
 (SELECT id_miembro FROM Miembro WHERE dni = '81000017Q' AND tipo = 'EMPLEADO'),
 1000.00, '2010-03-12', '681000017'),

('81000018R', 'Rubén', 'Castro',
 (SELECT id_miembro FROM Miembro WHERE dni = '81000018R' AND tipo = 'EMPLEADO'),
 1000.00, '2010-07-19', '681000018'),

-- Cadetes Base

('82000001A', 'Mario', 'Serrano',
 (SELECT id_miembro FROM Miembro WHERE dni = '82000001A' AND tipo = 'EMPLEADO'),
 800.00, '2011-01-15', '682000001'),

('82000002B', 'Daniel', 'Molina',
 (SELECT id_miembro FROM Miembro WHERE dni = '82000002B' AND tipo = 'EMPLEADO'),
 800.00, '2011-02-20', '682000002'),

('82000003C', 'David', 'Morales',
 (SELECT id_miembro FROM Miembro WHERE dni = '82000003C' AND tipo = 'EMPLEADO'),
 800.00, '2011-03-12', '682000003'),

('82000004D', 'Javier', 'Ortega',
 (SELECT id_miembro FROM Miembro WHERE dni = '82000004D' AND tipo = 'EMPLEADO'),
 800.00, '2011-04-18', '682000004'),

('82000005E', 'Alejandro', 'Delgado',
 (SELECT id_miembro FROM Miembro WHERE dni = '82000005E' AND tipo = 'EMPLEADO'),
 800.00, '2011-05-22', '682000005'),

('82000006F', 'Manuel', 'Castro',
 (SELECT id_miembro FROM Miembro WHERE dni = '82000006F' AND tipo = 'EMPLEADO'),
 800.00, '2012-01-10', '682000006'),

('82000007G', 'Rubén', 'Ortiz',
 (SELECT id_miembro FROM Miembro WHERE dni = '82000007G' AND tipo = 'EMPLEADO'),
 800.00, '2012-02-14', '682000007'),

('82000008H', 'Carlos', 'Rubio',
 (SELECT id_miembro FROM Miembro WHERE dni = '82000008H' AND tipo = 'EMPLEADO'),
 800.00, '2012-03-19', '682000008'),

('82000009I', 'Jorge', 'Marín',
 (SELECT id_miembro FROM Miembro WHERE dni = '82000009I' AND tipo = 'EMPLEADO'),
 800.00, '2012-04-25', '682000009'),

('82000010J', 'Iván', 'Sanz',
 (SELECT id_miembro FROM Miembro WHERE dni = '82000010J' AND tipo = 'EMPLEADO'),
 800.00, '2012-05-30', '682000010'),

('82000011K', 'Óscar', 'Mendoza',
 (SELECT id_miembro FROM Miembro WHERE dni = '82000011K' AND tipo = 'EMPLEADO'),
 800.00, '2011-01-20', '682000011'),

('82000012L', 'Jaime', 'Guerrero',
 (SELECT id_miembro FROM Miembro WHERE dni = '82000012L' AND tipo = 'EMPLEADO'),
 800.00, '2011-03-15', '682000012'),

('82000013M', 'Gabriel', 'Reyes',
 (SELECT id_miembro FROM Miembro WHERE dni = '82000013M' AND tipo = 'EMPLEADO'),
 800.00, '2011-06-10', '682000013'),

('82000014N', 'Marcos', 'Cortes',
 (SELECT id_miembro FROM Miembro WHERE dni = '82000014N' AND tipo = 'EMPLEADO'),
 800.00, '2011-08-05', '682000014'),

('82000015O', 'Lucas', 'Paredes',
 (SELECT id_miembro FROM Miembro WHERE dni = '82000015O' AND tipo = 'EMPLEADO'),
 800.00, '2012-02-12', '682000015'),

('82000016P', 'Adrián', 'Suárez',
 (SELECT id_miembro FROM Miembro WHERE dni = '82000016P' AND tipo = 'EMPLEADO'),
 800.00, '2012-04-18', '682000016'),

('82000017Q', 'Eric', 'Vargas',
 (SELECT id_miembro FROM Miembro WHERE dni = '82000017Q' AND tipo = 'EMPLEADO'),
 800.00, '2012-07-22', '682000017'),

('82000018R', 'Samuel', 'Lara',
 (SELECT id_miembro FROM Miembro WHERE dni = '82000018R' AND tipo = 'EMPLEADO'),
 800.00, '2012-09-11', '682000018'),

-- Infantiles Base

('83000001A', 'Gonzalo', 'Iglesias',
 (SELECT id_miembro FROM Miembro WHERE dni = '83000001A' AND tipo = 'EMPLEADO'),
 600.00, '2013-01-15', '683000001'),

('83000002B', 'Héctor', 'Medina',
 (SELECT id_miembro FROM Miembro WHERE dni = '83000002B' AND tipo = 'EMPLEADO'),
 600.00, '2013-02-20', '683000002'),

('83000003C', 'Guillermo', 'Cortés',
 (SELECT id_miembro FROM Miembro WHERE dni = '83000003C' AND tipo = 'EMPLEADO'),
 600.00, '2013-03-11', '683000003'),

('83000004D', 'Jaime', 'Castillo',
 (SELECT id_miembro FROM Miembro WHERE dni = '83000004D' AND tipo = 'EMPLEADO'),
 600.00, '2013-04-16', '683000004'),

('83000005E', 'Raúl', 'Santos',
 (SELECT id_miembro FROM Miembro WHERE dni = '83000005E' AND tipo = 'EMPLEADO'),
 600.00, '2013-05-21', '683000005'),

('83000006F', 'Víctor', 'Lozano',
 (SELECT id_miembro FROM Miembro WHERE dni = '83000006F' AND tipo = 'EMPLEADO'),
 600.00, '2014-01-12', '683000006'),

('83000007G', 'Martín', 'Guerrero',
 (SELECT id_miembro FROM Miembro WHERE dni = '83000007G' AND tipo = 'EMPLEADO'),
 600.00, '2014-02-18', '683000007'),

('83000008H', 'César', 'Cano',
 (SELECT id_miembro FROM Miembro WHERE dni = '83000008H' AND tipo = 'EMPLEADO'),
 600.00, '2014-03-24', '683000008'),

('83000009I', 'Ángel', 'Prieto',
 (SELECT id_miembro FROM Miembro WHERE dni = '83000009I' AND tipo = 'EMPLEADO'),
 600.00, '2014-04-09', '683000009'),

('83000010J', 'Leo', 'Méndez',
 (SELECT id_miembro FROM Miembro WHERE dni = '83000010J' AND tipo = 'EMPLEADO'),
 600.00, '2014-05-14', '683000010'),

('83000011K', 'Ismael', 'Medina',
 (SELECT id_miembro FROM Miembro WHERE dni = '83000011K' AND tipo = 'EMPLEADO'),
 600.00, '2013-01-22', '683000011'),

('83000012L', 'Bruno', 'Navas',
 (SELECT id_miembro FROM Miembro WHERE dni = '83000012L' AND tipo = 'EMPLEADO'),
 600.00, '2013-03-30', '683000012'),

('83000013M', 'Fabián', 'Rojas',
 (SELECT id_miembro FROM Miembro WHERE dni = '83000013M' AND tipo = 'EMPLEADO'),
 600.00, '2013-05-18', '683000013'),

('83000014N', 'Oliver', 'Santana',
 (SELECT id_miembro FROM Miembro WHERE dni = '83000014N' AND tipo = 'EMPLEADO'),
 600.00, '2013-08-14', '683000014'),

('83000015O', 'Nicolás', 'Aguilar',
 (SELECT id_miembro FROM Miembro WHERE dni = '83000015O' AND tipo = 'EMPLEADO'),
 600.00, '2014-02-10', '683000015'),

('83000016P', 'Mateo', 'Bravo',
 (SELECT id_miembro FROM Miembro WHERE dni = '83000016P' AND tipo = 'EMPLEADO'),
 600.00, '2014-04-20', '683000016'),

('83000017Q', 'Daniel', 'Pacheco',
 (SELECT id_miembro FROM Miembro WHERE dni = '83000017Q' AND tipo = 'EMPLEADO'),
 600.00, '2014-06-15', '683000017'),

('83000018R', 'Hugo', 'Morán',
 (SELECT id_miembro FROM Miembro WHERE dni = '83000018R' AND tipo = 'EMPLEADO'),
 600.00, '2014-09-01', '683000018'),

-- Alevines Base

('84000001A', 'Enzo', 'Cruz',
 (SELECT id_miembro FROM Miembro WHERE dni = '84000001A' AND tipo = 'EMPLEADO'),
 500.00, '2015-01-10', '684000001'),

('84000002B', 'Bruno', 'Calvo',
 (SELECT id_miembro FROM Miembro WHERE dni = '84000002B' AND tipo = 'EMPLEADO'),
 500.00, '2015-02-15', '684000002'),

('84000003C', 'Oliver', 'Gallego',
 (SELECT id_miembro FROM Miembro WHERE dni = '84000003C' AND tipo = 'EMPLEADO'),
 500.00, '2015-03-20', '684000003'),

('84000004D', 'Mateo', 'Vidal',
 (SELECT id_miembro FROM Miembro WHERE dni = '84000004D' AND tipo = 'EMPLEADO'),
 500.00, '2015-04-25', '684000004'),

('84000005E', 'Lucas', 'León',
 (SELECT id_miembro FROM Miembro WHERE dni = '84000005E' AND tipo = 'EMPLEADO'),
 500.00, '2015-05-30', '684000005'),

('84000006F', 'Hugo', 'Herrera',
 (SELECT id_miembro FROM Miembro WHERE dni = '84000006F' AND tipo = 'EMPLEADO'),
 500.00, '2016-01-14', '684000006'),

('84000007G', 'Dylan', 'Márquez',
 (SELECT id_miembro FROM Miembro WHERE dni = '84000007G' AND tipo = 'EMPLEADO'),
 500.00, '2016-02-19', '684000007'),

('84000008H', 'Thiago', 'Peña',
 (SELECT id_miembro FROM Miembro WHERE dni = '84000008H' AND tipo = 'EMPLEADO'),
 500.00, '2016-03-23', '684000008'),

('84000009I', 'Gael', 'Flores',
 (SELECT id_miembro FROM Miembro WHERE dni = '84000009I' AND tipo = 'EMPLEADO'),
 500.00, '2016-04-28', '684000009'),

('84000010J', 'Ian', 'Cabrera',
 (SELECT id_miembro FROM Miembro WHERE dni = '84000010J' AND tipo = 'EMPLEADO'),
 500.00, '2016-05-15', '684000010'),

('84000011K', 'Alonso', 'Valero',
 (SELECT id_miembro FROM Miembro WHERE dni = '84000011K' AND tipo = 'EMPLEADO'),
 500.00, '2015-01-18', '684000011'),

('84000012L', 'Marcos', 'Cifuentes',
 (SELECT id_miembro FROM Miembro WHERE dni = '84000012L' AND tipo = 'EMPLEADO'),
 500.00, '2015-03-25', '684000012'),

('84000013M', 'Biel', 'Carreño',
 (SELECT id_miembro FROM Miembro WHERE dni = '84000013M' AND tipo = 'EMPLEADO'),
 500.00, '2015-06-12', '684000013'),

('84000014N', 'Rodrigo', 'Pallarés',
 (SELECT id_miembro FROM Miembro WHERE dni = '84000014N' AND tipo = 'EMPLEADO'),
 500.00, '2015-08-20', '684000014'),

('84000015O', 'Leo', 'Salas',
 (SELECT id_miembro FROM Miembro WHERE dni = '84000015O' AND tipo = 'EMPLEADO'),
 500.00, '2016-02-14', '684000015'),

('84000016P', 'Iker', 'Soler',
 (SELECT id_miembro FROM Miembro WHERE dni = '84000016P' AND tipo = 'EMPLEADO'),
 500.00, '2016-04-10', '684000016'),

('84000017Q', 'Alex', 'Moya',
 (SELECT id_miembro FROM Miembro WHERE dni = '84000017Q' AND tipo = 'EMPLEADO'),
 500.00, '2016-07-05', '684000017'),

('84000018R', 'Luca', 'Bermejo',
 (SELECT id_miembro FROM Miembro WHERE dni = '84000018R' AND tipo = 'EMPLEADO'),
 500.00, '2016-09-15', '684000018'),

-- Benjamines Base

('85000001A', 'Eric', 'Campos',
 (SELECT id_miembro FROM Miembro WHERE dni = '85000001A' AND tipo = 'EMPLEADO'),
 400.00, '2017-01-12', '685000001'),

('85000002B', 'Luca', 'Vega',
 (SELECT id_miembro FROM Miembro WHERE dni = '85000002B' AND tipo = 'EMPLEADO'),
 400.00, '2017-02-17', '685000002'),

('85000003C', 'Liam', 'Fuentes',
 (SELECT id_miembro FROM Miembro WHERE dni = '85000003C' AND tipo = 'EMPLEADO'),
 400.00, '2017-03-22', '685000003'),

('85000004D', 'Noah', 'Carrasco',
 (SELECT id_miembro FROM Miembro WHERE dni = '85000004D' AND tipo = 'EMPLEADO'),
 400.00, '2017-04-27', '685000004'),

('85000005E', 'Marc', 'Díez',
 (SELECT id_miembro FROM Miembro WHERE dni = '85000005E' AND tipo = 'EMPLEADO'),
 400.00, '2017-05-18', '685000005'),

('85000006F', 'Pau', 'Caballero',
 (SELECT id_miembro FROM Miembro WHERE dni = '85000006F' AND tipo = 'EMPLEADO'),
 400.00, '2018-01-11', '685000006'),

('85000007G', 'Biel', 'Reyes',
 (SELECT id_miembro FROM Miembro WHERE dni = '85000007G' AND tipo = 'EMPLEADO'),
 400.00, '2018-02-16', '685000007'),

('85000008H', 'Nil', 'Nieto',
 (SELECT id_miembro FROM Miembro WHERE dni = '85000008H' AND tipo = 'EMPLEADO'),
 400.00, '2018-03-21', '685000008'),

('85000009I', 'Pol', 'Aguilar',
 (SELECT id_miembro FROM Miembro WHERE dni = '85000009I' AND tipo = 'EMPLEADO'),
 400.00, '2018-04-26', '685000009'),

('85000010J', 'Arnau', 'Pascual',
 (SELECT id_miembro FROM Miembro WHERE dni = '85000010J' AND tipo = 'EMPLEADO'),
 400.00, '2018-05-31', '685000010'),

('85000011K', 'Jan', 'Calero',
 (SELECT id_miembro FROM Miembro WHERE dni = '85000011K' AND tipo = 'EMPLEADO'),
 400.00, '2017-01-20', '685000011'),

('85000012L', 'Teo', 'Bernal',
 (SELECT id_miembro FROM Miembro WHERE dni = '85000012L' AND tipo = 'EMPLEADO'),
 400.00, '2017-03-15', '685000012'),

('85000013M', 'Max', 'Gimeno',
 (SELECT id_miembro FROM Miembro WHERE dni = '85000013M' AND tipo = 'EMPLEADO'),
 400.00, '2017-05-22', '685000013'),

('85000014N', 'Martí', 'Roldán',
 (SELECT id_miembro FROM Miembro WHERE dni = '85000014N' AND tipo = 'EMPLEADO'),
 400.00, '2017-08-10', '685000014'),

('85000015O', 'Pol', 'Esteban',
 (SELECT id_miembro FROM Miembro WHERE dni = '85000015O' AND tipo = 'EMPLEADO'),
 400.00, '2018-02-18', '685000015'),

('85000016P', 'Roc', 'Chaves',
 (SELECT id_miembro FROM Miembro WHERE dni = '85000016P' AND tipo = 'EMPLEADO'),
 400.00, '2018-04-12', '685000016'),

('85000017Q', 'Nil', 'Montes',
 (SELECT id_miembro FROM Miembro WHERE dni = '85000017Q' AND tipo = 'EMPLEADO'),
 400.00, '2018-06-25', '685000017'),

('85000018R', 'Unai', 'Casas',
 (SELECT id_miembro FROM Miembro WHERE dni = '85000018R' AND tipo = 'EMPLEADO'),
 400.00, '2018-09-08', '685000018'),

-- Prebenjamines Base

('86000001A', 'Teo', 'Santana',
 (SELECT id_miembro FROM Miembro WHERE dni = '86000001A' AND tipo = 'EMPLEADO'),
 300.00, '2019-01-10', '686000001'),

('86000002B', 'Jan', 'Herrero',
 (SELECT id_miembro FROM Miembro WHERE dni = '86000002B' AND tipo = 'EMPLEADO'),
 300.00, '2019-02-15', '686000002'),

('86000003C', 'Alex', 'Lorenzo',
 (SELECT id_miembro FROM Miembro WHERE dni = '86000003C' AND tipo = 'EMPLEADO'),
 300.00, '2019-03-20', '686000003'),

('86000004D', 'Jon', 'Montero',
 (SELECT id_miembro FROM Miembro WHERE dni = '86000004D' AND tipo = 'EMPLEADO'),
 300.00, '2019-04-25', '686000004'),

('86000005E', 'Max', 'Hidalgo',
 (SELECT id_miembro FROM Miembro WHERE dni = '86000005E' AND tipo = 'EMPLEADO'),
 300.00, '2019-05-30', '686000005'),

('86000006F', 'Roc', 'Giménez',
 (SELECT id_miembro FROM Miembro WHERE dni = '86000006F' AND tipo = 'EMPLEADO'),
 300.00, '2020-01-12', '686000006'),

('86000007G', 'Martí', 'Ibáñez',
 (SELECT id_miembro FROM Miembro WHERE dni = '86000007G' AND tipo = 'EMPLEADO'),
 300.00, '2020-02-18', '686000007'),

('86000008H', 'Aleix', 'Ferrer',
 (SELECT id_miembro FROM Miembro WHERE dni = '86000008H' AND tipo = 'EMPLEADO'),
 300.00, '2020-03-24', '686000008'),

('86000009I', 'Brais', 'Durán',
 (SELECT id_miembro FROM Miembro WHERE dni = '86000009I' AND tipo = 'EMPLEADO'),
 300.00, '2020-04-19', '686000009'),

('86000010J', 'Unai', 'Santiago',
 (SELECT id_miembro FROM Miembro WHERE dni = '86000010J' AND tipo = 'EMPLEADO'),
 300.00, '2020-05-15', '686000010'),

('86000011K', 'Brais', 'Salguero',
 (SELECT id_miembro FROM Miembro WHERE dni = '86000011K' AND tipo = 'EMPLEADO'),
 300.00, '2019-01-15', '686000011'),

('86000012L', 'Aleix', 'Vergara',
 (SELECT id_miembro FROM Miembro WHERE dni = '86000012L' AND tipo = 'EMPLEADO'),
 300.00, '2019-03-18', '686000012'),

('86000013M', 'Enzo', 'Noguera',
 (SELECT id_miembro FROM Miembro WHERE dni = '86000013M' AND tipo = 'EMPLEADO'),
 300.00, '2019-05-20', '686000013'),

('86000014N', 'Gael', 'Pineda',
 (SELECT id_miembro FROM Miembro WHERE dni = '86000014N' AND tipo = 'EMPLEADO'),
 300.00, '2019-08-12', '686000014'),

('86000015O', 'Thiago', 'Godoy',
 (SELECT id_miembro FROM Miembro WHERE dni = '86000015O' AND tipo = 'EMPLEADO'),
 300.00, '2020-02-14', '686000015'),

('86000016P', 'Noah', 'Beltrán',
 (SELECT id_miembro FROM Miembro WHERE dni = '86000016P' AND tipo = 'EMPLEADO'),
 300.00, '2020-04-16', '686000016'),

('86000017Q', 'Liam', 'Alcaide',
 (SELECT id_miembro FROM Miembro WHERE dni = '86000017Q' AND tipo = 'EMPLEADO'),
 300.00, '2020-06-22', '686000017'),

('86000018R', 'Eric', 'Castaño',
 (SELECT id_miembro FROM Miembro WHERE dni = '86000018R' AND tipo = 'EMPLEADO'),
 300.00, '2020-09-10', '686000018'),

-- Técnicos adicionales Base

('91000001A', 'Raúl', 'Hernández',
 (SELECT id_miembro FROM Miembro WHERE dni = '91000001A' AND tipo = 'EMPLEADO'),
 2100.00, '1984-03-12', '691000001'),

('91000002B', 'Marcos', 'Iglesias',
 (SELECT id_miembro FROM Miembro WHERE dni = '91000002B' AND tipo = 'EMPLEADO'),
 1950.00, '1988-07-25', '691000002'),

('91000003C', 'Adrián', 'Cano',
 (SELECT id_miembro FROM Miembro WHERE dni = '91000003C' AND tipo = 'EMPLEADO'),
 2200.00, '1982-11-14', '691000003'),

('91000004D', 'David', 'Giménez',
 (SELECT id_miembro FROM Miembro WHERE dni = '91000004D' AND tipo = 'EMPLEADO'),
 1900.00, '1991-05-09', '691000004'),

('91000005E', 'Pablo', 'Vidal',
 (SELECT id_miembro FROM Miembro WHERE dni = '91000005E' AND tipo = 'EMPLEADO'),
 2300.00, '1986-09-30', '691000005'),

('91000006F', 'Fernando', 'Romero',
 (SELECT id_miembro FROM Miembro WHERE dni = '91000006F' AND tipo = 'EMPLEADO'),
 2050.00, '1989-01-17', '691000006'),

('91000007G', 'Javier', 'Santos',
 (SELECT id_miembro FROM Miembro WHERE dni = '91000007G' AND tipo = 'EMPLEADO'),
 2150.00, '1985-06-22', '691000007'),

('91000008H', 'Álvaro', 'Morales',
 (SELECT id_miembro FROM Miembro WHERE dni = '91000008H' AND tipo = 'EMPLEADO'),
 2000.00, '1993-10-05', '691000008'),

('91000009I', 'Gonzalo', 'Molina',
 (SELECT id_miembro FROM Miembro WHERE dni = '91000009I' AND tipo = 'EMPLEADO'),
 2250.00, '1980-04-18', '691000009'),

('91000010J', 'Santiago', 'Delgado',
 (SELECT id_miembro FROM Miembro WHERE dni = '91000010J' AND tipo = 'EMPLEADO'),
 1950.00, '1995-12-08', '691000010'),

-- Nuevos entrenadores Base

('92000001A', 'Álvaro', 'Cervera',
 (SELECT id_miembro FROM Miembro WHERE dni = '92000001A' AND tipo = 'EMPLEADO'),
 5000.00, '1975-09-20', '692000001'),

('92000002B', 'Roberto', 'Perera',
 (SELECT id_miembro FROM Miembro WHERE dni = '92000002B' AND tipo = 'EMPLEADO'),
 3500.00, '1980-04-12', '692000002'),

('92000003C', 'Jaime', 'Álvarez',
 (SELECT id_miembro FROM Miembro WHERE dni = '92000003C' AND tipo = 'EMPLEADO'),
 3000.00, '1986-02-28', '692000003'),

('92000004D', 'Andrés', 'Vallina',
 (SELECT id_miembro FROM Miembro WHERE dni = '92000004D' AND tipo = 'EMPLEADO'),
 2500.00, '1988-10-15', '692000004'),

-- Jugadores equipo 1 Base

('93000001A', 'Carlos', 'Martínez',
 (SELECT id_miembro FROM Miembro WHERE dni = '93000001A' AND tipo = 'EMPLEADO'),
 2800.00, '1998-04-12', '693000001'),

('93000002B', 'David', 'Costas',
 (SELECT id_miembro FROM Miembro WHERE dni = '93000002B' AND tipo = 'EMPLEADO'),
 3000.00, '1995-03-26', '693000002'),

('93000003C', 'Dani', 'Calvo',
 (SELECT id_miembro FROM Miembro WHERE dni = '93000003C' AND tipo = 'EMPLEADO'),
 2900.00, '1994-04-01', '693000003'),

('93000004D', 'Rodri', 'Tarín',
 (SELECT id_miembro FROM Miembro WHERE dni = '93000004D' AND tipo = 'EMPLEADO'),
 2600.00, '1996-07-05', '693000004'),

('93000005E', 'Lucas', 'Ahijado',
 (SELECT id_miembro FROM Miembro WHERE dni = '93000005E' AND tipo = 'EMPLEADO'),
 2400.00, '1995-01-30', '693000005'),

('93000006F', 'Luismi', 'Sánchez',
 (SELECT id_miembro FROM Miembro WHERE dni = '93000006F' AND tipo = 'EMPLEADO'),
 2700.00, '1992-05-05', '693000006'),

('93000007G', 'Víctor', 'Camarasa',
 (SELECT id_miembro FROM Miembro WHERE dni = '93000007G' AND tipo = 'EMPLEADO'),
 3100.00, '1994-05-28', '693000007'),

('93000008H', 'Hugo', 'Rama',
 (SELECT id_miembro FROM Miembro WHERE dni = '93000008H' AND tipo = 'EMPLEADO'),
 2500.00, '1996-11-22', '693000008'),

('93000009I', 'Viti', 'Rozada',
 (SELECT id_miembro FROM Miembro WHERE dni = '93000009I' AND tipo = 'EMPLEADO'),
 2600.00, '1997-09-16', '693000009'),

('93000010J', 'Masca', 'Gómez',
 (SELECT id_miembro FROM Miembro WHERE dni = '93000010J' AND tipo = 'EMPLEADO'),
 2300.00, '2000-07-10', '693000010'),

-- Jugadores equipo 2 Base

('94000001A', 'Marco', 'Suárez',
 (SELECT id_miembro FROM Miembro WHERE dni = '94000001A' AND tipo = 'EMPLEADO'),
 1500.00, '2004-06-15', '694000001'),

('94000002B', 'Charbel', 'Gómez',
 (SELECT id_miembro FROM Miembro WHERE dni = '94000002B' AND tipo = 'EMPLEADO'),
 1400.00, '2004-01-20', '694000002'),

('94000003C', 'Jaime', 'Vázquez',
 (SELECT id_miembro FROM Miembro WHERE dni = '94000003C' AND tipo = 'EMPLEADO'),
 1400.00, '2005-02-14', '694000003'),

('94000004D', 'Osky', 'Menéndez',
 (SELECT id_miembro FROM Miembro WHERE dni = '94000004D' AND tipo = 'EMPLEADO'),
 1300.00, '2004-08-30', '694000004'),

('94000005E', 'Yayo', 'González',
 (SELECT id_miembro FROM Miembro WHERE dni = '94000005E' AND tipo = 'EMPLEADO'),
 1600.00, '2004-07-18', '694000005'),

('94000006F', 'Víctor', 'Blanco',
 (SELECT id_miembro FROM Miembro WHERE dni = '94000006F' AND tipo = 'EMPLEADO'),
 1400.00, '2003-04-10', '694000006'),

('94000007G', 'Nacho', 'Estrada',
 (SELECT id_miembro FROM Miembro WHERE dni = '94000007G' AND tipo = 'EMPLEADO'),
 1350.00, '2004-11-25', '694000007'),

('94000008H', 'Mario', 'Fuente',
 (SELECT id_miembro FROM Miembro WHERE dni = '94000008H' AND tipo = 'EMPLEADO'),
 1500.00, '2004-03-08', '694000008'),

('94000009I', 'Enric', 'Baquero',
 (SELECT id_miembro FROM Miembro WHERE dni = '94000009I' AND tipo = 'EMPLEADO'),
 1450.00, '2002-09-12', '694000009'),

('94000010J', 'Pelayo', 'Rey',
 (SELECT id_miembro FROM Miembro WHERE dni = '94000010J' AND tipo = 'EMPLEADO'),
 1350.00, '2004-05-19', '694000010'),

-- Jugadores adicionales Base

('95000001A', 'Adrián', 'López',
 (SELECT id_miembro FROM Miembro WHERE dni = '95000001A' AND tipo = 'EMPLEADO'),
 2200.00, '1998-02-10', '695000001'),

('95000002B', 'Cristian', 'Rivera',
 (SELECT id_miembro FROM Miembro WHERE dni = '95000002B' AND tipo = 'EMPLEADO'),
 2300.00, '1997-07-09', '695000002'),

('95000003C', 'Carlos', 'Dotor',
 (SELECT id_miembro FROM Miembro WHERE dni = '95000003C' AND tipo = 'EMPLEADO'),
 2100.00, '2001-03-15', '695000003'),

('95000004D', 'Sebas', 'Moyano',
 (SELECT id_miembro FROM Miembro WHERE dni = '95000004D' AND tipo = 'EMPLEADO'),
 2400.00, '1997-03-23', '695000004'),

('95000005E', 'Alemao', 'Silva',
 (SELECT id_miembro FROM Miembro WHERE dni = '95000005E' AND tipo = 'EMPLEADO'),
 2500.00, '1998-04-01', '695000005'),

('95000006F', 'Paulino', 'Guerra',
 (SELECT id_miembro FROM Miembro WHERE dni = '95000006F' AND tipo = 'EMPLEADO'),
 2200.00, '1997-06-27', '695000006'),

('95000007G', 'Álex', 'Millán',
 (SELECT id_miembro FROM Miembro WHERE dni = '95000007G' AND tipo = 'EMPLEADO'),
 2100.00, '1999-11-07', '695000007'),

('95000008H', 'Ilyas', 'Chaira',
 (SELECT id_miembro FROM Miembro WHERE dni = '95000008H' AND tipo = 'EMPLEADO'),
 2000.00, '2001-02-02', '695000008'),

('95000009I', 'Rahim', 'Alhassan',
 (SELECT id_miembro FROM Miembro WHERE dni = '95000009I' AND tipo = 'EMPLEADO'),
 2100.00, '2002-04-26', '695000009'),

('95000010J', 'Kwasi', 'Sibo',
 (SELECT id_miembro FROM Miembro WHERE dni = '95000010J' AND tipo = 'EMPLEADO'),
 2200.00, '1998-06-24', '695000010');

--------------------------------------------------------------------------------
-- 7. ROL EMPLEADOS (Deportivos y No Deportivos)
--------------------------------------------------------------------------------
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('11111111A', 'JUGADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('22222222B', 'JUGADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('33333333C', 'ENTRENADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('66666666F', 'ENTRENADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('44444444D', 'TECNICO_ADICIONAL');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('55555555E', 'TECNICO_ADICIONAL');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('77777777G', 'JUGADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('88888888H', 'JUGADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('99999999I', 'JUGADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('12345678J', 'JUGADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('87654321K', 'JUGADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('11223344L', 'JUGADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('55667788M', 'JUGADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('99887766N', 'JUGADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('33445566O', 'JUGADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('77889900P', 'JUGADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('10101010X', 'ENTRENADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('20202020Y', 'ENTRENADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('30303030Z', 'ENTRENADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('40404040W', 'ENTRENADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('50505050A', 'JUGADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('50505050B', 'JUGADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('50505050C', 'JUGADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('50505050D', 'JUGADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('50505050E', 'JUGADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('50505050F', 'JUGADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('50505050G', 'JUGADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('60606060A', 'JUGADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('60606060B', 'JUGADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('60606060C', 'JUGADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('60606060D', 'JUGADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('60606060E', 'JUGADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('60606060F', 'JUGADOR');
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES ('60606060G', 'JUGADOR');

-- Jugadores Base (Juveniles, Cadetes, Infantiles, Alevines, Benjamines, Prebenjamines)
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES
('81000001A', 'JUGADOR'), ('81000002B', 'JUGADOR'), ('81000003C', 'JUGADOR'), ('81000004D', 'JUGADOR'), ('81000005E', 'JUGADOR'), ('81000006F', 'JUGADOR'), ('81000007G', 'JUGADOR'), ('81000008H', 'JUGADOR'), ('81000009I', 'JUGADOR'), ('81000010J', 'JUGADOR'),
('81000011K', 'JUGADOR'), ('81000012L', 'JUGADOR'), ('81000013M', 'JUGADOR'), ('81000014N', 'JUGADOR'), ('81000015O', 'JUGADOR'), ('81000016P', 'JUGADOR'), ('81000017Q', 'JUGADOR'), ('81000018R', 'JUGADOR'),
('82000001A', 'JUGADOR'), ('82000002B', 'JUGADOR'), ('82000003C', 'JUGADOR'), ('82000004D', 'JUGADOR'), ('82000005E', 'JUGADOR'), ('82000006F', 'JUGADOR'), ('82000007G', 'JUGADOR'), ('82000008H', 'JUGADOR'), ('82000009I', 'JUGADOR'), ('82000010J', 'JUGADOR'),
('82000011K', 'JUGADOR'), ('82000012L', 'JUGADOR'), ('82000013M', 'JUGADOR'), ('82000014N', 'JUGADOR'), ('82000015O', 'JUGADOR'), ('82000016P', 'JUGADOR'), ('82000017Q', 'JUGADOR'), ('82000018R', 'JUGADOR'),
('83000001A', 'JUGADOR'), ('83000002B', 'JUGADOR'), ('83000003C', 'JUGADOR'), ('83000004D', 'JUGADOR'), ('83000005E', 'JUGADOR'), ('83000006F', 'JUGADOR'), ('83000007G', 'JUGADOR'), ('83000008H', 'JUGADOR'), ('83000009I', 'JUGADOR'), ('83000010J', 'JUGADOR'),
('83000011K', 'JUGADOR'), ('83000012L', 'JUGADOR'), ('83000013M', 'JUGADOR'), ('83000014N', 'JUGADOR'), ('83000015O', 'JUGADOR'), ('83000016P', 'JUGADOR'), ('83000017Q', 'JUGADOR'), ('83000018R', 'JUGADOR'),
('84000001A', 'JUGADOR'), ('84000002B', 'JUGADOR'), ('84000003C', 'JUGADOR'), ('84000004D', 'JUGADOR'), ('84000005E', 'JUGADOR'), ('84000006F', 'JUGADOR'), ('84000007G', 'JUGADOR'), ('84000008H', 'JUGADOR'), ('84000009I', 'JUGADOR'), ('84000010J', 'JUGADOR'),
('84000011K', 'JUGADOR'), ('84000012L', 'JUGADOR'), ('84000013M', 'JUGADOR'), ('84000014N', 'JUGADOR'), ('84000015O', 'JUGADOR'), ('84000016P', 'JUGADOR'), ('84000017Q', 'JUGADOR'), ('84000018R', 'JUGADOR'),
('85000001A', 'JUGADOR'), ('85000002B', 'JUGADOR'), ('85000003C', 'JUGADOR'), ('85000004D', 'JUGADOR'), ('85000005E', 'JUGADOR'), ('85000006F', 'JUGADOR'), ('85000007G', 'JUGADOR'), ('85000008H', 'JUGADOR'), ('85000009I', 'JUGADOR'), ('85000010J', 'JUGADOR'),
('85000011K', 'JUGADOR'), ('85000012L', 'JUGADOR'), ('85000013M', 'JUGADOR'), ('85000014N', 'JUGADOR'), ('85000015O', 'JUGADOR'), ('85000016P', 'JUGADOR'), ('85000017Q', 'JUGADOR'), ('85000018R', 'JUGADOR'),
('86000001A', 'JUGADOR'), ('86000002B', 'JUGADOR'), ('86000003C', 'JUGADOR'), ('86000004D', 'JUGADOR'), ('86000005E', 'JUGADOR'), ('86000006F', 'JUGADOR'), ('86000007G', 'JUGADOR'), ('86000008H', 'JUGADOR'), ('86000009I', 'JUGADOR'), ('86000010J', 'JUGADOR'),
('86000011K', 'JUGADOR'), ('86000012L', 'JUGADOR'), ('86000013M', 'JUGADOR'), ('86000014N', 'JUGADOR'), ('86000015O', 'JUGADOR'), ('86000016P', 'JUGADOR'), ('86000017Q', 'JUGADOR'), ('86000018R', 'JUGADOR');

-- Técnicos adicionales
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES
('91000001A', 'TECNICO_ADICIONAL'), ('91000002B', 'TECNICO_ADICIONAL'), ('91000003C', 'TECNICO_ADICIONAL'), ('91000004D', 'TECNICO_ADICIONAL'), ('91000005E', 'TECNICO_ADICIONAL'), 
('91000006F', 'TECNICO_ADICIONAL'), ('91000007G', 'TECNICO_ADICIONAL'), ('91000008H', 'TECNICO_ADICIONAL'), ('91000009I', 'TECNICO_ADICIONAL'), ('91000010J', 'TECNICO_ADICIONAL'),
('95000001A', 'JUGADOR'), ('95000002B', 'JUGADOR'), ('95000003C', 'JUGADOR'), ('95000004D', 'JUGADOR'), ('95000005E', 'JUGADOR'), 
('95000006F', 'JUGADOR'), ('95000007G', 'JUGADOR'), ('95000008H', 'JUGADOR'), ('95000009I', 'JUGADOR'), ('95000010J', 'JUGADOR');

-- Empleados No Deportivos
INSERT INTO "EmpleadoNoDeportivo" ("dni", "posicion") VALUES 
('70707070A', 'GERENTE'),
('70707070B', 'VENDEDOR_DE_ENTRADAS'),
('70707070C', 'ENCARGADO_DE_TIENDA'),
('70707070D', 'EMPLEADO_DE_TIENDA'),
('70707070E', 'GESTOR_DE_INSTALACIONES'),
('70707070F', 'JARDINERIA'),
('70707070G', 'COCINA'),
('70707070H', 'DIRECTOR_DE_COMUNICACIONES'),
('70707070I', 'VENDEDOR_DE_ENTRADAS'),
('70707070J', 'EMPLEADO_DE_TIENDA'),
('70707070K', 'JARDINERIA'),
('70707070L', 'MEDICO'),
('70707070M', 'EMPLEADO_DE_TIENDA');

INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES
('92000001A', 'ENTRENADOR'), ('92000002B', 'ENTRENADOR'),
('92000003C', 'ENTRENADOR'), ('92000004D', 'ENTRENADOR');

-- Jugadores equipo 1
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES
('93000001A', 'JUGADOR'), ('93000002B', 'JUGADOR'), ('93000003C', 'JUGADOR'),
('93000004D', 'JUGADOR'), ('93000005E', 'JUGADOR'), ('93000006F', 'JUGADOR'),
('93000007G', 'JUGADOR'), ('93000008H', 'JUGADOR'), ('93000009I', 'JUGADOR'),
('93000010J', 'JUGADOR');

-- Jugadores equipo 2
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion") VALUES
('94000001A', 'JUGADOR'), ('94000002B', 'JUGADOR'), ('94000003C', 'JUGADOR'),
('94000004D', 'JUGADOR'), ('94000005E', 'JUGADOR'), ('94000006F', 'JUGADOR'),
('94000007G', 'JUGADOR'), ('94000008H', 'JUGADOR'), ('94000009I', 'JUGADOR'),
('94000010J', 'JUGADOR');

--------------------------------------------------------------------------------
-- 8. HORARIOS, INSTALACIONES, RESERVAS Y OTROS
--------------------------------------------------------------------------------
INSERT INTO "HorarioPeriodico" ("dni_empleado", "dia_semana", "hora_inicio", "hora_fin") VALUES 
('70707070F', 1, '08:00', '16:00'), ('70707070F', 2, '08:00', '16:00'), ('70707070F', 3, '08:00', '16:00'), ('70707070F', 4, '08:00', '16:00'), ('70707070F', 5, '08:00', '16:00'),
('70707070K', 1, '08:00', '16:00'), ('70707070K', 2, '08:00', '16:00'), ('70707070K', 3, '08:00', '16:00'), ('70707070K', 4, '08:00', '16:00'), ('70707070K', 5, '08:00', '16:00'),
('70707070L', 1, '08:00', '16:00'), ('70707070L', 2, '08:00', '16:00'), ('70707070L', 3, '08:00', '16:00'), ('70707070L', 4, '08:00', '16:00'), ('70707070L', 5, '08:00', '16:00');

INSERT INTO "FranjaHoraria" ("dni_jugador", "fecha", "hora_inicio", "hora_fin") VALUES 
('11111111A', '2026-10-23', '10:00:00', '11:00:00'),
('11111111A', '2026-10-24', '12:00:00', '13:00:00');

INSERT INTO "Entrevista" ("id_franja","nombre_medio") VALUES 
(1, "Mundo Deportivo"),
(2, "Marca");

INSERT INTO "Entrenamiento" ("fecha", "hora_inicio", "hora_fin", "id_equipo", "id_instalacion") VALUES 
('2026-10-21', '16:00:00', '18:00:00', 1, 1),
('2026-10-27', '17:00:00', '19:00:00', 1, 1);

insert into Instalacion (nombre) values ('Campo de fútbol 1');
insert into Instalacion (nombre) values ('Campo de fútbol 2');
insert into Instalacion (nombre) values ('Campo de fútbol 3');

insert into Usuario (nombre, tarjeta_bancaria) values ('Marta Fernández', '1111222233334444');
insert into Usuario (nombre, tarjeta_bancaria) values ('Pablo Ríos', '2222333344445555');
insert into Usuario (nombre, tarjeta_bancaria) values ('Lucía Torres', '3333444455556666');
insert into Usuario (nombre, tarjeta_bancaria) values ('Club Deportivo Naranco', '4444555566667777');

insert into Reserva (fecha, hora_inicio, hora_fin, importe, fecha_registro, id_usuario, id_instalacion) values ('2026-03-22', '14:00', '16:00', 100.0, '2026-10-21 12:41', (select id_usuario from Usuario where nombre = 'Marta Fernández'), (select id_instalacion from Instalacion where nombre = 'Campo de fútbol 1'));
insert into Reserva (fecha, hora_inicio, hora_fin, importe, fecha_registro, id_usuario, id_instalacion) values ('2026-03-22', '18:00', '19:30', 75.0, '2026-10-20 09:15', (select id_usuario from Usuario where nombre = 'Pablo Ríos'), (select id_instalacion from Instalacion where nombre = 'Campo de fútbol 1'));
insert into Reserva (fecha, hora_inicio, hora_fin, importe, fecha_registro, id_usuario, id_instalacion) values ('2026-03-31', '09:00', '11:00', 100.0, '2026-10-22 17:30', (select id_usuario from Usuario where nombre = 'Lucía Torres'), (select id_instalacion from Instalacion where nombre = 'Campo de fútbol 2'));
insert into Reserva (fecha, hora_inicio, hora_fin, importe, fecha_registro, id_usuario, id_instalacion) values ('2026-03-23', '08:00', '10:00', 100.0, '2026-10-24 13:20', (select id_usuario from Usuario where nombre = 'Pablo Ríos'), (select id_instalacion from Instalacion where nombre = 'Campo de fútbol 3'));
insert into Reserva (fecha, hora_inicio, hora_fin, importe, fecha_registro, id_usuario, id_instalacion) values ('2026-03-26', '20:00', '22:00', 100.0, '2026-10-31 10:00', (select id_usuario from Usuario where nombre = 'Club Deportivo Naranco'), (select id_instalacion from Instalacion where nombre = 'Campo de fútbol 3'));

INSERT INTO Abonado (dni, nombre, apellidos, fecha_nacimiento, email) VALUES
('12345678A', 'Lucía', 'Fernández García', '2010-05-12', 'lucia.fernandez@example.com'),
('23456789B', 'Pablo', 'Martínez López', '2005-03-20', 'pablo.martinez@example.com'),
('34567890C', 'Marta', 'Suárez González', '1990-11-08', 'marta.suarez@example.com'),
('45678901D', 'Antonio', 'Pérez Rodríguez', '1958-02-15', 'antonio.perez@example.com');
     
INSERT INTO Venta (fecha, concepto, tipo, total) VALUES
('2026-10-23', 'Abono de temporada', 'ABONOS', 100.00),
('2026-10-23', 'Abono de temporada', 'ABONOS', 200.00),
('2026-10-23', 'Abono de temporada', 'ABONOS', 400.00),
('2026-10-23', 'Abono de temporada', 'ABONOS', 250.00);

--------------------------------------------------------------------------------
-- 9. PARTIDOS, PRECIOS, ABONOS, ACCIONES Y RESERVAS FINALES
--------------------------------------------------------------------------------
INSERT INTO "Partido" ("id_partido","fecha","hora_inicio","hora_fin","id_local","id_visitante","id_instalacion","dia_del_club","precio_abonado") VALUES
(1,'2026-12-05','21:00:00','23:00:00',1,2,1,0,NULL),
(2,'2026-12-05','18:30:00','20:30:00',3,4,2,0,NULL),
(3,'2026-12-25','19:30:00','22:30:00',5,6,2,0,NULL),
(4,'2026-12-13','14:30:00','16:30:00',2,8,3,0,NULL),
(5,'2026-12-10','18:00:00','20:00:00',3,5,1,1,10.0),
(6,'2026-12-17','20:00:00','22:00:00',3,6,1,0,NULL);

INSERT INTO "PrecioSeccion" ("id_partido", "seccion", "precio")
SELECT p.id_partido, s.nombre, s.base + 
       CASE p.id_partido WHEN 2 THEN 10.0 WHEN 5 THEN 5.0 ELSE 0.0 END
FROM Partido p,
     (SELECT 'A' AS nombre, 40.0 AS base UNION ALL
      SELECT 'B', 35.0 UNION ALL
      SELECT 'C', 30.0 UNION ALL
      SELECT 'D', 25.0 UNION ALL
      SELECT 'E', 20.0 UNION ALL
      SELECT 'F', 15.0) s;
      
INSERT INTO Abono
    (id_venta, id_abonado, id_equipo, id_butaca,
     fecha_inicio, fecha_fin, fecha_registro, categoria, precio)
VALUES
    (
        (SELECT MAX(id_venta) - 3 FROM Venta),
        (SELECT id_abonado FROM Abonado WHERE dni = '12345678A'),
        (SELECT id_equipo FROM Equipo WHERE nombre = 'Real Oviedo' AND es_propio = 1 LIMIT 1),
        (SELECT id_butaca FROM Butaca WHERE tribuna = 'A' AND seccion = 'A' AND fila = 1 AND asiento = 1),
        '2026-07-01', '2027-06-30', '2026-10-25 12:27', 'INFANTIL', 100.00
    ),
    (
        (SELECT MAX(id_venta) - 2 FROM Venta),
        (SELECT id_abonado FROM Abonado WHERE dni = '23456789B'),
        (SELECT id_equipo FROM Equipo WHERE nombre = 'Real Oviedo' AND es_propio = 1 LIMIT 1),
        (SELECT id_butaca FROM Butaca WHERE tribuna = 'A' AND seccion = 'A' AND fila = 1 AND asiento = 2),
        '2026-07-01', '2027-06-30', '2026-11-27 09:15', 'SUB_26', 200.00
    ),
    (
        (SELECT MAX(id_venta) - 1 FROM Venta),
        (SELECT id_abonado FROM Abonado WHERE dni = '34567890C'),
        (SELECT id_equipo FROM Equipo WHERE nombre = 'Real Oviedo B' AND es_propio = 1 LIMIT 1),
        (SELECT id_butaca FROM Butaca WHERE tribuna = 'B' AND seccion = 'B' AND fila = 1 AND asiento = 1),
        '2026-07-01', '2027-06-30', '2026-10-27 11:15', 'ADULTO', 400.00
    ),
    (
        (SELECT MAX(id_venta) FROM Venta),
        (SELECT id_abonado FROM Abonado WHERE dni = '45678901D'),
        (SELECT id_equipo FROM Equipo WHERE nombre = 'Real Oviedo B' AND es_propio = 1 LIMIT 1),
        (SELECT id_butaca FROM Butaca WHERE tribuna = 'B' AND seccion = 'B' AND fila = 1 AND asiento = 2),
        '2026-07-01', '2027-06-30','2026-10-25 09:15', 'JUBILADO', 250.00
    );

INSERT INTO "Accionista" ("dni", "id_miembro", "nombre", "apellidos", "email") VALUES

('71987654A',
 (SELECT "id_miembro" FROM "Miembro" WHERE "dni" = '71987654A' AND "tipo" = 'ACCIONISTA'),
 'Adrián', 'Martínez Alonso', 'adrian.martinez@correo.es'),

('71876543B',
 (SELECT "id_miembro" FROM "Miembro" WHERE "dni" = '71876543B' AND "tipo" = 'ACCIONISTA'),
 'Paula', 'Sánchez Iglesias', 'paula.sanchez@correo.es'),

('71765432C',
 (SELECT "id_miembro" FROM "Miembro" WHERE "dni" = '71765432C' AND "tipo" = 'ACCIONISTA'),
 'Daniel', 'Álvarez Fernández', 'daniel.alvarez@correo.es'),

('71654321D',
 (SELECT "id_miembro" FROM "Miembro" WHERE "dni" = '71654321D' AND "tipo" = 'ACCIONISTA'),
 'Marta', 'Pérez Rodríguez', 'marta.perez@correo.es');

INSERT INTO "Campana" ("id_campana", "nombre", "fase", "precio_emision", "num_acciones", "acciones_vendidas", "estado", "fecha_lanzamiento") VALUES
(1, 'Campaña 2024', 1, 10.00, 7, 7, 'CERRADA', '2024-01-01 09:00'),
(2, 'Campaña 2024', 2, 12.00, 6, 6, 'CERRADA', '2024-05-15 09:00'),
(3, 'Ampliación 2025', 1, 15.00, 5, 5, 'CERRADA', '2025-03-01 09:00');

INSERT INTO "Accion" ("id_accion", "dni_propietario", "fecha_adquisicion", "precio_adquisicion", "en_venta", "precio_venta", "origen_tipo", "id_campana", "vendedor_previo") VALUES
(1, '71987654A', '2024-01-10', 10.00, 1, 18.00, 'CAMPANA', 1, NULL),
(2, '71987654A', '2024-01-11', 15.00, 1, NULL, 'COMPRA_ACCIONISTA', NULL, 'Lucía Fernández González'),
(3, '71987654A', '2025-02-03', 12.00, 0, NULL, 'COMPRA_ACCIONISTA', NULL, 'Carlos Rodríguez Menéndez'),
(4, '71987654A', '2025-03-15', 15.00, 0, NULL, 'CAMPANA', 3, NULL),
(5, '71876543B', '2024-01-10', 10.00, 0, NULL, 'CAMPANA', 1, NULL),
(6, '71876543B', '2024-01-10', 10.00, 0, NULL, 'CAMPANA', 1, NULL),
(7, '71876543B', '2024-06-01', 12.00, 1, 16.00, 'CAMPANA', 2, NULL),
(8, '71876543B', '2024-06-01', 12.00, 0, NULL, 'CAMPANA', 2, NULL),
(9, '71876543B', '2025-03-15', 15.00, 0, NULL, 'CAMPANA', 3, NULL),
(10, '71765432C', '2024-01-10', 10.00, 1, 14.00, 'CAMPANA', 1, NULL),
(11, '71765432C', '2024-01-10', 10.00, 0, NULL, 'CAMPANA', 1, NULL),
(12, '71765432C', '2024-06-01', 12.00, 0, NULL, 'CAMPANA', 2, NULL),
(13, '71765432C', '2024-06-01', 12.00, 1, 15.00, 'CAMPANA', 2, NULL),
(14, '71765432C', '2025-03-15', 15.00, 0, NULL, 'CAMPANA', 3, NULL),
(15, '71654321D', '2024-01-10', 10.00, 0, NULL, 'CAMPANA', 1, NULL),
(16, '71654321D', '2024-01-10', 10.00, 0, NULL, 'CAMPANA', 1, NULL),
(17, '71654321D', '2024-06-01', 12.00, 0, NULL, 'CAMPANA', 2, NULL),
(18, '71654321D', '2024-06-01', 12.00, 0, NULL, 'CAMPANA', 2, NULL),
(19, '71654321D', '2025-03-15', 15.00, 0, NULL, 'CAMPANA', 3, NULL),
(20, '71654321D', '2025-03-15', 15.00, 0, NULL, 'CAMPANA', 3, NULL);

INSERT INTO "Reserva" ("fecha", "hora_inicio", "hora_fin", "importe", "fecha_registro", "id_usuario", "id_instalacion") 
VALUES ('2026-11-20', '10:00', '11:30', 50.0, '2026-10-27 10:00', 1, 1);

INSERT INTO "FranjaHoraria" ("dni_jugador", "fecha", "hora_inicio", "hora_fin") 
VALUES ('93000001A', '2026-11-20', '12:00', '13:00');
INSERT INTO "Entrevista" ("id_franja", "nombre_medio") 
VALUES ((SELECT last_insert_rowid()), 'Marca');

INSERT INTO "FranjaHoraria" ("dni_jugador", "fecha", "hora_inicio", "hora_fin") 
VALUES ('93000002B', '2026-11-20', '13:00', '14:00');

INSERT INTO "Entrenamiento" ("fecha", "hora_inicio", "hora_fin", "id_equipo", "id_instalacion") 
VALUES ('2026-12-05', '09:00', '12:30', 3, 1);

INSERT INTO "Partido" ("fecha", "hora_inicio", "hora_fin", "id_local", "id_visitante", "id_instalacion") 
VALUES ('2026-11-20', '19:30', '21:30', 3, 5, 1);

INSERT INTO "TareaMantenimiento" ("id_instalacion", "fecha", "hora_inicio", "hora_fin", "descripcion") 
VALUES (1, '2026-11-20', '08:00', '09:30', 'Corte de césped');
INSERT INTO "TareaMantenimientoJardinero" ("id_tarea", "dni_jardinero") 
VALUES ((SELECT last_insert_rowid()), '70707070F');

INSERT INTO "Reserva" ("fecha", "hora_inicio", "hora_fin", "importe", "fecha_registro", "id_usuario", "id_instalacion") 
VALUES ('2026-11-20', '11:30', '13:00', 75.0, '2026-11-01 10:00', 1, 1);

INSERT INTO "FranjaHoraria" ("dni_jugador", "fecha", "hora_inicio", "hora_fin") 
VALUES ('11111111A', '2026-11-20', '14:00', '15:30');
INSERT INTO "Entrevista" ("id_franja", "nombre_medio") 
VALUES ((SELECT MAX(id_franja) FROM FranjaHoraria WHERE fecha = '2026-11-20' AND hora_inicio = '14:00'), 'Marca');

UPDATE "Equipo" SET "tipo_equipo" = 'Profesional' WHERE "id_equipo" IN (1, 2);
UPDATE "EmpleadoDeportivo" SET "id_equipo" = 1 WHERE "dni" = '11111111A';

UPDATE "EmpleadoDeportivo" SET "id_equipo" = 3 WHERE "dni" = '33333333C';
UPDATE "EmpleadoDeportivo" SET "id_equipo" = 3 WHERE "dni" IN (
    '11111111A', '93000001A', '93000002B', 
    '22222222B', '77777777G', '88888888H', '99999999I', '12345678J', '87654321K', '11223344L', '55667788M', '99887766N'
);

UPDATE "EmpleadoDeportivo" SET "id_equipo" = 4 WHERE "dni" = '66666666F';
UPDATE "EmpleadoDeportivo" SET "id_equipo" = 4 WHERE "dni" IN (
    '33445566O', '77889900P', '50505050A', '50505050B', '50505050C', '50505050D', '50505050E', '50505050F'
);


INSERT INTO Noticia (titular, subtitulo, fecha, autor, cuerpo) VALUES
('El club presenta el proyecto integral de ampliación de la ciudad deportiva', 'Un proyecto estratégico que multiplicará los campos de entrenamiento e incorporará residencia de cantera', '2026-11-15', 'Gabinete de Presidencia', 'El Real Oviedo ha presentado esta mañana de forma oficial el anteproyecto de la nueva ciudad deportiva ante los medios de comunicación y representantes institucionales de la región en un acto solemne celebrado en el Carlos Tartiere.\n\nEl ambicioso complejo deportivo contará con 6 campos reglamentarios de césped natural y 2 de última generación de hierba sintética, diseñados específicamente para garantizar que tanto la primera plantilla como todos los combinados filiales y formativos dispongan de horarios y superficies óptimas sin solapamientos.\n\nUno de los elementos centrales del proyecto es la nueva residencia de futbolistas, un edificio bioclimático de tres plantas con capacidad para alojar a más de 65 jóvenes promesas de la cantera que procedan de fuera de la capital, equipada con salas de estudio, comedor nutricional y biblioteca tutorizada.\n\nEl área de salud y rendimiento integrará un gimnasio avanzado de más de 800 metros cuadrados, salas de biomecánica, piscina de hidroterapia con chorros subacuáticos de descompresión y consultas médicas multidisciplinares para traumatología, podología y nutrición deportiva.\n\nEn el plano medioambiental, la instalación incorporará paneles fotovoltaicos que cubrirán el 75% del consumo eléctrico diario y un sistema inteligente de recogida y depuración de aguas pluviales para el riego automático sostenible de todos los campos de entrenamiento.\n\nAsimismo, el anteproyecto contempla una grada cubierta con capacidad para 1.500 espectadores en el campo principal del filial, dotada de accesos adaptados para personas con movilidad reducida y un amplio aparcamiento disuasorio para socios en días de partido.\n\nEl presidente de la entidad destacó durante su intervención: "Este es el paso definitivo para consolidar las bases del club en la élite durante las próximas décadas; nuestras categorías inferiores tendrán por fin los medios que merecen para competir al más alto nivel continental".\n\nLas obras darán comienzo oficial a principios del próximo mes de enero, estructuradas en tres fases constructivas consecutivas con un plazo total estimado de 14 meses y un presupuesto asegurado a través de los fondos de inversión del club.'),

('Convocatoria oficial para el derbi asturiano en el Carlos Tartiere', 'El cuerpo técnico recupera a dos defensas titulares tras superar sus respectivas lesiones musculares', '2026-11-13', 'Dpto. Prensa Real Oviedo', 'El cuerpo técnico carbayón ha hecho pública este mediodía la lista oficial de 23 futbolistas convocados para la disputa del derbi asturiano que se celebrará este fin de semana en el Estadio Carlos Tartiere.\n\nLa gran noticia de la semana es el regreso a la disciplina grupal de ambos centrales titulares, quienes recibieron el alta médica tras completar sin molestias las últimas tres sesiones preparatorias en El Requexón.\n\nEl preparador físico ha diseñado un plan individualizado de cargas durante las últimas dos semanas para asegurar que ambos zagueros lleguen con el ritmo cardiovascular y la frescura muscular idóneos para un duelo de máxima exigencia.\n\nEl entrenador destacó en rueda de prensa: "El equipo llega en un momento físico extraordinario y con una motivación máxima para brindarle una alegría inolvidable a nuestra gente en las gradas. La afición va a jugar un papel decisivo desde el minuto uno".\n\nPor su parte, el departamento de seguridad del club ha coordinado con las fuerzas y cuerpos de seguridad del Estado un dispositivo especial con más de 200 efectivos para garantizar un acceso ágil y seguro al estadio, recomendando acudir con al menos 45 minutos de antelación.\n\nEl Carlos Tartiere colgará el cartel de no hay billetes tras agotarse en menos de cuatro horas las últimas localidades disponibles puestas a la venta para el público general.'),

('Récord de asistencia y fidelidad social en el primer tercio de liga', 'El estadio supera el 85% de ocupación media gracias al apoyo incondicional de los socios', '2026-11-11', 'Área Social del Club', 'El club celebra los excelentes registros de asistencia cosechados durante los primeros siete compromisos ligueros disputados como local en el Carlos Tartiere.\n\nCon un promedio de ocupación superior al 85% del aforo total, la entidad azul se sitúa entre las tres aficiones más fieles y numerosas de toda la categoría, reflejando el arraigo del oviedismo.\n\nLa directiva agradece profundamente el compromiso de todos los abonados y anuncia que reforzará los dispositivos de acceso rápido en los tornos para los próximos partidos de alta afluencia.'),

('Apertura del nuevo punto oficial de atención al socio y taquilla rápida', 'Un espacio moderno y accesible en el centro urbano para agilizar trámites y gestiones comerciales', '2026-11-09', 'Comunicación Institucional', 'El club inaugura formalmente su nuevo punto neurálgico de atención al socio y aficionado, ubicado estratégicamente en una de las arterias más céntricas de la ciudad.\n\nLas nuevas instalaciones disponen de cuatro puestos informatizados de atención directa, terminales para la retirada inmediata de localidades y un área interactiva dedicada a la venta de la indumentaria oficial de juego.\n\nEl horario de atención al público será ininterrumpido de lunes a sábado desde las 10:00 hasta las 20:30 horas.'),

('Éxito rotundo en las jornadas de captación de la cantera carbayona', 'Más de 350 jóvenes participaron en las pruebas de fútbol formativo celebradas en El Requexón', '2026-11-06', 'Dirección de Cantera', 'Las tradicionales jornadas de puertas abiertas celebradas durante el fin de semana congregaron a centenares de jóvenes talentos procedentes de clubes de toda Asturias y provincias limítrofes.\n\nLos técnicos de la estructura formativa evaluaron habilidades técnicas, coordinación psicomotriz y aptitudes tácticas en partidos reducidos supervisados por exjugadores profesionales del club.\n\nEl director del fútbol base subrayó que el compromiso de la entidad es seguir cuidando las categorías inferiores como el auténtico pilar identitario y de futuro de la institución.'),

('Horarios confirmados por la Liga para las jornadas 15 a 18', NULL, '2026-11-04', NULL, 'La comisión delegada de la competición profesional ha hecho públicos los horarios y designaciones televisivas correspondientes a las jornadas 15, 16, 17 y 18 del campeonato nacional de liga.\n\nEl primer equipo afrontará dos encuentros consecutivos como local en sábado a las 18:30 horas, un horario óptimo para facilitar el desplazamiento de peñas y familias carbayonas.\n\nLas entradas para público general saldrán a la venta a través del portal digital con una antelación mínima de diez días respecto a la fecha fijada para cada compromiso.'),

('Lanzamiento de la campaña de abonos para la segunda vuelta', 'Condiciones ventajosas y facilidades de pago para nuevas altas en todas las gradas del estadio', '2026-10-31', 'Departamento de Marketing', 'Bajo el lema "Orgullo, Valor y Garra", la entidad azul pone en marcha su esperada campaña de abonos de media temporada destinada a quienes deseen sumarse al tramo decisivo de la competición.\n\nLos pases incluyen todos los encuentros que restan por disputar en el Carlos Tartiere, además del acceso libre a todos los partidos de los equipos filiales y de cantera en la ciudad deportiva.\n\nSe ofrecerá la posibilidad de financiar el importe del carnet en cómodas mensualidades sin intereses para estudiantes, desempleados y familias con más de dos miembros asociados.'),

('Parte médico oficial: evolución favorable de los futbolistas lesionados', 'Los servicios médicos confirman que dos integrantes de la plantilla inician la fase de readaptación', '2026-10-27', 'Servicios Médicos', 'El departamento médico del primer equipo emite una actualización favorable acerca de los futbolistas que causaron baja en la última jornada a causa de diversas dolencias musculares y articulares.\n\nAmbos deportistas han completado con éxito la fase de fisioterapia intensiva y comienzan a ejercitarse sobre el césped con ejercicios de carrera continua y trabajo con balón.\n\nSe estima que, de mantenerse esta progresión sin incidencias, el cuerpo técnico podrá contar con el alta competitiva de ambos efectivos en un plazo aproximado de diez a doce días.'),

('Convocatoria formal de la Junta General Ordinaria de Accionistas', 'Examen y aprobación de las cuentas anuales, informe de gestión y presupuesto del ejercicio 2026/27', '2026-10-22', 'Secretaría del Consejo', 'Por acuerdo unánime del Consejo de Administración, se convoca a los señores accionistas a la Junta General Ordinaria que tendrá lugar en el Auditorio de la ciudad a las 18:00 horas en primera convocatoria.\n\nEntre los puntos más destacados del orden del día figuran la presentación del balance de situación, el examen de la cuenta de pérdidas y ganancias auditada y el plan presupuestario para la próxima campaña.\n\nLos accionistas que posean el número mínimo de títulos reglamentario podrán solicitar su tarjeta de asistencia física o delegar su voto de manera telemática a través de la plataforma oficial.'),

('Gran homenaje a las leyendas del club en los prolegómenos del próximo partido', 'La entidad reconocerá la trayectoria de figuras históricas que forjaron la identidad azul', '2026-10-18', 'Fundación y Área Social', 'El club rendirá un emotivo y merecido tributo a más de una treintena de exfutbolistas históricos que defendieron la elástica carbayona durante las décadas doradas de los años 70, 80 y 90.\n\nEl acto solemne comenzará treinta minutos antes del pitido inicial sobre el césped del Carlos Tartiere, donde se hará entrega de la insignia de oro y brillantes a los capitanes más laureados.\n\nSe invita a toda la afición a acudir con suficiente antelación al estadio para participar en una ovación unánime a quienes llevaron el nombre del Real Oviedo a lo más alto.'),

('Firma del convenio de colaboración con la Federación de Peñas', 'Acuerdo plurianual para coordinar desplazamientos oficiales y potenciar las actividades de animación', '2026-10-14', 'Relaciones Institucionales', 'El presidente de la entidad y el máximo representante de la Federación de Peñas han rubricado esta tarde un renovado convenio de colaboración con vigencia para las tres próximas temporadas.\n\nEl documento establece cupos garantizados de localidades a precios bonificados para todos los partidos fuera de casa, así como ayudas directas para abaratar los costes de los autobuses de aficionados.\n\nAmbas partes coincidieron en señalar que la unión férrea entre la masa social organizada y la dirección del club es la mejor garantía para alcanzar los ambiciosos objetivos deportivos.'),

('Jornada de puertas abiertas en el Museo Histórico del Club', 'Entrada libre para todos los abonados y simpatizantes durante todo el fin de semana', '2026-10-09', 'Área Cultural', 'Con motivo del aniversario institucional de la fundación del club, la sala de trofeos y el museo histórico abrirán sus puertas de forma totalmente gratuita para el público general.\n\nLos visitantes podrán admirar copas históricas, camisetas míticas utilizadas en competiciones europeas y documentos fundacionales originales que nunca antes habían sido expuestos.\n\nAsimismo, habrá visitas guiadas dirigidas por veteranos del club y actividades didácticas especialmente diseñadas para los aficionados más jóvenes.'),

('Lanzamiento de la nueva aplicación móvil oficial para aficionados', 'Toda la actualidad en tiempo real, cesión telemática de abonos y estadísticas interactivas', '2026-10-04', 'Transformación Digital', 'El club da un paso definitivo hacia la modernización de sus servicios digitales con la puesta en marcha de la nueva aplicación móvil disponible para dispositivos iOS y Android.\n\nLa herramienta incorpora funcionalidades avanzadas como la cesión del abono a un amigo en caso de no poder asistir, acceso directo al estadio mediante código QR dinámico y repeticiones de las mejores jugadas.\n\nLa descarga de la aplicación es gratuita y los primeros 5.000 socios que inicien sesión recibirán un descuento exclusivo en la tienda online del club.'),

('Balance económico positivo: la auditoría ratifica la estabilidad financiera', 'El rigor presupuestario y el aumento de ingresos comerciales impulsan el crecimiento sostenido de la entidad', '2026-09-28', 'Dirección Financiera', 'Los informes de auditoría externa ratifican la excelente salud económica y patrimonial del club al cierre del ejercicio contable, cumpliendo holgadamente los parámetros del control económico.\n\nEl incremento notable en patrocinios privados, la venta de derechos audiovisuales y el récord de recaudación en taquillas han permitido cerrar el ejercicio con superávit.\n\nEste balance positivo dota al club de un mayor margen salarial para acometer futuras inversiones tanto en infraestructuras como en el reforzamiento deportivo del primer plantel.'),

('Cierre del mercado de fichajes con refuerzos estratégicos para la plantilla', 'La dirección deportiva destaca el equilibrio y la profundidad alcanzados en todas las líneas', '2026-09-20', 'Dirección Deportiva', 'La ventana estival de incorporaciones concluye con una valoración enormemente satisfactoria por parte de la secretaría técnica tras concretar las llegadas deseadas en las posiciones prioritarias.\n\nEl equipo incorpora perfiles contrastados que combinan veteranía, solidez táctica y futbolistas jóvenes con gran proyección procedentes de canteras de primer nivel.\n\nEl director deportivo afirmó: "Hemos conformado una plantilla amplia, solidaria y muy competitiva capaz de pelear con plenas garantías en todos los escenarios del campeonato".'),

('Presentación de las nuevas equipaciones oficiales para la temporada', 'Diseño exclusivo que rinde homenaje a los orígenes históricos del fútbol asturiano', '2026-09-15', 'Departamento de Marketing', 'El club ha desvelado hoy en un evento multitudinario la primera y segunda indumentaria oficial que vestirán todos los equipos de la entidad durante la presente campaña.\n\nLa primera equipación mantiene el azul tradicional con detalles dorados en cuello y mangas, mientras que la segunda camiseta apuesta por un elegante tono marfil con la cruz grabada en relieve.\n\nAmbas camisetas están fabricadas con tejidos 100% reciclados de alto rendimiento y ya se encuentran disponibles en la tienda física oficial y en la plataforma online.'),

('El filial inicia la pretemporada con máxima ambición competitiva', 'El cuerpo técnico del segundo equipo cuenta con doce caras nuevas procedentes del juvenil', '2026-09-08', 'Dirección de Cantera', 'El filial carbayón ha completado esta tarde en las instalaciones de El Requexón su primera sesión preparatoria del curso.\n\nCon un promedio de edad que no supera los 20 años, el grupo afronta una temporada exigente con el objetivo primordial de formar jugadores para el primer equipo.\n\nEl entrenador destacó las ganas y el compromiso de los canteranos que dan el salto de categoría.'),

('Acuerdo de patrocinio principal con empresa tecnológica líder', 'Alianza estratégica para potenciar la innovación y el análisis de datos deportivos', '2026-09-02', 'Área de Negocio', 'La entidad azul ha sellado una importante alianza comercial con una multinacional puntera en el sector tecnológico y de analítica de datos.\n\nEl acuerdo contempla la presencia de la marca en el frontal de la camiseta de juego y el desarrollo conjunto de herramientas de inteligencia artificial para la prevención de lesiones.\n\nEsta sinergia consolida el plan de modernización tecnológica impulsado por el Consejo de Administración.'),

('Campaña solidaria en beneficio de los comedores sociales de la región', 'El club donará dos euros por cada entrada vendida en el partido inaugural de liga', '2026-08-26', 'Fundación Real Oviedo', 'Fiel a su compromiso social y solidario, el club pondrá en marcha una recaudación especial con motivo del primer encuentro oficial disputado en casa.\n\nAdemás de la aportación económica directa de la entidad, los aficionados podrán donar alimentos no perecederos en las carpas habilitadas en los aledaños del Carlos Tartiere.\n\nLa directiva anima a toda la masa social a participar activamente en esta noble causa humanitaria.'),

('Reanudación de los entrenamientos tras el descanso estival', NULL, '2026-08-18', NULL, 'La primera plantilla se ha reincorporado a los entrenamientos en El Requexón tras disfrutar de un merecido periodo vacacional.\n\nLos jugadores se sometieron a los pertinentes exámenes cardiológicos y test de esfuerzo antes de saltar al terreno de juego bajo la atenta mirada del cuerpo técnico.\n\nEl equipo trabajará en dobles sesiones diarias durante las próximas dos semanas.'),

('Victoria de prestigio en el último partido amistoso de la gira norteña', 'Un solitario tanto a balón parado decide un choque muy intenso y equilibrado', '2026-08-12', 'Crónica Deportiva', 'El primer equipo cerró su gira estival de preparación con un meritorio triunfo por un gol a cero frente a un rival de la máxima categoría.\n\nEl conjunto asturiano mostró una sólida disciplina defensiva y generó peligro constante mediante transiciones rápidas y jugadas de estrategia ensayadas.\n\nEl técnico valoró muy positivamente las sensaciones colectivas y el crecimiento táctico demostrado por sus futbolistas.'),

('Modernización del césped del Carlos Tartiere con tecnología híbrida', 'Finalizan los trabajos de resembrado y refuerzo sintético en el terreno de juego', '2026-08-05', 'Mantenimiento e Instalaciones', 'El estadio municipal estrena una superficie de juego de vanguardia que combina hierba natural seleccionada con microfibras sintéticas inyectadas a alta presión.\n\nEste innovador tapiz garantiza un drenaje impecable ante lluvias torrenciales y una resistencia superior frente al desgaste derivado del uso intensivo.\n\nLos especialistas de la empresa adjudicataria certificaron que el césped se encuentra en condiciones óptimas para el inicio liguero.'),

('Nombramiento del nuevo director de rendimiento y ciencias del deporte', 'Un profesional de dilatada trayectoria internacional se incorpora al organigrama técnico', '2026-07-28', 'Dirección General', 'El club refuerza su estructura organizativa con la llegada de un reputado especialista en fisiología del ejercicio y monitorización de cargas físicas.\n\nSu labor consistirá en coordinar las áreas de nutrición, readaptación física y recuperación post-partido tanto del primer plantel como de los equipos formativos.\n\nEsta incorporación responde a la estrategia de profesionalizar al máximo todos los departamentos del club.'),

('Éxito del Campus de Verano con más de 500 niños y niñas participantes', 'Clausura de cuatro semanas formativas repletas de fútbol, valores y convivencia deportiva', '2026-07-15', 'Escuela de Fútbol', 'La edición número quince del Campus Oficial de Verano bajó el telón con una emotiva ceremonia de entrega de diplomas en el estadio.\n\nDurante un mes, jóvenes de entre 6 y 14 años aprendieron fundamentos técnico-tácticos guiados por entrenadores titulados del club, conviviendo con los valores de respeto y trabajo en equipo.\n\nVarios jugadores del primer equipo visitaron las instalaciones y compartieron anécdotas y autógrafos con los pequeños.'),

('Aprobación del calendario de pretemporada y concentraciones de preparación', 'El equipo disputará seis encuentros amistosos antes del debut en la competición oficial', '2026-07-02', 'Secretaría Técnica', 'La secretaría técnica ha definido de forma definitiva la hoja de ruta que seguirá el equipo durante las seis semanas de preparación estival.\n\nEl itinerario incluye una concentración de ocho días en instalaciones de montaña y seis partidos amistosos ante rivales de distintas categorías para afinar el tono físico.\n\nToda la información detallada sobre venta de entradas y retransmisiones televisivas de los amistosos se comunicará en los próximos días.');

INSERT INTO ImagenNoticia (id_noticia, ruta_imagen) VALUES
(1, 'src/main/resources/img/noticia_estadio.png'),
(1, 'src/main/resources/img/noticia_entrenamiento.png'),
(1, 'src/main/resources/img/ansu_momento.png'),
(2, 'src/main/resources/img/noticia_entrenamiento.png'),
(2, 'src/main/resources/img/segunda_estrella.png'),
(3, 'src/main/resources/img/noticia_estadio.png'),
(4, 'src/main/resources/img/noticia_estadio.png'),
(4, 'src/main/resources/img/ansu_momento.png'),
(5, 'src/main/resources/img/segunda_estrella.png'),
(5, 'src/main/resources/img/noticia_entrenamiento.png'),
(7, 'src/main/resources/img/ansu_momento.png'),
(9, 'src/main/resources/img/noticia_estadio.png'),
(10, 'src/main/resources/img/segunda_estrella.png'),
(10, 'src/main/resources/img/ansu_momento.png'),
(10, 'src/main/resources/img/noticia_estadio.png'),
(11, 'src/main/resources/img/noticia_entrenamiento.png'),
(12, 'src/main/resources/img/segunda_estrella.png'),
(12, 'src/main/resources/img/noticia_estadio.png'),
(16, 'src/main/resources/img/noticia_estadio.png'),
(16, 'src/main/resources/img/ansu_momento.png'),
(17, 'src/main/resources/img/noticia_entrenamiento.png'),
(18, 'src/main/resources/img/segunda_estrella.png'),
(21, 'src/main/resources/img/noticia_entrenamiento.png'),
(21, 'src/main/resources/img/noticia_estadio.png'),
(22, 'src/main/resources/img/noticia_estadio.png'),
(24, 'src/main/resources/img/ansu_momento.png'),
(24, 'src/main/resources/img/segunda_estrella.png');

INSERT INTO Lesion (dni_jugador, fecha, tipo, origen, estado)
VALUES ('93000001A', '2026-09-12', 'Esguince tobillo', 'Entrenamiento: entrada', 'En tratamiento');

INSERT INTO EvolucionLesion (id_lesion, fecha, valoracion, actualizacion) VALUES
((SELECT id FROM Lesion WHERE dni_jugador = '93000001A' AND fecha = '2026-09-12' ORDER BY id LIMIT 1),
 '2026-09-12', 'Grave', 'Inflamación importante'),
((SELECT id FROM Lesion WHERE dni_jugador = '93000001A' AND fecha = '2026-09-12' ORDER BY id LIMIT 1),
 '2026-09-19', 'Moderada', 'Baja la inflamación'),
((SELECT id FROM Lesion WHERE dni_jugador = '93000001A' AND fecha = '2026-09-12' ORDER BY id LIMIT 1),
 '2026-09-30', 'Leve', 'Empieza rehabilitación');
 
 -- David Costas (93000002B): dos lesiones, una reciente en rehabilitación y otra antigua recuperada
INSERT INTO Lesion (dni_jugador, fecha, tipo, origen, estado)
VALUES ('93000002B', '2026-10-03', 'Rotura fibrilar isquiotibial', 'Partido: sprint', 'En rehabilitación');
INSERT INTO EvolucionLesion (id_lesion, fecha, valoracion, actualizacion) VALUES
((SELECT last_insert_rowid()), '2026-10-03', 'Grave', 'Rotura de 2 cm, reposo absoluto'),
((SELECT last_insert_rowid()), '2026-10-17', 'Moderada', 'Cicatrización correcta, inicia trabajo en piscina'),
((SELECT last_insert_rowid()), '2026-11-05', 'Leve', 'Carrera continua sin dolor'),
((SELECT last_insert_rowid()), '2026-11-18', 'Leve', 'Readaptación con balón');

INSERT INTO Lesion (dni_jugador, fecha, tipo, origen, estado)
VALUES ('93000002B', '2026-08-20', 'Contusión muslo', 'Entrenamiento: golpe', 'Recuperado');
INSERT INTO EvolucionLesion (id_lesion, fecha, valoracion, actualizacion) VALUES
((SELECT last_insert_rowid()), '2026-08-20', 'Moderada', 'Hematoma importante'),
((SELECT last_insert_rowid()), '2026-08-27', 'Leve', 'Hematoma reabsorbido'),
((SELECT last_insert_rowid()), '2026-09-02', 'Leve', 'Alta médica');

-- Dani Calvo (93000003C)
INSERT INTO Lesion (dni_jugador, fecha, tipo, origen, estado)
VALUES ('93000003C', '2026-11-10', 'Sobrecarga gemelo', 'Entrenamiento: carga excesiva', 'En tratamiento');
INSERT INTO EvolucionLesion (id_lesion, fecha, valoracion, actualizacion) VALUES
((SELECT last_insert_rowid()), '2026-11-10', 'Moderada', 'Dolor al correr, reposo relativo'),
((SELECT last_insert_rowid()), '2026-11-17', 'Leve', 'Mejora con fisioterapia');

-- Víctor Camarasa (93000007G)
INSERT INTO Lesion (dni_jugador, fecha, tipo, origen, estado)
VALUES ('93000007G', '2026-09-28', 'Esguince rodilla grado II', 'Partido: choque con rival', 'En rehabilitación');
INSERT INTO EvolucionLesion (id_lesion, fecha, valoracion, actualizacion) VALUES
((SELECT last_insert_rowid()), '2026-09-28', 'Grave', 'Inflamación y derrame articular'),
((SELECT last_insert_rowid()), '2026-10-12', 'Moderada', 'Baja el derrame, uso de ortesis'),
((SELECT last_insert_rowid()), '2026-10-30', 'Moderada', 'Inicia fortalecimiento'),
((SELECT last_insert_rowid()), '2026-11-15', 'Leve', 'Trabajo de gimnasio sin molestias');

-- Borja Bastón (11111111A): lesión SIN evolución, para probar el aviso de la segunda ventana
INSERT INTO Lesion (dni_jugador, fecha, tipo, origen, estado)
VALUES ('11111111A', '2026-11-19', 'Tendinitis rotuliana', 'Entrenamiento: sobreuso', 'En tratamiento');

-- Jimmy Suárez (22222222B)
INSERT INTO Lesion (dni_jugador, fecha, tipo, origen, estado)
VALUES ('22222222B', '2026-07-15', 'Esguince tobillo grado I', 'Partido: pisada', 'Recuperado');
INSERT INTO EvolucionLesion (id_lesion, fecha, valoracion, actualizacion) VALUES
((SELECT last_insert_rowid()), '2026-07-15', 'Moderada', 'Inflamación leve, vendaje funcional'),
((SELECT last_insert_rowid()), '2026-07-22', 'Leve', 'Sin dolor al caminar'),
((SELECT last_insert_rowid()), '2026-07-29', 'Leve', 'Alta médica');

-- Santi Cazorla (87654321K)
INSERT INTO Lesion (dni_jugador, fecha, tipo, origen, estado)
VALUES ('87654321K', '2026-10-08', 'Pubalgia', 'Entrenamiento: sobrecarga', 'En rehabilitación');
INSERT INTO EvolucionLesion (id_lesion, fecha, valoracion, actualizacion) VALUES
((SELECT last_insert_rowid()), '2026-10-08', 'Moderada', 'Dolor inguinal al disparar'),
((SELECT last_insert_rowid()), '2026-10-22', 'Moderada', 'Tratamiento con ondas de choque'),
((SELECT last_insert_rowid()), '2026-11-12', 'Leve', 'Vuelve al trabajo con el grupo');

-- Marco Suárez (94000001A)
INSERT INTO Lesion (dni_jugador, fecha, tipo, origen, estado)
VALUES ('94000001A', '2026-11-14', 'Contusión costillas', 'Partido: choque', 'En tratamiento');
INSERT INTO EvolucionLesion (id_lesion, fecha, valoracion, actualizacion) VALUES
((SELECT last_insert_rowid()), '2026-11-14', 'Moderada', 'Dolor al respirar hondo'),
((SELECT last_insert_rowid()), '2026-11-20', 'Leve', 'Mejora, vuelve a correr suave');

INSERT INTO "venta" ("id_venta", "fecha", "concepto", "tipo", "total") VALUES
(5001, '2026-01-03 13:13', 'Entradas de partido', 'ENTRADAS', 2275.00),
(5002, '2026-01-03 19:13', 'Venta de merchandising', 'MERCHANDISING', 262.00),
(5003, '2026-01-05 12:45', 'Venta de merchandising', 'MERCHANDISING', 216.00),
(5004, '2026-01-06 14:47', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 2450.00),
(5005, '2026-01-07 10:29', 'Venta de merchandising', 'MERCHANDISING', 177.00),
(5006, '2026-01-07 11:41', 'Venta de merchandising', 'MERCHANDISING', 291.00),
(5007, '2026-01-07 17:10', 'Venta de merchandising', 'MERCHANDISING', 83.00),
(5008, '2026-01-08 09:09', 'Abonos de temporada', 'ABONOS', 1260.00),
(5009, '2026-01-08 09:42', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 350.00),
(5010, '2026-01-08 11:28', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 1650.00),
(5011, '2026-01-09 13:07', 'Venta de merchandising', 'MERCHANDISING', 12.00),
(5012, '2026-01-09 17:32', 'Entradas de partido', 'ENTRADAS', 2820.00),
(5013, '2026-01-10 19:20', 'Entradas de partido', 'ENTRADAS', 1770.00),
(5014, '2026-01-10 20:23', 'Entradas de partido', 'ENTRADAS', 1175.00),
(5015, '2026-01-11 10:15', 'Entradas de partido', 'ENTRADAS', 1780.00),
(5016, '2026-01-12 16:41', 'Abonos de temporada', 'ABONOS', 900.00),
(5017, '2026-01-12 17:25', 'Venta de merchandising', 'MERCHANDISING', 117.00),
(5018, '2026-01-12 18:54', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 2850.00),
(5019, '2026-01-12 19:39', 'Venta de merchandising', 'MERCHANDISING', 108.00),
(5020, '2026-01-14 11:21', 'Venta de merchandising', 'MERCHANDISING', 335.00),
(5021, '2026-01-14 11:50', 'Entradas de partido', 'ENTRADAS', 1595.00),
(5022, '2026-01-14 17:05', 'Venta de merchandising', 'MERCHANDISING', 601.00),
(5023, '2026-01-15 18:01', 'Entradas de partido', 'ENTRADAS', 1675.00),
(5024, '2026-01-16 09:24', 'Entradas de partido', 'ENTRADAS', 1630.00),
(5025, '2026-01-16 11:00', 'Entradas de partido', 'ENTRADAS', 2495.00),
(5026, '2026-01-16 18:18', 'Venta de merchandising', 'MERCHANDISING', 322.00),
(5027, '2026-01-16 18:32', 'Venta de merchandising', 'MERCHANDISING', 261.00),
(5028, '2026-01-16 20:00', 'Entradas de partido', 'ENTRADAS', 1175.00),
(5029, '2026-01-17 18:38', 'Venta de merchandising', 'MERCHANDISING', 152.00),
(5030, '2026-01-18 13:07', 'Entradas de partido', 'ENTRADAS', 690.00),
(5031, '2026-01-19 13:27', 'Venta de merchandising', 'MERCHANDISING', 228.00),
(5032, '2026-01-22 12:03', 'Abonos de temporada', 'ABONOS', 840.00),
(5033, '2026-01-23 13:24', 'Venta de merchandising', 'MERCHANDISING', 470.00),
(5034, '2026-01-23 17:54', 'Entradas de partido', 'ENTRADAS', 1700.00),
(5035, '2026-01-24 12:55', 'Entradas de partido', 'ENTRADAS', 2615.00),
(5036, '2026-01-24 17:45', 'Entradas de partido', 'ENTRADAS', 985.00),
(5037, '2026-01-24 17:47', 'Venta de merchandising', 'MERCHANDISING', 233.00),
(5038, '2026-01-24 20:48', 'Entradas de partido', 'ENTRADAS', 2520.00),
(5039, '2026-01-26 14:36', 'Entradas de partido', 'ENTRADAS', 1585.00),
(5040, '2026-01-27 12:16', 'Venta de merchandising', 'MERCHANDISING', 269.00),
(5041, '2026-01-27 20:11', 'Entradas de partido', 'ENTRADAS', 1515.00),
(5042, '2026-01-28 17:47', 'Venta de merchandising', 'MERCHANDISING', 165.00),
(5043, '2026-01-28 18:07', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 2700.00),
(5044, '2026-01-28 19:01', 'Venta de merchandising', 'MERCHANDISING', 188.00),
(5045, '2026-01-29 16:53', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 950.00),
(5046, '2026-01-30 14:49', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 1050.00),
(5047, '2026-02-02 11:01', 'Venta de merchandising', 'MERCHANDISING', 464.00),
(5048, '2026-02-02 12:16', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 600.00),
(5049, '2026-02-06 10:22', 'Entradas de partido', 'ENTRADAS', 2530.00),
(5050, '2026-02-08 12:30', 'Entradas de partido', 'ENTRADAS', 2305.00),
(5051, '2026-02-09 19:34', 'Entradas de partido', 'ENTRADAS', 1735.00),
(5052, '2026-02-11 10:29', 'Venta de merchandising', 'MERCHANDISING', 110.00),
(5053, '2026-02-11 20:37', 'Entradas de partido', 'ENTRADAS', 1980.00),
(5054, '2026-02-12 16:23', 'Entradas de partido', 'ENTRADAS', 1370.00),
(5055, '2026-02-12 19:57', 'Abonos de temporada', 'ABONOS', 1500.00),
(5056, '2026-02-15 14:03', 'Entradas de partido', 'ENTRADAS', 1250.00),
(5057, '2026-02-17 17:02', 'Venta de merchandising', 'MERCHANDISING', 336.00),
(5058, '2026-02-17 20:33', 'Entradas de partido', 'ENTRADAS', 1260.00),
(5059, '2026-02-18 14:22', 'Entradas de partido', 'ENTRADAS', 2125.00),
(5060, '2026-02-18 19:24', 'Entradas de partido', 'ENTRADAS', 750.00),
(5061, '2026-02-19 17:03', 'Venta de merchandising', 'MERCHANDISING', 457.00),
(5062, '2026-02-19 17:35', 'Venta de merchandising', 'MERCHANDISING', 400.00),
(5063, '2026-02-19 18:45', 'Venta de merchandising', 'MERCHANDISING', 47.00),
(5064, '2026-02-20 14:49', 'Entradas de partido', 'ENTRADAS', 2510.00),
(5065, '2026-02-20 20:43', 'Entradas de partido', 'ENTRADAS', 2070.00),
(5066, '2026-02-21 09:23', 'Entradas de partido', 'ENTRADAS', 1225.00),
(5067, '2026-02-21 10:15', 'Venta de merchandising', 'MERCHANDISING', 540.00),
(5068, '2026-02-23 11:05', 'Entradas de partido', 'ENTRADAS', 1920.00),
(5069, '2026-02-23 11:08', 'Venta de merchandising', 'MERCHANDISING', 135.00),
(5070, '2026-02-23 19:14', 'Venta de merchandising', 'MERCHANDISING', 222.00),
(5071, '2026-02-24 20:02', 'Entradas de partido', 'ENTRADAS', 2680.00),
(5072, '2026-02-25 11:48', 'Venta de merchandising', 'MERCHANDISING', 486.00),
(5073, '2026-02-27 14:44', 'Entradas de partido', 'ENTRADAS', 2290.00),
(5074, '2026-03-01 20:16', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 2200.00),
(5075, '2026-03-02 12:13', 'Venta de merchandising', 'MERCHANDISING', 246.00),
(5076, '2026-03-03 11:04', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 1550.00),
(5077, '2026-03-03 11:59', 'Entradas de partido', 'ENTRADAS', 2820.00),
(5078, '2026-03-03 17:00', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 850.00),
(5079, '2026-03-04 11:18', 'Entradas de partido', 'ENTRADAS', 2770.00),
(5080, '2026-03-05 12:42', 'Venta de merchandising', 'MERCHANDISING', 350.00),
(5081, '2026-03-06 10:09', 'Venta de merchandising', 'MERCHANDISING', 207.00),
(5082, '2026-03-06 12:07', 'Entradas de partido', 'ENTRADAS', 2780.00),
(5083, '2026-03-06 12:38', 'Venta de merchandising', 'MERCHANDISING', 178.00),
(5084, '2026-03-06 13:38', 'Venta de merchandising', 'MERCHANDISING', 188.00),
(5085, '2026-03-07 16:36', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 1150.00),
(5086, '2026-03-08 10:07', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 2600.00),
(5087, '2026-03-10 12:41', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 2150.00),
(5088, '2026-03-10 17:26', 'Venta de merchandising', 'MERCHANDISING', 260.00),
(5089, '2026-03-11 13:13', 'Venta de merchandising', 'MERCHANDISING', 225.00),
(5090, '2026-03-11 13:54', 'Venta de merchandising', 'MERCHANDISING', 320.00),
(5091, '2026-03-13 11:51', 'Entradas de partido', 'ENTRADAS', 2625.00),
(5092, '2026-03-13 12:34', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 350.00),
(5093, '2026-03-13 12:45', 'Entradas de partido', 'ENTRADAS', 2120.00),
(5094, '2026-03-13 14:05', 'Entradas de partido', 'ENTRADAS', 2850.00),
(5095, '2026-03-13 14:44', 'Entradas de partido', 'ENTRADAS', 2555.00),
(5096, '2026-03-13 17:28', 'Venta de merchandising', 'MERCHANDISING', 149.00),
(5097, '2026-03-16 13:36', 'Entradas de partido', 'ENTRADAS', 2065.00),
(5098, '2026-03-16 20:31', 'Entradas de partido', 'ENTRADAS', 2960.00),
(5099, '2026-03-17 19:29', 'Entradas de partido', 'ENTRADAS', 855.00),
(5100, '2026-03-18 19:20', 'Venta de merchandising', 'MERCHANDISING', 232.00),
(5101, '2026-03-19 13:56', 'Entradas de partido', 'ENTRADAS', 795.00),
(5102, '2026-03-20 10:31', 'Venta de merchandising', 'MERCHANDISING', 59.00),
(5103, '2026-03-20 15:21', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 1700.00),
(5104, '2026-03-20 18:54', 'Venta de merchandising', 'MERCHANDISING', 447.00),
(5105, '2026-03-21 13:25', 'Entradas de partido', 'ENTRADAS', 1125.00),
(5106, '2026-03-24 18:22', 'Venta de merchandising', 'MERCHANDISING', 241.00),
(5107, '2026-03-25 10:56', 'Entradas de partido', 'ENTRADAS', 2495.00),
(5108, '2026-03-25 14:49', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 2050.00),
(5109, '2026-03-25 15:04', 'Entradas de partido', 'ENTRADAS', 1585.00),
(5110, '2026-03-26 12:39', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 400.00),
(5111, '2026-03-26 15:32', 'Abonos de temporada', 'ABONOS', 1200.00),
(5112, '2026-03-27 12:20', 'Entradas de partido', 'ENTRADAS', 1600.00),
(5113, '2026-03-28 13:15', 'Venta de merchandising', 'MERCHANDISING', 259.00),
(5114, '2026-03-31 12:48', 'Venta de merchandising', 'MERCHANDISING', 132.00),
(5115, '2026-04-01 18:00', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 500.00),
(5116, '2026-04-03 10:58', 'Venta de merchandising', 'MERCHANDISING', 331.00),
(5117, '2026-04-03 14:12', 'Entradas de partido', 'ENTRADAS', 1610.00),
(5118, '2026-04-04 17:54', 'Venta de merchandising', 'MERCHANDISING', 497.00),
(5119, '2026-04-04 18:43', 'Entradas de partido', 'ENTRADAS', 2435.00),
(5120, '2026-04-06 13:19', 'Venta de merchandising', 'MERCHANDISING', 35.00),
(5121, '2026-04-07 17:53', 'Venta de merchandising', 'MERCHANDISING', 481.00),
(5122, '2026-04-08 15:08', 'Entradas de partido', 'ENTRADAS', 2220.00),
(5123, '2026-04-09 17:19', 'Venta de merchandising', 'MERCHANDISING', 123.00),
(5124, '2026-04-10 15:56', 'Entradas de partido', 'ENTRADAS', 1910.00),
(5125, '2026-04-11 11:09', 'Venta de merchandising', 'MERCHANDISING', 305.00),
(5126, '2026-04-11 11:51', 'Venta de merchandising', 'MERCHANDISING', 407.00),
(5127, '2026-04-11 12:39', 'Venta de merchandising', 'MERCHANDISING', 191.00),
(5128, '2026-04-13 18:16', 'Abonos de temporada', 'ABONOS', 900.00),
(5129, '2026-04-14 17:19', 'Entradas de partido', 'ENTRADAS', 2480.00),
(5130, '2026-04-17 11:16', 'Venta de merchandising', 'MERCHANDISING', 234.00),
(5131, '2026-04-17 13:21', 'Venta de merchandising', 'MERCHANDISING', 154.00),
(5132, '2026-04-17 17:21', 'Entradas de partido', 'ENTRADAS', 1235.00),
(5133, '2026-04-17 20:06', 'Entradas de partido', 'ENTRADAS', 2340.00),
(5134, '2026-04-18 11:20', 'Entradas de partido', 'ENTRADAS', 2170.00),
(5135, '2026-04-20 18:19', 'Venta de merchandising', 'MERCHANDISING', 244.00),
(5136, '2026-04-21 09:18', 'Entradas de partido', 'ENTRADAS', 2625.00),
(5137, '2026-04-21 18:54', 'Entradas de partido', 'ENTRADAS', 2380.00),
(5138, '2026-04-22 13:34', 'Venta de merchandising', 'MERCHANDISING', 67.00),
(5139, '2026-04-24 10:41', 'Venta de merchandising', 'MERCHANDISING', 246.00),
(5140, '2026-04-27 10:37', 'Venta de merchandising', 'MERCHANDISING', 304.00),
(5141, '2026-04-27 20:17', 'Entradas de partido', 'ENTRADAS', 2595.00),
(5142, '2026-04-29 13:14', 'Venta de merchandising', 'MERCHANDISING', 177.00),
(5143, '2026-05-01 17:29', 'Venta de merchandising', 'MERCHANDISING', 356.00),
(5144, '2026-05-01 20:26', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 600.00),
(5145, '2026-05-02 12:27', 'Venta de merchandising', 'MERCHANDISING', 66.00),
(5146, '2026-05-06 17:15', 'Venta de merchandising', 'MERCHANDISING', 359.00),
(5147, '2026-05-07 13:39', 'Venta de merchandising', 'MERCHANDISING', 150.00),
(5148, '2026-05-07 19:15', 'Venta de merchandising', 'MERCHANDISING', 195.00),
(5149, '2026-05-07 19:34', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 1200.00),
(5150, '2026-05-08 11:16', 'Venta de merchandising', 'MERCHANDISING', 414.00),
(5151, '2026-05-08 15:17', 'Entradas de partido', 'ENTRADAS', 1380.00),
(5152, '2026-05-09 10:25', 'Entradas de partido', 'ENTRADAS', 1050.00),
(5153, '2026-05-09 11:11', 'Venta de merchandising', 'MERCHANDISING', 289.00),
(5154, '2026-05-10 15:05', 'Entradas de partido', 'ENTRADAS', 1130.00),
(5155, '2026-05-10 18:35', 'Entradas de partido', 'ENTRADAS', 1645.00),
(5156, '2026-05-11 10:01', 'Venta de merchandising', 'MERCHANDISING', 164.00),
(5157, '2026-05-11 17:10', 'Venta de merchandising', 'MERCHANDISING', 94.00),
(5158, '2026-05-13 12:08', 'Entradas de partido', 'ENTRADAS', 915.00),
(5159, '2026-05-13 14:14', 'Entradas de partido', 'ENTRADAS', 1070.00),
(5160, '2026-05-13 19:13', 'Venta de merchandising', 'MERCHANDISING', 134.00),
(5161, '2026-05-14 13:25', 'Entradas de partido', 'ENTRADAS', 1055.00),
(5162, '2026-05-14 14:14', 'Entradas de partido', 'ENTRADAS', 2830.00),
(5163, '2026-05-15 15:26', 'Entradas de partido', 'ENTRADAS', 1855.00),
(5164, '2026-05-15 19:06', 'Venta de merchandising', 'MERCHANDISING', 83.00),
(5165, '2026-05-16 18:43', 'Venta de merchandising', 'MERCHANDISING', 121.00),
(5166, '2026-05-18 19:11', 'Entradas de partido', 'ENTRADAS', 1800.00),
(5167, '2026-05-19 10:44', 'Venta de merchandising', 'MERCHANDISING', 487.00),
(5168, '2026-05-19 20:54', 'Entradas de partido', 'ENTRADAS', 1640.00),
(5169, '2026-05-20 13:25', 'Venta de merchandising', 'MERCHANDISING', 328.00),
(5170, '2026-05-22 11:49', 'Entradas de partido', 'ENTRADAS', 2530.00),
(5171, '2026-05-22 16:24', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 2650.00),
(5172, '2026-05-23 15:43', 'Entradas de partido', 'ENTRADAS', 1375.00),
(5173, '2026-05-23 18:51', 'Abonos de temporada', 'ABONOS', 800.00),
(5174, '2026-05-24 10:01', 'Entradas de partido', 'ENTRADAS', 1670.00),
(5175, '2026-05-24 14:30', 'Entradas de partido', 'ENTRADAS', 2175.00),
(5176, '2026-05-26 11:44', 'Entradas de partido', 'ENTRADAS', 1810.00),
(5177, '2026-05-26 13:12', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 1600.00),
(5178, '2026-05-26 18:40', 'Venta de merchandising', 'MERCHANDISING', 486.00),
(5179, '2026-05-26 19:23', 'Venta de merchandising', 'MERCHANDISING', 129.00),
(5180, '2026-05-27 14:57', 'Entradas de partido', 'ENTRADAS', 1185.00),
(5181, '2026-05-28 11:00', 'Venta de merchandising', 'MERCHANDISING', 127.00),
(5182, '2026-05-28 16:46', 'Entradas de partido', 'ENTRADAS', 2885.00),
(5183, '2026-05-29 10:22', 'Venta de merchandising', 'MERCHANDISING', 207.00),
(5184, '2026-05-29 19:30', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 2950.00),
(5185, '2026-06-01 12:46', 'Venta de merchandising', 'MERCHANDISING', 251.00),
(5186, '2026-06-01 13:51', 'Venta de merchandising', 'MERCHANDISING', 384.00),
(5187, '2026-06-01 17:41', 'Venta de merchandising', 'MERCHANDISING', 330.00),
(5188, '2026-06-01 20:55', 'Entradas de partido', 'ENTRADAS', 1845.00),
(5189, '2026-06-02 19:17', 'Venta de merchandising', 'MERCHANDISING', 462.00),
(5190, '2026-06-03 17:26', 'Venta de merchandising', 'MERCHANDISING', 283.00),
(5191, '2026-06-03 18:18', 'Entradas de partido', 'ENTRADAS', 1245.00),
(5192, '2026-06-04 14:21', 'Entradas de partido', 'ENTRADAS', 1570.00),
(5193, '2026-06-07 19:52', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 400.00),
(5194, '2026-06-09 17:45', 'Venta de merchandising', 'MERCHANDISING', 106.00),
(5195, '2026-06-11 12:22', 'Venta de merchandising', 'MERCHANDISING', 438.00),
(5196, '2026-06-11 19:22', 'Venta de merchandising', 'MERCHANDISING', 205.00),
(5197, '2026-06-12 11:08', 'Venta de merchandising', 'MERCHANDISING', 324.00),
(5198, '2026-06-16 13:48', 'Venta de merchandising', 'MERCHANDISING', 47.00),
(5199, '2026-06-16 20:44', 'Abonos de temporada', 'ABONOS', 1260.00),
(5200, '2026-06-17 19:27', 'Venta de merchandising', 'MERCHANDISING', 232.00),
(5201, '2026-06-19 11:46', 'Venta de merchandising', 'MERCHANDISING', 156.00),
(5202, '2026-06-19 12:29', 'Venta de merchandising', 'MERCHANDISING', 19.00),
(5203, '2026-06-20 10:10', 'Abonos de temporada', 'ABONOS', 1240.00),
(5204, '2026-06-20 17:08', 'Venta de merchandising', 'MERCHANDISING', 139.00),
(5205, '2026-06-21 18:40', 'Entradas de partido', 'ENTRADAS', 2880.00),
(5206, '2026-06-22 10:17', 'Venta de merchandising', 'MERCHANDISING', 467.00),
(5207, '2026-06-22 12:46', 'Venta de merchandising', 'MERCHANDISING', 178.00),
(5208, '2026-06-24 18:53', 'Venta de merchandising', 'MERCHANDISING', 187.00),
(5209, '2026-06-25 12:13', 'Entradas de partido', 'ENTRADAS', 1460.00),
(5210, '2026-06-26 17:27', 'Venta de merchandising', 'MERCHANDISING', 124.00),
(5211, '2026-06-27 19:09', 'Venta de merchandising', 'MERCHANDISING', 353.00),
(5212, '2026-06-27 19:52', 'Venta de merchandising', 'MERCHANDISING', 303.00),
(5213, '2026-06-30 19:49', 'Venta de merchandising', 'MERCHANDISING', 12.00),
(5214, '2026-07-02 10:40', 'Venta de merchandising', 'MERCHANDISING', 210.00),
(5215, '2026-07-03 16:16', 'Abonos de temporada', 'ABONOS', 620.00),
(5216, '2026-07-04 12:55', 'Venta de merchandising', 'MERCHANDISING', 280.00),
(5217, '2026-07-04 16:59', 'Abonos de temporada', 'ABONOS', 790.00),
(5218, '2026-07-04 17:52', 'Venta de merchandising', 'MERCHANDISING', 427.00),
(5219, '2026-07-05 15:49', 'Abonos de temporada', 'ABONOS', 640.00),
(5220, '2026-07-06 10:59', 'Entradas de partido', 'ENTRADAS', 1420.00),
(5221, '2026-07-07 17:49', 'Venta de merchandising', 'MERCHANDISING', 214.00),
(5222, '2026-07-08 13:10', 'Venta de merchandising', 'MERCHANDISING', 268.00),
(5223, '2026-07-09 18:35', 'Venta de merchandising', 'MERCHANDISING', 341.00),
(5224, '2026-07-10 10:19', 'Venta de merchandising', 'MERCHANDISING', 470.00),
(5225, '2026-07-10 18:01', 'Venta de merchandising', 'MERCHANDISING', 171.00),
(5226, '2026-07-11 20:25', 'Abonos de temporada', 'ABONOS', 1170.00),
(5227, '2026-07-13 18:36', 'Abonos de temporada', 'ABONOS', 670.00),
(5228, '2026-07-14 17:24', 'Venta de merchandising', 'MERCHANDISING', 62.00),
(5229, '2026-07-14 20:59', 'Abonos de temporada', 'ABONOS', 390.00),
(5230, '2026-07-16 18:59', 'Venta de merchandising', 'MERCHANDISING', 491.00),
(5231, '2026-07-17 11:09', 'Venta de merchandising', 'MERCHANDISING', 296.00),
(5232, '2026-07-17 19:14', 'Venta de merchandising', 'MERCHANDISING', 232.00),
(5233, '2026-07-18 09:04', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 300.00),
(5234, '2026-07-18 18:13', 'Venta de merchandising', 'MERCHANDISING', 129.00),
(5235, '2026-07-19 13:19', 'Abonos de temporada', 'ABONOS', 420.00),
(5236, '2026-07-19 17:22', 'Abonos de temporada', 'ABONOS', 620.00),
(5237, '2026-07-21 11:05', 'Venta de merchandising', 'MERCHANDISING', 111.00),
(5238, '2026-07-21 11:44', 'Venta de merchandising', 'MERCHANDISING', 242.00),
(5239, '2026-07-21 17:56', 'Venta de merchandising', 'MERCHANDISING', 167.00),
(5240, '2026-07-21 19:06', 'Abonos de temporada', 'ABONOS', 810.00),
(5241, '2026-07-22 12:49', 'Abonos de temporada', 'ABONOS', 180.00),
(5242, '2026-07-22 13:37', 'Venta de merchandising', 'MERCHANDISING', 407.00),
(5243, '2026-07-23 15:28', 'Entradas de partido', 'ENTRADAS', 2580.00),
(5244, '2026-07-24 19:55', 'Abonos de temporada', 'ABONOS', 1330.00),
(5245, '2026-07-25 12:54', 'Venta de merchandising', 'MERCHANDISING', 335.00),
(5246, '2026-07-25 18:54', 'Venta de merchandising', 'MERCHANDISING', 369.00),
(5247, '2026-07-25 18:59', 'Venta de merchandising', 'MERCHANDISING', 472.00),
(5248, '2026-07-28 13:37', 'Abonos de temporada', 'ABONOS', 840.00),
(5249, '2026-07-29 10:48', 'Venta de merchandising', 'MERCHANDISING', 24.00),
(5250, '2026-07-29 18:40', 'Venta de merchandising', 'MERCHANDISING', 257.00),
(5251, '2026-07-29 18:56', 'Abonos de temporada', 'ABONOS', 520.00),
(5252, '2026-07-30 11:33', 'Venta de merchandising', 'MERCHANDISING', 139.00),
(5253, '2026-07-30 11:43', 'Venta de merchandising', 'MERCHANDISING', 386.00),
(5254, '2026-08-01 10:12', 'Venta de merchandising', 'MERCHANDISING', 391.00),
(5255, '2026-08-01 19:44', 'Venta de merchandising', 'MERCHANDISING', 303.00),
(5256, '2026-08-03 12:39', 'Venta de merchandising', 'MERCHANDISING', 196.00),
(5257, '2026-08-04 12:10', 'Venta de merchandising', 'MERCHANDISING', 217.00),
(5258, '2026-08-04 19:39', 'Abonos de temporada', 'ABONOS', 670.00),
(5259, '2026-08-05 11:25', 'Entradas de partido', 'ENTRADAS', 1280.00),
(5260, '2026-08-05 12:13', 'Abonos de temporada', 'ABONOS', 910.00),
(5261, '2026-08-05 13:08', 'Venta de merchandising', 'MERCHANDISING', 139.00),
(5262, '2026-08-05 15:39', 'Abonos de temporada', 'ABONOS', 1280.00),
(5263, '2026-08-05 17:34', 'Venta de merchandising', 'MERCHANDISING', 222.00),
(5264, '2026-08-05 19:15', 'Venta de merchandising', 'MERCHANDISING', 143.00),
(5265, '2026-08-06 18:16', 'Venta de merchandising', 'MERCHANDISING', 330.00),
(5266, '2026-08-07 19:40', 'Abonos de temporada', 'ABONOS', 550.00),
(5267, '2026-08-08 14:20', 'Abonos de temporada', 'ABONOS', 1290.00),
(5268, '2026-08-08 15:44', 'Entradas de partido', 'ENTRADAS', 1545.00),
(5269, '2026-08-08 20:00', 'Abonos de temporada', 'ABONOS', 1100.00),
(5270, '2026-08-09 10:57', 'Abonos de temporada', 'ABONOS', 200.00),
(5271, '2026-08-10 17:50', 'Venta de merchandising', 'MERCHANDISING', 130.00),
(5272, '2026-08-10 18:16', 'Entradas de partido', 'ENTRADAS', 2160.00),
(5273, '2026-08-10 19:09', 'Entradas de partido', 'ENTRADAS', 1940.00),
(5274, '2026-08-10 19:44', 'Venta de merchandising', 'MERCHANDISING', 108.00),
(5275, '2026-08-10 19:59', 'Venta de merchandising', 'MERCHANDISING', 216.00),
(5276, '2026-08-10 20:26', 'Abonos de temporada', 'ABONOS', 1360.00),
(5277, '2026-08-11 18:47', 'Abonos de temporada', 'ABONOS', 1410.00),
(5278, '2026-08-11 20:45', 'Abonos de temporada', 'ABONOS', 630.00),
(5279, '2026-08-12 16:52', 'Entradas de partido', 'ENTRADAS', 990.00),
(5280, '2026-08-12 19:59', 'Venta de merchandising', 'MERCHANDISING', 209.00),
(5281, '2026-08-13 16:30', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 700.00),
(5282, '2026-08-14 11:48', 'Entradas de partido', 'ENTRADAS', 1105.00),
(5283, '2026-08-14 14:21', 'Abonos de temporada', 'ABONOS', 940.00),
(5284, '2026-08-14 18:07', 'Venta de merchandising', 'MERCHANDISING', 233.00),
(5285, '2026-08-14 18:51', 'Venta de merchandising', 'MERCHANDISING', 292.00),
(5286, '2026-08-14 19:37', 'Venta de merchandising', 'MERCHANDISING', 175.00),
(5287, '2026-08-15 13:07', 'Venta de merchandising', 'MERCHANDISING', 463.00),
(5288, '2026-08-15 19:25', 'Venta de merchandising', 'MERCHANDISING', 279.00),
(5289, '2026-08-17 12:45', 'Abonos de temporada', 'ABONOS', 450.00),
(5290, '2026-08-17 19:45', 'Venta de merchandising', 'MERCHANDISING', 100.00),
(5291, '2026-08-17 19:49', 'Abonos de temporada', 'ABONOS', 1420.00),
(5292, '2026-08-18 14:04', 'Abonos de temporada', 'ABONOS', 240.00),
(5293, '2026-08-19 09:29', 'Abonos de temporada', 'ABONOS', 350.00),
(5294, '2026-08-19 17:33', 'Venta de merchandising', 'MERCHANDISING', 67.00),
(5295, '2026-08-20 12:19', 'Venta de merchandising', 'MERCHANDISING', 371.00),
(5296, '2026-08-20 19:47', 'Venta de merchandising', 'MERCHANDISING', 296.00),
(5297, '2026-08-21 11:27', 'Abonos de temporada', 'ABONOS', 720.00),
(5298, '2026-08-21 11:47', 'Venta de merchandising', 'MERCHANDISING', 396.00),
(5299, '2026-08-21 15:42', 'Abonos de temporada', 'ABONOS', 1220.00),
(5300, '2026-08-22 09:10', 'Abonos de temporada', 'ABONOS', 190.00),
(5301, '2026-08-22 11:26', 'Venta de merchandising', 'MERCHANDISING', 175.00),
(5302, '2026-08-22 14:35', 'Abonos de temporada', 'ABONOS', 950.00),
(5303, '2026-08-22 17:33', 'Abonos de temporada', 'ABONOS', 410.00),
(5304, '2026-08-23 14:11', 'Abonos de temporada', 'ABONOS', 980.00),
(5305, '2026-08-23 16:35', 'Entradas de partido', 'ENTRADAS', 1460.00),
(5306, '2026-08-23 19:04', 'Abonos de temporada', 'ABONOS', 480.00),
(5307, '2026-08-24 14:30', 'Abonos de temporada', 'ABONOS', 390.00),
(5308, '2026-08-24 14:52', 'Abonos de temporada', 'ABONOS', 1250.00),
(5309, '2026-08-24 17:49', 'Abonos de temporada', 'ABONOS', 1090.00),
(5310, '2026-08-26 12:43', 'Abonos de temporada', 'ABONOS', 300.00),
(5311, '2026-08-26 19:43', 'Venta de merchandising', 'MERCHANDISING', 279.00),
(5312, '2026-08-27 09:14', 'Entradas de partido', 'ENTRADAS', 2435.00),
(5313, '2026-08-27 13:24', 'Abonos de temporada', 'ABONOS', 810.00),
(5314, '2026-08-28 10:45', 'Venta de merchandising', 'MERCHANDISING', 371.00),
(5315, '2026-08-28 15:37', 'Abonos de temporada', 'ABONOS', 740.00),
(5316, '2026-08-29 15:39', 'Entradas de partido', 'ENTRADAS', 1085.00),
(5317, '2026-08-30 11:52', 'Abonos de temporada', 'ABONOS', 180.00),
(5318, '2026-08-31 10:49', 'Abonos de temporada', 'ABONOS', 1490.00),
(5319, '2026-08-31 17:01', 'Venta de merchandising', 'MERCHANDISING', 162.00),
(5320, '2026-08-31 17:25', 'Venta de merchandising', 'MERCHANDISING', 730.00),
(5321, '2026-09-01 18:02', 'Abonos de temporada', 'ABONOS', 1080.00),
(5322, '2026-09-02 12:12', 'Venta de merchandising', 'MERCHANDISING', 222.00),
(5323, '2026-09-02 12:20', 'Venta de merchandising', 'MERCHANDISING', 146.00),
(5324, '2026-09-02 13:08', 'Entradas de partido', 'ENTRADAS', 1365.00),
(5325, '2026-09-03 10:27', 'Entradas de partido', 'ENTRADAS', 805.00),
(5326, '2026-09-03 10:52', 'Abonos de temporada', 'ABONOS', 1480.00),
(5327, '2026-09-04 14:15', 'Entradas de partido', 'ENTRADAS', 2535.00),
(5328, '2026-09-05 14:34', 'Entradas de partido', 'ENTRADAS', 2785.00),
(5329, '2026-09-05 16:10', 'Entradas de partido', 'ENTRADAS', 1375.00),
(5330, '2026-09-05 17:35', 'Abonos de temporada', 'ABONOS', 1080.00),
(5331, '2026-09-07 14:29', 'Abonos de temporada', 'ABONOS', 1230.00),
(5332, '2026-09-07 17:34', 'Venta de merchandising', 'MERCHANDISING', 172.00),
(5333, '2026-09-08 12:43', 'Entradas de partido', 'ENTRADAS', 2595.00),
(5334, '2026-09-09 10:50', 'Abonos de temporada', 'ABONOS', 910.00),
(5335, '2026-09-09 12:27', 'Abonos de temporada', 'ABONOS', 820.00),
(5336, '2026-09-10 12:46', 'Venta de merchandising', 'MERCHANDISING', 389.00),
(5337, '2026-09-10 13:36', 'Abonos de temporada', 'ABONOS', 1480.00),
(5338, '2026-09-10 17:13', 'Abonos de temporada', 'ABONOS', 1490.00),
(5339, '2026-09-10 17:21', 'Venta de merchandising', 'MERCHANDISING', 219.00),
(5340, '2026-09-12 13:15', 'Venta de merchandising', 'MERCHANDISING', 321.00),
(5341, '2026-09-12 16:27', 'Abonos de temporada', 'ABONOS', 560.00),
(5342, '2026-09-12 18:19', 'Venta de merchandising', 'MERCHANDISING', 163.00),
(5343, '2026-09-12 19:04', 'Venta de merchandising', 'MERCHANDISING', 335.00),
(5344, '2026-09-14 13:22', 'Abonos de temporada', 'ABONOS', 940.00),
(5345, '2026-09-14 15:03', 'Abonos de temporada', 'ABONOS', 1360.00),
(5346, '2026-09-15 10:29', 'Venta de merchandising', 'MERCHANDISING', 112.00),
(5347, '2026-09-15 14:51', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 1800.00),
(5348, '2026-09-16 12:37', 'Entradas de partido', 'ENTRADAS', 1130.00),
(5349, '2026-09-17 10:25', 'Venta de merchandising', 'MERCHANDISING', 151.00),
(5350, '2026-09-17 15:32', 'Abonos de temporada', 'ABONOS', 380.00),
(5351, '2026-09-17 17:20', 'Venta de merchandising', 'MERCHANDISING', 175.00),
(5352, '2026-09-17 17:28', 'Venta de merchandising', 'MERCHANDISING', 66.00),
(5353, '2026-09-19 11:07', 'Entradas de partido', 'ENTRADAS', 2675.00),
(5354, '2026-09-19 11:51', 'Venta de merchandising', 'MERCHANDISING', 162.00),
(5355, '2026-09-19 13:26', 'Abonos de temporada', 'ABONOS', 1150.00),
(5356, '2026-09-20 16:27', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 2800.00),
(5357, '2026-09-22 12:13', 'Entradas de partido', 'ENTRADAS', 1965.00),
(5358, '2026-09-22 14:50', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 2400.00),
(5359, '2026-09-23 20:03', 'Entradas de partido', 'ENTRADAS', 695.00),
(5360, '2026-09-24 09:31', 'Entradas de partido', 'ENTRADAS', 2455.00),
(5361, '2026-09-24 11:05', 'Abonos de temporada', 'ABONOS', 1040.00),
(5362, '2026-09-24 12:43', 'Venta de merchandising', 'MERCHANDISING', 309.00),
(5363, '2026-09-24 12:46', 'Venta de merchandising', 'MERCHANDISING', 113.00),
(5364, '2026-09-24 18:26', 'Venta de merchandising', 'MERCHANDISING', 301.00),
(5365, '2026-09-25 12:09', 'Entradas de partido', 'ENTRADAS', 1120.00),
(5366, '2026-09-25 17:00', 'Venta de merchandising', 'MERCHANDISING', 344.00),
(5367, '2026-09-25 17:10', 'Entradas de partido', 'ENTRADAS', 915.00),
(5368, '2026-09-25 18:19', 'Venta de merchandising', 'MERCHANDISING', 105.00),
(5369, '2026-09-26 19:54', 'Venta de merchandising', 'MERCHANDISING', 140.00),
(5370, '2026-09-26 20:33', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 1000.00),
(5371, '2026-09-27 13:51', 'Entradas de partido', 'ENTRADAS', 900.00),
(5372, '2026-09-27 17:50', 'Entradas de partido', 'ENTRADAS', 1450.00),
(5373, '2026-09-28 13:09', 'Venta de merchandising', 'MERCHANDISING', 384.00),
(5374, '2026-09-29 10:26', 'Venta de merchandising', 'MERCHANDISING', 122.00),
(5375, '2026-09-29 10:57', 'Entradas de partido', 'ENTRADAS', 1235.00),
(5376, '2026-09-30 17:08', 'Venta de merchandising', 'MERCHANDISING', 144.00),
(5377, '2026-09-30 19:33', 'Venta de merchandising', 'MERCHANDISING', 595.00),
(5378, '2026-10-01 13:28', 'Venta de merchandising', 'MERCHANDISING', 217.00),
(5379, '2026-10-02 16:16', 'Entradas de partido', 'ENTRADAS', 2200.00),
(5380, '2026-10-04 10:08', 'Entradas de partido', 'ENTRADAS', 2155.00),
(5381, '2026-10-04 10:25', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 1800.00),
(5382, '2026-10-05 16:03', 'Entradas de partido', 'ENTRADAS', 1895.00),
(5383, '2026-10-05 18:01', 'Entradas de partido', 'ENTRADAS', 2965.00),
(5384, '2026-10-06 18:18', 'Entradas de partido', 'ENTRADAS', 2145.00),
(5385, '2026-10-06 18:45', 'Venta de merchandising', 'MERCHANDISING', 81.00),
(5386, '2026-10-06 20:36', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 600.00),
(5387, '2026-10-07 10:42', 'Venta de merchandising', 'MERCHANDISING', 333.00),
(5388, '2026-10-07 14:50', 'Abonos de temporada', 'ABONOS', 870.00),
(5389, '2026-10-09 12:01', 'Venta de merchandising', 'MERCHANDISING', 295.00),
(5390, '2026-10-09 13:02', 'Venta de merchandising', 'MERCHANDISING', 291.00),
(5391, '2026-10-10 14:23', 'Entradas de partido', 'ENTRADAS', 2150.00),
(5392, '2026-10-10 20:34', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 2500.00),
(5393, '2026-10-12 12:18', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 1150.00),
(5394, '2026-10-12 16:45', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 1050.00),
(5395, '2026-10-12 19:05', 'Venta de merchandising', 'MERCHANDISING', 288.00),
(5396, '2026-10-14 09:51', 'Entradas de partido', 'ENTRADAS', 2510.00),
(5397, '2026-10-14 12:22', 'Venta de merchandising', 'MERCHANDISING', 449.00),
(5398, '2026-10-14 17:47', 'Venta de merchandising', 'MERCHANDISING', 156.00),
(5399, '2026-10-14 18:17', 'Entradas de partido', 'ENTRADAS', 2315.00),
(5400, '2026-10-15 11:34', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 800.00),
(5401, '2026-10-15 12:05', 'Entradas de partido', 'ENTRADAS', 2970.00),
(5402, '2026-10-15 12:38', 'Venta de merchandising', 'MERCHANDISING', 331.00),
(5403, '2026-10-17 19:22', 'Venta de merchandising', 'MERCHANDISING', 334.00),
(5404, '2026-10-18 09:34', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 2300.00),
(5405, '2026-10-21 17:09', 'Venta de merchandising', 'MERCHANDISING', 124.00),
(5406, '2026-10-22 18:54', 'Venta de merchandising', 'MERCHANDISING', 106.00),
(5407, '2026-10-23 09:56', 'Entradas de partido', 'ENTRADAS', 1880.00),
(5408, '2026-10-24 18:42', 'Venta de merchandising', 'MERCHANDISING', 507.00),
(5409, '2026-10-25 10:33', 'Abonos de temporada', 'ABONOS', 780.00),
(5410, '2026-10-27 14:49', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 2600.00),
(5411, '2026-10-28 11:10', 'Venta de merchandising', 'MERCHANDISING', 167.00),
(5412, '2026-10-28 18:15', 'Entradas de partido', 'ENTRADAS', 2250.00),
(5413, '2026-10-30 12:30', 'Venta de merchandising', 'MERCHANDISING', 372.00),
(5414, '2026-10-30 17:02', 'Venta de merchandising', 'MERCHANDISING', 94.00),
(5415, '2026-10-30 20:24', 'Abonos de temporada', 'ABONOS', 550.00),
(5416, '2026-11-01 09:17', 'Entradas de partido', 'ENTRADAS', 2125.00),
(5417, '2026-11-02 11:13', 'Venta de merchandising', 'MERCHANDISING', 197.00),
(5418, '2026-11-02 17:44', 'Venta de merchandising', 'MERCHANDISING', 83.00),
(5419, '2026-11-02 18:28', 'Venta de merchandising', 'MERCHANDISING', 12.00),
(5420, '2026-11-03 13:49', 'Venta de merchandising', 'MERCHANDISING', 28.00),
(5421, '2026-11-03 16:20', 'Abonos de temporada', 'ABONOS', 600.00),
(5422, '2026-11-03 18:25', 'Entradas de partido', 'ENTRADAS', 1310.00),
(5423, '2026-11-04 15:30', 'Entradas de partido', 'ENTRADAS', 1580.00),
(5424, '2026-11-04 18:28', 'Venta de merchandising', 'MERCHANDISING', 281.00),
(5425, '2026-11-05 13:03', 'Venta de merchandising', 'MERCHANDISING', 188.00),
(5426, '2026-11-05 14:03', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 3000.00),
(5427, '2026-11-05 17:14', 'Venta de merchandising', 'MERCHANDISING', 89.00),
(5428, '2026-11-06 10:27', 'Entradas de partido', 'ENTRADAS', 2985.00),
(5429, '2026-11-06 11:21', 'Venta de merchandising', 'MERCHANDISING', 375.00),
(5430, '2026-11-06 19:06', 'Venta de merchandising', 'MERCHANDISING', 300.00),
(5431, '2026-11-07 11:21', 'Venta de merchandising', 'MERCHANDISING', 240.00),
(5432, '2026-11-09 13:04', 'Venta de merchandising', 'MERCHANDISING', 194.00),
(5433, '2026-11-09 18:37', 'Entradas de partido', 'ENTRADAS', 875.00),
(5434, '2026-11-09 19:46', 'Venta de merchandising', 'MERCHANDISING', 454.00),
(5435, '2026-11-10 11:57', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 2000.00),
(5436, '2026-11-10 13:18', 'Venta de merchandising', 'MERCHANDISING', 143.00),
(5437, '2026-11-11 14:20', 'Abonos de temporada', 'ABONOS', 400.00),
(5438, '2026-11-11 18:56', 'Entradas de partido', 'ENTRADAS', 2040.00),
(5439, '2026-11-14 18:03', 'Venta de merchandising', 'MERCHANDISING', 448.00),
(5440, '2026-11-14 19:28', 'Venta de merchandising', 'MERCHANDISING', 251.00),
(5441, '2026-11-15 09:28', 'Entradas de partido', 'ENTRADAS', 2085.00),
(5442, '2026-11-16 11:08', 'Venta de merchandising', 'MERCHANDISING', 204.00),
(5443, '2026-11-17 13:13', 'Venta de merchandising', 'MERCHANDISING', 584.00),
(5444, '2026-11-17 17:19', 'Entradas de partido', 'ENTRADAS', 1815.00),
(5445, '2026-11-17 18:18', 'Entradas de partido', 'ENTRADAS', 870.00),
(5446, '2026-11-17 19:25', 'Entradas de partido', 'ENTRADAS', 1010.00),
(5447, '2026-11-18 13:18', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 3000.00),
(5448, '2026-11-18 19:21', 'Abonos de temporada', 'ABONOS', 500.00),
(5449, '2026-11-19 16:32', 'Entradas de partido', 'ENTRADAS', 610.00),
(5450, '2026-11-20 10:41', 'Venta de merchandising', 'MERCHANDISING', 341.00),
(5451, '2026-11-20 11:08', 'Venta de merchandising', 'MERCHANDISING', 292.00),
(5452, '2026-11-20 13:31', 'Venta de merchandising', 'MERCHANDISING', 12.00),
(5453, '2026-11-20 17:38', 'Entradas de partido', 'ENTRADAS', 2290.00),
(5454, '2026-11-20 17:50', 'Venta de merchandising', 'MERCHANDISING', 67.00),
(5455, '2026-11-21 10:05', 'Venta de merchandising', 'MERCHANDISING', 112.00),
(5456, '2026-11-21 10:13', 'Venta de merchandising', 'MERCHANDISING', 298.00),
(5457, '2026-11-21 13:36', 'Venta de merchandising', 'MERCHANDISING', 89.00),
(5458, '2026-11-22 12:27', 'Entradas de partido', 'ENTRADAS', 2405.00),
(5459, '2026-11-23 12:54', 'Abonos de temporada', 'ABONOS', 500.00),
(5460, '2026-11-23 12:57', 'Venta de merchandising', 'MERCHANDISING', 259.00),
(5461, '2026-11-23 13:33', 'Venta de merchandising', 'MERCHANDISING', 12.00),
(5462, '2026-11-23 18:22', 'Entradas de partido', 'ENTRADAS', 1675.00),
(5463, '2026-11-24 10:22', 'Venta de merchandising', 'MERCHANDISING', 85.00),
(5464, '2026-11-24 12:33', 'Venta de merchandising', 'MERCHANDISING', 145.00),
(5465, '2026-11-24 12:56', 'Venta de merchandising', 'MERCHANDISING', 330.00),
(5466, '2026-11-25 09:24', 'Campaña de accionistas', 'CAMPANAS_ACCIONISTAS', 2000.00),
(5467, '2026-11-25 10:18', 'Venta de merchandising', 'MERCHANDISING', 213.00),
(5468, '2026-11-26 12:43', 'Venta de merchandising', 'MERCHANDISING', 35.00),
(5469, '2026-11-27 11:03', 'Venta de merchandising', 'MERCHANDISING', 339.00),
(5470, '2026-11-27 19:29', 'Venta de merchandising', 'MERCHANDISING', 217.00),
(5471, '2026-11-28 10:58', 'Venta de merchandising', 'MERCHANDISING', 381.00),
(5472, '2026-11-28 17:12', 'Entradas de partido', 'ENTRADAS', 2595.00),
(5473, '2026-11-28 17:17', 'Venta de merchandising', 'MERCHANDISING', 305.00),
(5474, '2026-11-29 09:05', 'Entradas de partido', 'ENTRADAS', 730.00),
(5475, '2026-11-30 17:41', 'Venta de merchandising', 'MERCHANDISING', 372.00);

INSERT INTO "LineaVenta" ("id_venta", "id_producto", "unidades", "precio_unitario") VALUES
(5002, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 4, 12.00),
(5002, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 4, 19.00),
(5002, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 1, 35.00),
(5002, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 1, 38.00),
(5002, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 1, 65.00),
(5003, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 2, 65.00),
(5003, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 2, 19.00),
(5003, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 3, 16.00),
(5005, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 3, 12.00),
(5005, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 1, 35.00),
(5005, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 4, 19.00),
(5005, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 2, 15.00),
(5006, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 2, 38.00),
(5006, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 1, 65.00),
(5006, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 3, 19.00),
(5006, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 3, 16.00),
(5006, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 3, 15.00),
(5007, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 4, 16.00),
(5007, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 1, 19.00),
(5011, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 1, 12.00),
(5017, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 1, 12.00),
(5017, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 3, 35.00),
(5019, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 1, 35.00),
(5019, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 2, 19.00),
(5019, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 1, 35.00),
(5020, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 2, 38.00),
(5020, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 3, 12.00),
(5020, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 4, 35.00),
(5020, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 1, 19.00),
(5020, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 4, 16.00),
(5022, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 4, 35.00),
(5022, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 2, 15.00),
(5022, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 3, 38.00),
(5022, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 4, 65.00),
(5022, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 3, 19.00),
(5026, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 4, 38.00),
(5026, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 2, 35.00),
(5026, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 1, 35.00),
(5026, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 1, 65.00),
(5027, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 2, 35.00),
(5027, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 3, 12.00),
(5027, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5027, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 4, 35.00),
(5029, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 4, 19.00),
(5029, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 2, 38.00),
(5031, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 2, 35.00),
(5031, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 3, 38.00),
(5031, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 1, 12.00),
(5031, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 2, 16.00),
(5033, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 1, 35.00),
(5033, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 3, 35.00),
(5033, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 2, 16.00),
(5033, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 1, 38.00),
(5033, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 4, 65.00),
(5037, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 2, 38.00),
(5037, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 2, 12.00),
(5037, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 2, 35.00),
(5037, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 3, 16.00),
(5037, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5040, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5040, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 3, 38.00),
(5040, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 1, 35.00),
(5040, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 3, 35.00),
(5042, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 4, 15.00),
(5042, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 1, 35.00),
(5042, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 2, 35.00),
(5044, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 4, 12.00),
(5044, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 4, 35.00),
(5047, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 4, 38.00),
(5047, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 3, 65.00),
(5047, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 1, 35.00),
(5047, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 2, 35.00),
(5047, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 1, 12.00),
(5052, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 3, 15.00),
(5052, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 1, 65.00),
(5057, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 4, 19.00),
(5057, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 4, 38.00),
(5057, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 4, 15.00),
(5057, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 4, 12.00),
(5061, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 4, 35.00),
(5061, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 4, 65.00),
(5061, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 3, 19.00),
(5062, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 2, 19.00),
(5062, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 4, 65.00),
(5062, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 2, 16.00),
(5062, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 2, 35.00),
(5063, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 1, 35.00),
(5063, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 1, 12.00),
(5067, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 4, 35.00),
(5067, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 1, 38.00),
(5067, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 4, 65.00),
(5067, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 2, 16.00),
(5067, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 2, 35.00),
(5069, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 2, 15.00),
(5069, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 2, 35.00),
(5069, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 1, 35.00),
(5070, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 2, 19.00),
(5070, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 1, 35.00),
(5070, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 2, 35.00),
(5070, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5070, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 4, 16.00),
(5072, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5072, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 4, 65.00),
(5072, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 4, 38.00),
(5072, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 2, 12.00),
(5072, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 1, 35.00),
(5075, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 2, 38.00),
(5075, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 3, 35.00),
(5075, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 1, 65.00),
(5080, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5080, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 3, 65.00),
(5080, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 4, 35.00),
(5081, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 1, 19.00),
(5081, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 4, 12.00),
(5081, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 4, 35.00),
(5083, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 4, 12.00),
(5083, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 2, 65.00),
(5084, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 2, 12.00),
(5084, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 2, 15.00),
(5084, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 2, 35.00),
(5084, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 4, 16.00),
(5088, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 3, 16.00),
(5088, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 1, 12.00),
(5088, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 3, 35.00),
(5088, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 3, 19.00),
(5088, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 1, 38.00),
(5089, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 2, 35.00),
(5089, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 3, 12.00),
(5089, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 2, 15.00),
(5089, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 3, 19.00),
(5089, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 2, 16.00),
(5090, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5090, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 3, 35.00),
(5090, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 2, 65.00),
(5090, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 2, 35.00),
(5096, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 2, 35.00),
(5096, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 4, 15.00),
(5096, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 1, 19.00),
(5100, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 3, 35.00),
(5100, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 3, 19.00),
(5100, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 2, 35.00),
(5102, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 1, 35.00),
(5102, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 2, 12.00),
(5104, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 4, 65.00),
(5104, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 1, 35.00),
(5104, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 4, 38.00),
(5106, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 3, 38.00),
(5106, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 2, 35.00),
(5106, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 3, 19.00),
(5113, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 2, 38.00),
(5113, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 2, 15.00),
(5113, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 4, 12.00),
(5113, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 3, 35.00),
(5114, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 1, 12.00),
(5114, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5114, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 3, 35.00),
(5116, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 4, 12.00),
(5116, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 4, 38.00),
(5116, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 2, 35.00),
(5116, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 1, 16.00),
(5116, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 3, 15.00),
(5118, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 2, 15.00),
(5118, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 1, 35.00),
(5118, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 4, 35.00),
(5118, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 4, 65.00),
(5118, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 2, 16.00),
(5120, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 1, 35.00),
(5121, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 1, 35.00),
(5121, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 3, 35.00),
(5121, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 4, 65.00),
(5121, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 3, 12.00),
(5121, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 3, 15.00),
(5123, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 1, 35.00),
(5123, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 1, 12.00),
(5123, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 4, 19.00),
(5125, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 1, 35.00),
(5125, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 1, 38.00),
(5125, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 4, 16.00),
(5125, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 2, 19.00),
(5125, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 2, 65.00),
(5126, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 2, 16.00),
(5126, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 2, 15.00),
(5126, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 3, 38.00),
(5126, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 3, 65.00),
(5126, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 3, 12.00),
(5127, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 3, 35.00),
(5127, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 2, 35.00),
(5127, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 1, 16.00),
(5130, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 2, 35.00),
(5130, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 1, 12.00),
(5130, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 4, 38.00),
(5131, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 1, 35.00),
(5131, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 2, 19.00),
(5131, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 1, 16.00),
(5131, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 1, 35.00),
(5131, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 2, 15.00),
(5135, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 3, 35.00),
(5135, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5135, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 3, 16.00),
(5135, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 2, 38.00),
(5138, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 1, 16.00),
(5138, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5138, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 3, 12.00),
(5139, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 4, 38.00),
(5139, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 2, 35.00),
(5139, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 2, 12.00),
(5140, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 2, 12.00),
(5140, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 4, 35.00),
(5140, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 4, 35.00),
(5142, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 1, 35.00),
(5142, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 2, 65.00),
(5142, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 1, 12.00),
(5143, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 2, 16.00),
(5143, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 1, 19.00),
(5143, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 3, 15.00),
(5143, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 4, 65.00),
(5145, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 3, 12.00),
(5145, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 2, 15.00),
(5146, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 4, 35.00),
(5146, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 4, 38.00),
(5146, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 2, 16.00),
(5146, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 1, 35.00),
(5147, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 3, 15.00),
(5147, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 3, 35.00),
(5148, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 2, 38.00),
(5148, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 1, 19.00),
(5148, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 2, 15.00),
(5148, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 2, 35.00),
(5150, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 3, 65.00),
(5150, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 3, 35.00),
(5150, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 3, 38.00),
(5153, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 4, 35.00),
(5153, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 2, 65.00),
(5153, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 1, 19.00),
(5156, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 2, 35.00),
(5156, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 4, 16.00),
(5156, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 2, 15.00),
(5157, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 2, 35.00),
(5157, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 2, 12.00),
(5160, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 4, 16.00),
(5160, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 1, 35.00),
(5160, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 1, 35.00),
(5164, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 1, 35.00),
(5164, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 4, 12.00),
(5165, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 1, 38.00),
(5165, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 2, 19.00),
(5165, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 3, 15.00),
(5167, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 3, 65.00),
(5167, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 4, 19.00),
(5167, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 2, 38.00),
(5167, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 4, 35.00),
(5169, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 3, 16.00),
(5169, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 4, 35.00),
(5169, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 4, 35.00),
(5178, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 4, 65.00),
(5178, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 2, 35.00),
(5178, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 1, 35.00),
(5178, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 3, 15.00),
(5178, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 4, 19.00),
(5179, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 1, 38.00),
(5179, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5179, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 4, 19.00),
(5181, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 2, 35.00),
(5181, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 3, 19.00),
(5183, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 1, 19.00),
(5183, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 3, 12.00),
(5183, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 4, 38.00),
(5185, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 3, 16.00),
(5185, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 2, 19.00),
(5185, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 1, 35.00),
(5185, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 2, 65.00),
(5186, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 4, 65.00),
(5186, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 2, 38.00),
(5186, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 4, 12.00),
(5187, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 4, 12.00),
(5187, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 4, 38.00),
(5187, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 2, 65.00),
(5189, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 1, 19.00),
(5189, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 3, 65.00),
(5189, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 2, 16.00),
(5189, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 2, 38.00),
(5189, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 4, 35.00),
(5190, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 3, 38.00),
(5190, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 4, 16.00),
(5190, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 3, 35.00),
(5194, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 2, 35.00),
(5194, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 3, 12.00),
(5195, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 4, 65.00),
(5195, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 4, 35.00),
(5195, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 2, 19.00),
(5196, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 3, 35.00),
(5196, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 4, 19.00),
(5196, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 2, 12.00),
(5197, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 4, 38.00),
(5197, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 2, 19.00),
(5197, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 2, 35.00),
(5197, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 4, 16.00),
(5198, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 1, 35.00),
(5198, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 1, 12.00),
(5200, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 1, 35.00),
(5200, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 2, 19.00),
(5200, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 1, 38.00),
(5200, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 3, 35.00),
(5200, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 1, 16.00),
(5201, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 2, 35.00),
(5201, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 1, 16.00),
(5201, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 2, 35.00),
(5202, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 1, 19.00),
(5204, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 3, 35.00),
(5204, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5204, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 1, 19.00),
(5206, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 3, 16.00),
(5206, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5206, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 3, 19.00),
(5206, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 3, 65.00),
(5206, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 4, 38.00),
(5207, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 2, 19.00),
(5207, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 4, 35.00),
(5208, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 1, 65.00),
(5208, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 2, 15.00),
(5208, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 1, 16.00),
(5208, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 2, 38.00),
(5210, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 2, 38.00),
(5210, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 4, 12.00),
(5211, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 2, 35.00),
(5211, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 1, 12.00),
(5211, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 3, 65.00),
(5211, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 4, 19.00),
(5212, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 2, 35.00),
(5212, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 3, 65.00),
(5212, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 2, 19.00),
(5213, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 1, 12.00),
(5214, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 2, 15.00),
(5214, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 3, 19.00),
(5214, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 2, 12.00),
(5214, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 4, 16.00),
(5214, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 1, 35.00),
(5216, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5216, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 2, 65.00),
(5216, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 4, 19.00),
(5216, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 2, 12.00),
(5216, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 1, 35.00),
(5218, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 3, 35.00),
(5218, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 4, 19.00),
(5218, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 1, 35.00),
(5218, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 1, 16.00),
(5218, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 3, 65.00),
(5221, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 1, 35.00),
(5221, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 1, 38.00),
(5221, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 3, 12.00),
(5221, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 3, 35.00),
(5222, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 4, 16.00),
(5222, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 3, 15.00),
(5222, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 1, 19.00),
(5222, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 4, 35.00),
(5223, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 2, 38.00),
(5223, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 3, 65.00),
(5223, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 2, 35.00),
(5224, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 4, 38.00),
(5224, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 2, 65.00),
(5224, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 4, 12.00),
(5224, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 4, 35.00),
(5225, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 3, 38.00),
(5225, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 3, 19.00),
(5228, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 2, 16.00),
(5228, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 2, 15.00),
(5230, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 4, 35.00),
(5230, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 2, 12.00),
(5230, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 2, 65.00),
(5230, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 3, 19.00),
(5230, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 4, 35.00),
(5231, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 2, 35.00),
(5231, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 4, 35.00),
(5231, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 1, 38.00),
(5231, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 3, 16.00),
(5232, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 1, 65.00),
(5232, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 1, 35.00),
(5232, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 2, 12.00),
(5232, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 2, 16.00),
(5232, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 4, 19.00),
(5234, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 3, 15.00),
(5234, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 1, 19.00),
(5234, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 1, 65.00),
(5237, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5237, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 3, 16.00),
(5237, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 4, 12.00),
(5238, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 4, 35.00),
(5238, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 1, 19.00),
(5238, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 1, 35.00),
(5238, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 3, 16.00),
(5239, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 1, 12.00),
(5239, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 4, 35.00),
(5239, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5242, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 2, 35.00),
(5242, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 3, 16.00),
(5242, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 4, 35.00),
(5242, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 1, 35.00),
(5242, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 3, 38.00),
(5245, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 3, 65.00),
(5245, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 1, 35.00),
(5245, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 3, 35.00),
(5246, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 4, 16.00),
(5246, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 4, 65.00),
(5246, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 3, 15.00),
(5247, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 3, 65.00),
(5247, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 3, 35.00),
(5247, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 4, 35.00),
(5247, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 2, 16.00),
(5249, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 2, 12.00),
(5250, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 2, 19.00),
(5250, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 3, 35.00),
(5250, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 3, 38.00),
(5252, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 1, 12.00),
(5252, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 3, 19.00),
(5252, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 2, 35.00),
(5253, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 4, 35.00),
(5253, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 4, 35.00),
(5253, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 4, 19.00),
(5253, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 2, 15.00),
(5254, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 4, 19.00),
(5254, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 3, 35.00),
(5254, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 3, 35.00),
(5254, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 3, 35.00),
(5255, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5255, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 2, 35.00),
(5255, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 3, 16.00),
(5255, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 3, 35.00),
(5255, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 1, 65.00),
(5256, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 3, 35.00),
(5256, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 4, 19.00),
(5256, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5257, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 4, 38.00),
(5257, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 1, 65.00),
(5261, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 4, 19.00),
(5261, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5261, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 3, 16.00),
(5263, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 2, 38.00),
(5263, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 4, 19.00),
(5263, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 1, 35.00),
(5263, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 1, 35.00),
(5264, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 2, 15.00),
(5264, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 3, 19.00),
(5264, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 2, 16.00),
(5264, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 2, 12.00),
(5265, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 4, 65.00),
(5265, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 1, 35.00),
(5265, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 1, 35.00),
(5271, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 1, 38.00),
(5271, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5271, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 1, 12.00),
(5271, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 1, 65.00),
(5274, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 1, 19.00),
(5274, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 2, 12.00),
(5274, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 2, 15.00),
(5274, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 1, 35.00),
(5275, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 4, 35.00),
(5275, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 4, 19.00),
(5280, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5280, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 2, 12.00),
(5280, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 1, 65.00),
(5280, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 3, 35.00),
(5284, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 3, 65.00),
(5284, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 2, 19.00),
(5285, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 3, 15.00),
(5285, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 3, 16.00),
(5285, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 1, 35.00),
(5285, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 4, 35.00),
(5285, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 2, 12.00),
(5286, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 2, 35.00),
(5286, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 3, 35.00),
(5287, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 3, 15.00),
(5287, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 4, 65.00),
(5287, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 1, 12.00),
(5287, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 2, 38.00),
(5287, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 2, 35.00),
(5288, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 4, 15.00),
(5288, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 3, 35.00),
(5288, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 3, 38.00),
(5290, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 1, 35.00),
(5290, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 1, 65.00),
(5294, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 2, 16.00),
(5294, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 1, 35.00),
(5295, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 2, 15.00),
(5295, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 1, 65.00),
(5295, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 4, 38.00),
(5295, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 1, 19.00),
(5295, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 3, 35.00),
(5296, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 4, 12.00),
(5296, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 2, 38.00),
(5296, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 3, 35.00),
(5296, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 2, 16.00),
(5296, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 1, 35.00),
(5298, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 4, 15.00),
(5298, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 2, 38.00),
(5298, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 4, 65.00),
(5301, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 1, 35.00),
(5301, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 4, 35.00),
(5311, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 3, 35.00),
(5311, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 3, 35.00),
(5311, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 1, 38.00),
(5311, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 1, 16.00),
(5311, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5314, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 4, 35.00),
(5314, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 3, 38.00),
(5314, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 3, 19.00),
(5314, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 3, 16.00),
(5314, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 1, 12.00),
(5319, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 3, 15.00),
(5319, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 1, 12.00),
(5319, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 3, 35.00),
(5320, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 4, 35.00),
(5320, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 2, 19.00),
(5320, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 4, 65.00),
(5320, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 4, 38.00),
(5320, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 4, 35.00),
(5322, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 3, 35.00),
(5322, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 3, 12.00),
(5322, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 1, 16.00),
(5322, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 1, 65.00),
(5323, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 1, 16.00),
(5323, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 2, 65.00),
(5332, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 1, 19.00),
(5332, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 2, 35.00),
(5332, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 1, 35.00),
(5332, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 3, 16.00),
(5336, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 3, 35.00),
(5336, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 2, 35.00),
(5336, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 3, 65.00),
(5336, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 1, 19.00),
(5339, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 2, 65.00),
(5339, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 2, 16.00),
(5339, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 3, 19.00),
(5340, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 3, 19.00),
(5340, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 2, 15.00),
(5340, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 2, 35.00),
(5340, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 2, 12.00),
(5340, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 4, 35.00),
(5342, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 1, 12.00),
(5342, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 1, 65.00),
(5342, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 1, 35.00),
(5342, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 2, 16.00),
(5342, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 1, 19.00),
(5343, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5343, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 2, 65.00),
(5343, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 4, 19.00),
(5343, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 3, 38.00),
(5346, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 4, 12.00),
(5346, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 4, 16.00),
(5349, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 1, 12.00),
(5349, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 3, 16.00),
(5349, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 1, 38.00),
(5349, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5349, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 2, 19.00),
(5351, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 2, 35.00),
(5351, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 3, 35.00),
(5352, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 2, 15.00),
(5352, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 3, 12.00),
(5354, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 3, 19.00),
(5354, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 3, 35.00),
(5362, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 3, 65.00),
(5362, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 1, 12.00),
(5362, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 2, 16.00),
(5362, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 2, 35.00),
(5363, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 1, 65.00),
(5363, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 4, 12.00),
(5364, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 2, 65.00),
(5364, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 2, 35.00),
(5364, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 1, 35.00),
(5364, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 3, 12.00),
(5364, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 2, 15.00),
(5366, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 3, 65.00),
(5366, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 1, 35.00),
(5366, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 3, 38.00),
(5368, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 3, 35.00),
(5369, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 4, 16.00),
(5369, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 4, 19.00),
(5373, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 1, 35.00),
(5373, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 3, 38.00),
(5373, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 3, 35.00),
(5373, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 2, 65.00),
(5374, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 3, 19.00),
(5374, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 1, 65.00),
(5376, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 3, 38.00),
(5376, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 2, 15.00),
(5377, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 4, 35.00),
(5377, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 4, 35.00),
(5377, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 3, 35.00),
(5377, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5377, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 3, 65.00),
(5378, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 1, 35.00),
(5378, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 2, 15.00),
(5378, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 4, 38.00),
(5385, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 1, 16.00),
(5385, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 1, 65.00),
(5387, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 2, 12.00),
(5387, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 3, 65.00),
(5387, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 3, 38.00),
(5389, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 3, 19.00),
(5389, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 4, 12.00),
(5389, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5389, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 4, 35.00),
(5389, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 1, 35.00),
(5390, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 1, 65.00),
(5390, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 2, 12.00),
(5390, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 2, 16.00),
(5390, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 4, 35.00),
(5390, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 2, 15.00),
(5395, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 3, 12.00),
(5395, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 2, 16.00),
(5395, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 1, 35.00),
(5395, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 3, 15.00),
(5395, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 4, 35.00),
(5397, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 4, 15.00),
(5397, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 4, 19.00),
(5397, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 3, 16.00),
(5397, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 2, 35.00),
(5397, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 3, 65.00),
(5398, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 1, 12.00),
(5398, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 4, 16.00),
(5398, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 3, 15.00),
(5398, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 1, 35.00),
(5402, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 3, 12.00),
(5402, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 1, 35.00),
(5402, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 4, 65.00),
(5403, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 4, 15.00),
(5403, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 3, 35.00),
(5403, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 4, 16.00),
(5403, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 3, 35.00),
(5405, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 3, 35.00),
(5405, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 1, 19.00),
(5406, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 2, 38.00),
(5406, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 2, 15.00),
(5408, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 4, 35.00),
(5408, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 4, 19.00),
(5408, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 3, 65.00),
(5408, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 3, 16.00),
(5408, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 4, 12.00),
(5411, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5411, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 4, 38.00),
(5413, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 4, 16.00),
(5413, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 2, 65.00),
(5413, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 2, 35.00),
(5413, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 4, 12.00),
(5413, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 4, 15.00),
(5414, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 2, 35.00),
(5414, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 2, 12.00),
(5417, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 4, 19.00),
(5417, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 3, 15.00),
(5417, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 2, 38.00),
(5418, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 1, 35.00),
(5418, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 4, 12.00),
(5419, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 1, 12.00),
(5420, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 1, 16.00),
(5420, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 1, 12.00),
(5424, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 2, 15.00),
(5424, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 2, 38.00),
(5424, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 4, 35.00),
(5424, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 1, 35.00),
(5425, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 2, 35.00),
(5425, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 1, 35.00),
(5425, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 1, 35.00),
(5425, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 3, 16.00),
(5427, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 1, 12.00),
(5427, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 2, 16.00),
(5427, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 3, 15.00),
(5429, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 2, 16.00),
(5429, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 1, 19.00),
(5429, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 2, 35.00),
(5429, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 4, 35.00),
(5429, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 3, 38.00),
(5430, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 2, 35.00),
(5430, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 1, 35.00),
(5430, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 3, 65.00),
(5431, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 4, 19.00),
(5431, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 1, 65.00),
(5431, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 4, 12.00),
(5431, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 1, 16.00),
(5431, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 1, 35.00),
(5432, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 3, 35.00),
(5432, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 1, 19.00),
(5432, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 2, 35.00),
(5434, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 3, 19.00),
(5434, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 4, 35.00),
(5434, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 3, 35.00),
(5434, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 4, 38.00),
(5436, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 3, 35.00),
(5436, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 2, 19.00),
(5439, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 4, 65.00),
(5439, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 4, 12.00),
(5439, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 4, 35.00),
(5440, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 3, 65.00),
(5440, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 2, 12.00),
(5440, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 2, 16.00),
(5442, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 4, 35.00),
(5442, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 3, 15.00),
(5442, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 1, 19.00),
(5443, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 3, 35.00),
(5443, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 4, 65.00),
(5443, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 3, 38.00),
(5443, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 3, 35.00),
(5450, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 2, 35.00),
(5450, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 3, 65.00),
(5450, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 4, 19.00),
(5451, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 1, 35.00),
(5451, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 4, 16.00),
(5451, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 4, 35.00),
(5451, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 2, 19.00),
(5451, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5452, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 1, 12.00),
(5454, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 2, 16.00),
(5454, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 1, 35.00),
(5455, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 4, 12.00),
(5455, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 4, 16.00),
(5456, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 1, 12.00),
(5456, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 4, 15.00),
(5456, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 1, 16.00),
(5456, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 4, 35.00),
(5456, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 2, 35.00),
(5457, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 2, 35.00),
(5457, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 1, 19.00),
(5460, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 2, 35.00),
(5460, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 1, 65.00),
(5460, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 2, 38.00),
(5460, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 3, 16.00),
(5461, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 1, 12.00),
(5463, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 2, 35.00),
(5463, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5464, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 2, 65.00),
(5464, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5465, (SELECT id_producto FROM Producto WHERE nombre = 'Mochila'), 2, 19.00),
(5465, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 4, 65.00),
(5465, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 2, 16.00),
(5467, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 1, 35.00),
(5467, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 2, 65.00),
(5467, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 4, 12.00),
(5468, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 1, 35.00),
(5469, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 1, 15.00),
(5469, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 2, 12.00),
(5469, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 3, 35.00),
(5469, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 3, 65.00),
(5470, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 3, 15.00),
(5470, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 2, 16.00),
(5470, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 4, 35.00),
(5471, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta visitante'), 4, 35.00),
(5471, (SELECT id_producto FROM Producto WHERE nombre = 'Taza'), 3, 12.00),
(5471, (SELECT id_producto FROM Producto WHERE nombre = 'Sudadera'), 1, 65.00),
(5471, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 4, 35.00),
(5473, (SELECT id_producto FROM Producto WHERE nombre = 'Gorra'), 3, 16.00),
(5473, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 3, 35.00),
(5473, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 4, 38.00),
(5475, (SELECT id_producto FROM Producto WHERE nombre = 'Camiseta local'), 2, 35.00),
(5475, (SELECT id_producto FROM Producto WHERE nombre = 'Bufanda'), 3, 15.00),
(5475, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon de chandal'), 4, 38.00),
(5475, (SELECT id_producto FROM Producto WHERE nombre = 'Pantalon'), 3, 35.00);

INSERT INTO "Reserva" ("fecha", "hora_inicio", "hora_fin", "importe", "fecha_registro", "id_usuario", "id_instalacion") VALUES
('2026-01-19', '17:00', '19:00', 100.00, '2026-01-02 12:09', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-01-14', '13:00', '15:00', 100.00, '2026-01-02 13:39', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-01-14', '17:00', '19:00', 100.00, '2026-01-03 19:59', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-01-15', '17:30', '21:00', 175.00, '2026-01-06 18:08', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-01-25', '16:00', '20:00', 200.00, '2026-01-12 16:43', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-01-17', '16:30', '19:00', 125.00, '2026-01-14 09:11', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-01-19', '09:30', '13:00', 175.00, '2026-01-14 17:21', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-02-02', '08:30', '11:00', 125.00, '2026-01-15 13:24', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-01-28', '08:30', '11:00', 125.00, '2026-01-18 17:58', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-01-30', '12:00', '15:30', 175.00, '2026-01-22 12:08', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-02-05', '16:30', '20:30', 200.00, '2026-01-22 13:16', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-02-08', '13:00', '17:00', 200.00, '2026-01-27 10:18', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-01-30', '17:00', '19:00', 100.00, '2026-01-28 14:13', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-01-29', '12:00', '14:00', 100.00, '2026-01-28 18:14', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-02-14', '13:00', '15:00', 100.00, '2026-01-29 18:35', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-02-18', '12:00', '14:00', 100.00, '2026-01-31 16:14', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-02-15', '10:30', '14:00', 175.00, '2026-02-05 16:14', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-02-14', '13:00', '17:00', 200.00, '2026-02-06 09:14', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-02-19', '18:30', '20:30', 100.00, '2026-02-09 15:16', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-02-22', '14:00', '17:30', 175.00, '2026-02-13 09:40', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-02-27', '15:30', '19:00', 175.00, '2026-02-16 16:28', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-03-04', '16:30', '20:00', 175.00, '2026-02-16 20:08', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-02-18', '12:00', '15:30', 175.00, '2026-02-17 14:09', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-03-06', '09:00', '12:00', 150.00, '2026-02-21 16:10', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-02-26', '17:30', '21:30', 200.00, '2026-02-22 12:51', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-03-10', '10:00', '13:00', 150.00, '2026-02-22 18:16', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-02-27', '09:30', '13:30', 200.00, '2026-02-23 11:52', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-03-15', '12:00', '16:00', 200.00, '2026-02-23 12:14', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-03-07', '13:00', '17:00', 200.00, '2026-02-24 14:50', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-03-14', '19:30', '22:00', 125.00, '2026-02-25 17:33', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-03-10', '14:00', '16:00', 100.00, '2026-03-01 16:23', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-03-03', '15:30', '19:00', 175.00, '2026-03-01 18:23', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-03-19', '08:30', '12:00', 175.00, '2026-03-04 13:08', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-03-09', '18:30', '20:30', 100.00, '2026-03-04 18:20', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-03-09', '14:00', '16:00', 100.00, '2026-03-07 10:04', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-03-18', '11:00', '15:00', 200.00, '2026-03-09 19:25', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-03-24', '14:00', '17:30', 175.00, '2026-03-15 11:53', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-03-28', '09:30', '12:30', 150.00, '2026-03-17 18:45', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-04-02', '16:00', '18:30', 125.00, '2026-03-23 09:33', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-03-23', '11:30', '14:30', 150.00, '2026-03-23 13:50', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-03-25', '19:30', '22:00', 125.00, '2026-03-24 09:49', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-04-10', '09:00', '11:00', 100.00, '2026-03-24 14:23', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-03-28', '15:30', '19:00', 175.00, '2026-03-24 14:44', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-04-10', '10:30', '14:00', 175.00, '2026-03-24 15:36', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-03-31', '13:30', '16:00', 125.00, '2026-03-29 14:41', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-04-01', '10:30', '13:00', 125.00, '2026-03-31 09:44', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-04-12', '13:00', '16:30', 175.00, '2026-03-31 13:14', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-04-02', '13:00', '16:00', 150.00, '2026-03-31 13:56', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-04-21', '15:30', '18:30', 150.00, '2026-04-02 14:21', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-04-09', '17:00', '19:30', 125.00, '2026-04-05 16:04', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-04-20', '16:30', '18:30', 100.00, '2026-04-05 17:02', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-04-09', '18:00', '20:30', 125.00, '2026-04-06 11:10', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-04-16', '16:30', '20:30', 200.00, '2026-04-08 15:18', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-04-15', '15:30', '18:00', 125.00, '2026-04-09 17:54', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-04-20', '19:00', '22:00', 150.00, '2026-04-11 19:21', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-04-18', '10:00', '13:30', 175.00, '2026-04-12 11:15', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-05-01', '12:30', '15:30', 150.00, '2026-04-17 17:26', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-05-10', '15:30', '19:30', 200.00, '2026-04-20 19:02', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-05-04', '09:30', '12:30', 150.00, '2026-04-21 09:55', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-05-04', '15:00', '17:30', 125.00, '2026-04-22 18:45', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-04-27', '09:00', '11:00', 100.00, '2026-04-23 16:54', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-05-11', '16:00', '19:00', 150.00, '2026-04-24 19:38', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-04-26', '10:30', '14:30', 200.00, '2026-04-25 19:04', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-05-13', '08:00', '11:00', 150.00, '2026-04-27 13:13', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-05-13', '17:00', '21:00', 200.00, '2026-04-27 14:02', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-05-08', '16:30', '19:30', 150.00, '2026-04-29 09:19', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-04-30', '10:30', '14:00', 175.00, '2026-04-29 15:43', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-05-12', '14:30', '16:30', 100.00, '2026-04-29 17:03', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-05-07', '14:30', '18:30', 200.00, '2026-05-01 11:35', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-05-04', '17:30', '19:30', 100.00, '2026-05-01 12:23', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-05-09', '13:30', '16:00', 125.00, '2026-05-01 18:56', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-05-10', '15:00', '17:30', 125.00, '2026-05-03 17:29', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-05-10', '11:30', '14:30', 150.00, '2026-05-03 19:33', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-05-14', '09:00', '12:00', 150.00, '2026-05-05 12:45', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-05-09', '11:00', '13:00', 100.00, '2026-05-06 09:14', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-05-25', '14:30', '17:30', 150.00, '2026-05-07 11:29', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-05-18', '15:00', '18:00', 150.00, '2026-05-10 14:18', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-05-30', '19:30', '22:00', 125.00, '2026-05-11 12:39', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-05-18', '15:00', '19:00', 200.00, '2026-05-12 13:17', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-05-22', '09:30', '11:30', 100.00, '2026-05-13 17:10', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-05-20', '13:30', '17:30', 200.00, '2026-05-13 18:19', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-06-01', '17:00', '19:30', 125.00, '2026-05-14 13:25', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-05-29', '15:30', '18:00', 125.00, '2026-05-16 13:45', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-05-29', '12:30', '15:30', 150.00, '2026-05-16 20:43', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-05-18', '11:30', '13:30', 100.00, '2026-05-17 12:47', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-05-30', '18:00', '21:00', 150.00, '2026-05-18 19:19', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-06-04', '14:00', '16:00', 100.00, '2026-05-20 17:15', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-06-08', '17:00', '20:00', 150.00, '2026-05-23 13:15', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-06-06', '13:30', '16:30', 150.00, '2026-05-25 13:11', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-06-03', '10:00', '12:30', 125.00, '2026-05-25 15:06', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-06-01', '11:00', '13:30', 125.00, '2026-05-27 20:26', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-06-01', '14:00', '16:30', 125.00, '2026-05-28 16:49', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-06-15', '17:00', '19:00', 100.00, '2026-05-29 14:27', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-06-12', '14:30', '17:00', 125.00, '2026-06-04 11:40', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-06-16', '19:30', '21:30', 100.00, '2026-06-05 13:06', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-06-16', '09:30', '13:00', 175.00, '2026-06-05 14:53', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-06-22', '15:30', '19:30', 200.00, '2026-06-06 16:42', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-06-15', '14:00', '17:30', 175.00, '2026-06-06 20:21', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-06-10', '13:30', '17:30', 200.00, '2026-06-07 12:45', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-06-15', '08:00', '10:30', 125.00, '2026-06-07 13:01', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-06-13', '08:00', '10:00', 100.00, '2026-06-08 11:06', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-06-16', '15:30', '18:30', 150.00, '2026-06-13 15:40', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-06-30', '17:00', '20:30', 175.00, '2026-06-14 10:05', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-06-15', '16:00', '18:30', 125.00, '2026-06-14 14:17', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-06-22', '16:00', '18:00', 100.00, '2026-06-15 15:17', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-06-22', '17:00', '19:30', 125.00, '2026-06-16 11:36', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-06-23', '18:30', '21:00', 125.00, '2026-06-17 10:36', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-06-28', '16:30', '19:30', 150.00, '2026-06-18 18:47', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-06-28', '09:30', '13:30', 200.00, '2026-06-20 13:54', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-07-02', '08:30', '11:30', 150.00, '2026-06-20 18:53', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-06-28', '10:00', '13:00', 150.00, '2026-06-20 19:22', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-07-01', '14:30', '18:30', 200.00, '2026-06-21 20:40', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-06-26', '17:30', '19:30', 100.00, '2026-06-22 19:28', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-07-12', '11:00', '15:00', 200.00, '2026-06-23 20:45', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-07-11', '08:00', '11:30', 175.00, '2026-06-24 15:58', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-06-27', '08:30', '12:30', 200.00, '2026-06-24 19:24', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-07-08', '17:30', '19:30', 100.00, '2026-06-25 12:15', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-07-03', '11:30', '14:30', 150.00, '2026-06-25 19:31', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-07-06', '18:00', '20:30', 125.00, '2026-06-27 17:29', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-06-29', '17:30', '19:30', 100.00, '2026-06-28 20:01', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-07-20', '15:30', '17:30', 100.00, '2026-06-30 18:01', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-07-19', '09:30', '11:30', 100.00, '2026-06-30 18:35', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-07-09', '16:00', '18:00', 100.00, '2026-07-01 14:48', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-07-21', '11:00', '15:00', 200.00, '2026-07-01 16:28', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-07-22', '19:00', '21:30', 125.00, '2026-07-03 12:41', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-07-11', '18:00', '21:30', 175.00, '2026-07-03 20:06', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-07-09', '10:00', '12:30', 125.00, '2026-07-04 12:05', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-07-20', '08:00', '10:00', 100.00, '2026-07-04 16:50', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-07-25', '08:30', '12:00', 175.00, '2026-07-05 14:46', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-07-22', '19:30', '22:00', 125.00, '2026-07-06 17:47', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-07-13', '11:00', '15:00', 200.00, '2026-07-06 19:30', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-07-09', '12:00', '14:30', 125.00, '2026-07-08 09:53', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-07-11', '13:00', '15:30', 125.00, '2026-07-08 11:22', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-07-09', '16:30', '18:30', 100.00, '2026-07-08 15:29', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-07-20', '11:30', '14:00', 125.00, '2026-07-09 15:52', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-07-29', '18:30', '21:30', 150.00, '2026-07-09 19:25', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-07-23', '14:00', '17:30', 175.00, '2026-07-10 13:11', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-07-18', '11:00', '15:00', 200.00, '2026-07-11 15:24', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-07-30', '18:00', '20:00', 100.00, '2026-07-12 10:19', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-07-27', '12:30', '16:30', 200.00, '2026-07-13 13:24', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-07-17', '10:30', '12:30', 100.00, '2026-07-14 20:52', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-07-19', '14:30', '16:30', 100.00, '2026-07-15 16:04', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-07-17', '11:00', '14:30', 175.00, '2026-07-16 12:05', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-07-24', '13:00', '16:30', 175.00, '2026-07-16 14:54', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-08-04', '10:30', '13:00', 125.00, '2026-07-16 20:44', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-07-27', '11:30', '15:00', 175.00, '2026-07-18 09:57', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-07-30', '11:30', '15:00', 175.00, '2026-07-18 10:34', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-08-06', '08:30', '12:30', 200.00, '2026-07-19 10:49', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-07-29', '09:30', '13:00', 175.00, '2026-07-19 11:52', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-07-20', '08:30', '10:00', 75.00, '2026-07-20 09:30', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-07-25', '14:00', '16:30', 125.00, '2026-07-20 15:29', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-07-31', '16:30', '19:00', 125.00, '2026-07-20 16:41', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-08-06', '14:30', '16:30', 100.00, '2026-07-22 09:00', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-08-05', '10:00', '12:30', 125.00, '2026-07-22 13:17', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-08-03', '19:30', '22:00', 125.00, '2026-07-27 20:28', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-08-02', '16:30', '18:30', 100.00, '2026-07-29 15:17', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-08-11', '17:30', '20:00', 125.00, '2026-08-01 16:25', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-08-18', '12:30', '15:30', 150.00, '2026-08-03 14:15', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-08-09', '11:00', '13:00', 100.00, '2026-08-03 14:22', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-08-22', '09:30', '13:30', 200.00, '2026-08-04 17:33', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-08-13', '09:30', '12:00', 125.00, '2026-08-04 18:26', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-08-14', '08:30', '12:30', 200.00, '2026-08-08 15:43', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-08-14', '09:00', '11:30', 125.00, '2026-08-09 20:44', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-08-11', '11:30', '14:00', 125.00, '2026-08-11 11:49', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-08-15', '17:00', '21:00', 200.00, '2026-08-11 15:22', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-08-21', '14:00', '16:00', 100.00, '2026-08-13 18:32', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-08-16', '14:00', '18:00', 200.00, '2026-08-15 10:01', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-08-17', '19:30', '22:00', 125.00, '2026-08-15 13:15', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-09-01', '08:30', '12:30', 200.00, '2026-08-15 19:25', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-09-01', '18:30', '21:00', 125.00, '2026-08-16 18:05', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-08-30', '17:30', '21:30', 200.00, '2026-08-17 20:13', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-08-28', '12:00', '16:00', 200.00, '2026-08-18 19:39', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-09-07', '10:30', '13:30', 150.00, '2026-08-19 19:38', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-08-20', '14:30', '16:30', 100.00, '2026-08-20 12:37', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-09-09', '14:30', '17:00', 125.00, '2026-08-20 13:28', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-08-22', '14:30', '17:00', 125.00, '2026-08-20 15:32', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-08-23', '13:30', '17:00', 175.00, '2026-08-20 16:47', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-09-08', '14:30', '18:30', 200.00, '2026-08-20 17:06', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-08-30', '09:00', '11:30', 125.00, '2026-08-21 19:13', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-09-10', '17:30', '19:30', 100.00, '2026-08-22 14:04', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-09-05', '16:00', '18:30', 125.00, '2026-08-22 18:16', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-08-27', '11:30', '13:30', 100.00, '2026-08-26 18:26', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-09-04', '17:30', '19:30', 100.00, '2026-08-26 19:19', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-09-12', '08:00', '12:00', 200.00, '2026-08-29 17:23', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-08-30', '15:00', '17:00', 100.00, '2026-08-30 12:56', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-09-15', '12:00', '14:00', 100.00, '2026-08-30 12:58', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-09-12', '16:30', '20:00', 175.00, '2026-08-31 14:42', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-09-21', '09:30', '11:30', 100.00, '2026-09-01 12:08', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-09-14', '18:30', '20:30', 100.00, '2026-09-03 15:56', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-09-05', '16:00', '20:00', 200.00, '2026-09-04 18:58', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-09-08', '18:00', '20:00', 100.00, '2026-09-05 14:03', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-09-08', '17:00', '20:30', 175.00, '2026-09-06 13:34', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-09-22', '17:30', '20:00', 125.00, '2026-09-07 15:33', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-09-18', '17:30', '20:30', 150.00, '2026-09-08 11:11', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-09-27', '12:30', '16:30', 200.00, '2026-09-12 16:37', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-09-25', '16:00', '20:00', 200.00, '2026-09-15 15:58', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-10-04', '08:30', '10:30', 100.00, '2026-09-18 16:25', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-10-09', '15:30', '17:30', 100.00, '2026-09-21 09:03', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-10-06', '14:30', '17:00', 125.00, '2026-09-21 11:22', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-09-22', '08:00', '11:30', 175.00, '2026-09-22 20:42', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-09-28', '18:00', '21:30', 175.00, '2026-09-23 10:37', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-09-28', '13:30', '17:30', 200.00, '2026-09-23 15:24', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-09-25', '08:00', '12:00', 200.00, '2026-09-25 11:34', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-10-09', '17:00', '20:00', 150.00, '2026-09-28 12:04', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-10-15', '09:00', '11:00', 100.00, '2026-09-28 19:44', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-10-10', '14:00', '17:00', 150.00, '2026-09-29 11:59', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-10-04', '17:00', '20:30', 175.00, '2026-09-30 20:16', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-10-20', '17:00', '21:00', 200.00, '2026-10-04 14:11', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-10-12', '14:30', '18:30', 200.00, '2026-10-07 18:22', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-10-27', '12:30', '16:00', 175.00, '2026-10-08 16:39', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-10-24', '13:30', '15:30', 100.00, '2026-10-11 16:07', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-11-04', '08:30', '12:30', 200.00, '2026-10-18 11:35', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-11-06', '08:30', '12:30', 200.00, '2026-10-19 13:07', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-10-29', '08:00', '12:00', 200.00, '2026-10-21 09:49', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-11-01', '11:30', '14:30', 150.00, '2026-10-21 18:55', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-11-10', '08:30', '12:00', 175.00, '2026-10-21 19:27', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-11-09', '18:30', '22:00', 175.00, '2026-10-25 09:22', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-11-01', '15:00', '19:00', 200.00, '2026-10-31 11:13', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-11-04', '16:30', '19:30', 150.00, '2026-11-01 12:41', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-11-23', '18:00', '22:00', 200.00, '2026-11-04 14:19', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-11-21', '14:00', '17:30', 175.00, '2026-11-07 12:10', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-11-10', '13:30', '14:30', 50.00, '2026-11-10 14:31', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-11-28', '10:00', '13:00', 150.00, '2026-11-11 12:10', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-11-19', '11:30', '13:30', 100.00, '2026-11-12 10:07', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-11-24', '09:30', '13:30', 200.00, '2026-11-12 20:06', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-12-03', '17:00', '19:30', 125.00, '2026-11-18 11:42', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-11-28', '16:30', '20:00', 175.00, '2026-11-18 18:41', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-11-28', '14:00', '16:30', 125.00, '2026-11-19 19:09', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-12-06', '13:00', '15:30', 125.00, '2026-11-22 19:30', (SELECT id_usuario FROM Usuario WHERE nombre = 'Club Deportivo Naranco'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-12-05', '14:00', '17:00', 150.00, '2026-11-23 12:49', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 3')),
('2026-12-02', '08:30', '12:30', 200.00, '2026-11-23 19:58', (SELECT id_usuario FROM Usuario WHERE nombre = 'Lucía Torres'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1')),
('2026-12-08', '09:00', '13:00', 200.00, '2026-11-28 12:40', (SELECT id_usuario FROM Usuario WHERE nombre = 'Pablo Ríos'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 2')),
('2026-12-02', '16:00', '18:00', 100.00, '2026-11-30 16:30', (SELECT id_usuario FROM Usuario WHERE nombre = 'Marta Fernández'), (SELECT id_instalacion FROM Instalacion WHERE nombre = 'Campo de fútbol 1'));

INSERT INTO "HorarioPeriodico" ("dni_empleado", "dia_semana", "hora_inicio", "hora_fin") VALUES
('70707070D', 1, '10:00', '14:00'), ('70707070D', 1, '17:00', '20:00'),
('70707070D', 2, '10:00', '14:00'), ('70707070D', 2, '17:00', '20:00'),
('70707070D', 3, '10:00', '14:00'), ('70707070D', 3, '17:00', '20:00'),
('70707070D', 4, '10:00', '14:00'), ('70707070D', 4, '17:00', '20:00'),
('70707070D', 5, '10:00', '14:00'), ('70707070D', 5, '17:00', '20:00'),
('70707070D', 6, '10:00', '14:00'),
('70707070J', 1, '10:00', '14:00'), ('70707070J', 1, '17:00', '20:00'),
('70707070J', 2, '10:00', '14:00'), ('70707070J', 2, '17:00', '20:00'),
('70707070J', 3, '10:00', '14:00'),
('70707070J', 4, '10:00', '14:00'), ('70707070J', 4, '17:00', '20:00'),
('70707070J', 5, '10:00', '14:00'), ('70707070J', 5, '17:00', '20:00'),
('70707070J', 6, '10:00', '14:00');

INSERT INTO "HorarioEspecifico" ("dni_empleado", "fecha", "hora_inicio", "hora_fin") VALUES
('70707070D', '2026-11-26', '17:00', '20:00');

INSERT INTO "HorarioAperturaTienda" ("id_horario", "dia_semana", "fecha_desde") VALUES
(1, 1, '2000-01-01'), (2, 2, '2000-01-01'), (3, 3, '2000-01-01'), (4, 4, '2000-01-01'),
(5, 5, '2000-01-01'), (6, 6, '2000-01-01'), (7, 7, '2000-01-01');

INSERT INTO "FranjaAperturaTienda" ("id_horario", "hora_inicio", "hora_fin") VALUES
(1, '10:00', '14:00'), (1, '17:00', '20:00'),
(2, '10:00', '14:00'), (2, '17:00', '20:00'),
(3, '10:00', '14:00'), (3, '17:00', '20:00'),
(4, '10:00', '14:00'), (4, '17:00', '20:00'),
(5, '10:00', '14:00'), (5, '17:00', '20:00'),
(6, '10:00', '14:00'), (6, '17:00', '20:00');


UPDATE Lesion SET fecha_alta = '2026-07-29' WHERE dni_jugador = '22222222B' AND fecha = '2026-07-15';
UPDATE Lesion SET fecha_alta = '2026-09-02' WHERE dni_jugador = '93000002B' AND fecha = '2026-08-20';
--------------------------------------------------------------------------------
-- NUEVOS JUGADORES PARA REAL OVIEDO A (id_equipo = 1)
--------------------------------------------------------------------------------
-- 1. Miembro
INSERT INTO "Miembro" ("dni", "nombre_usuario", "contrasena") VALUES 
('61111111A', 'david.costas.a', '$argon2id$v=19$m=65536,t=3,p=4$q8J7v1M2k4L9p0X3y5Z7wA$w5V7k2m9P4x1L8z0Y3b6C7d8E9f0A1B2C3D4E5F6G7H'),
('61111112B', 'dani.calvo.a', '$argon2id$v=19$m=65536,t=3,p=4$q8J7v1M2k4L9p0X3y5Z7wA$w5V7k2m9P4x1L8z0Y3b6C7d8E9f0A1B2C3D4E5F6G7H'),
('61111113C', 'santiago.colombatto.a', '$argon2id$v=19$m=65536,t=3,p=4$q8J7v1M2k4L9p0X3y5Z7wA$w5V7k2m9P4x1L8z0Y3b6C7d8E9f0A1B2C3D4E5F6G7H'),
('61111114D', 'sebas.moyano.a', '$argon2id$v=19$m=65536,t=3,p=4$q8J7v1M2k4L9p0X3y5Z7wA$w5V7k2m9P4x1L8z0Y3b6C7d8E9f0A1B2C3D4E5F6G7H');
-- 2. BaseEmpleado
INSERT INTO "BaseEmpleado" ("dni", "nombre", "apellido", "id_miembro", "salario", "fecha_nacimiento", "numero_de_telefono") VALUES 
('61111111A', 'David', 'Costas', (SELECT id_miembro FROM Miembro WHERE dni = '61111111A' AND tipo = 'EMPLEADO'), 85000.0, '1995-03-26', '600111001'),
('61111112B', 'Dani', 'Calvo', (SELECT id_miembro FROM Miembro WHERE dni = '61111112B' AND tipo = 'EMPLEADO'), 80000.0, '1994-04-01', '600111002'),
('61111113C', 'Santiago', 'Colombatto', (SELECT id_miembro FROM Miembro WHERE dni = '61111113C' AND tipo = 'EMPLEADO'), 95000.0, '1997-01-17', '600111003'),
('61111114D', 'Sebas', 'Moyano', (SELECT id_miembro FROM Miembro WHERE dni = '61111114D' AND tipo = 'EMPLEADO'), 90000.0, '1997-03-23', '600111004');
-- 3. EmpleadoDeportivo (directamente asignados a id_equipo = 1)
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion", "id_equipo") VALUES 
('61111111A', 'JUGADOR', 1),
('61111112B', 'JUGADOR', 1),
('61111113C', 'JUGADOR', 1),
('61111114D', 'JUGADOR', 1);
--------------------------------------------------------------------------------
-- NUEVOS JUGADORES PARA REAL OVIEDO B (id_equipo = 2)
--------------------------------------------------------------------------------
-- 1. Miembro
INSERT INTO "Miembro" ("dni", "nombre_usuario", "contrasena") VALUES 
('62222221A', 'pelayo.rey.b', '$argon2id$v=19$m=65536,t=3,p=4$q8J7v1M2k4L9p0X3y5Z7wA$w5V7k2m9P4x1L8z0Y3b6C7d8E9f0A1B2C3D4E5F6G7H'),
('62222222B', 'marco.esteban.b', '$argon2id$v=19$m=65536,t=3,p=4$q8J7v1M2k4L9p0X3y5Z7wA$w5V7k2m9P4x1L8z0Y3b6C7d8E9f0A1B2C3D4E5F6G7H'),
('62222223C', 'alex.cardero.b', '$argon2id$v=19$m=65536,t=3,p=4$q8J7v1M2k4L9p0X3y5Z7wA$w5V7k2m9P4x1L8z0Y3b6C7d8E9f0A1B2C3D4E5F6G7H'),
('62222224D', 'enol.rodriguez.b', '$argon2id$v=19$m=65536,t=3,p=4$q8J7v1M2k4L9p0X3y5Z7wA$w5V7k2m9P4x1L8z0Y3b6C7d8E9f0A1B2C3D4E5F6G7H');
-- 2. BaseEmpleado
INSERT INTO "BaseEmpleado" ("dni", "nombre", "apellido", "id_miembro", "salario", "fecha_nacimiento", "numero_de_telefono") VALUES 
('62222221A', 'Pelayo', 'Rey', (SELECT id_miembro FROM Miembro WHERE dni = '62222221A' AND tipo = 'EMPLEADO'), 25000.0, '2004-02-15', '600222001'),
('62222222B', 'Marco', 'Esteban', (SELECT id_miembro FROM Miembro WHERE dni = '62222222B' AND tipo = 'EMPLEADO'), 24000.0, '2005-06-10', '600222002'),
('62222223C', 'Alex', 'Cardero', (SELECT id_miembro FROM Miembro WHERE dni = '62222223C' AND tipo = 'EMPLEADO'), 28000.0, '2003-08-25', '600222003'),
('62222224D', 'Enol', 'Rodriguez', (SELECT id_miembro FROM Miembro WHERE dni = '62222224D' AND tipo = 'EMPLEADO'), 26000.0, '2004-11-05', '600222004');
-- 3. EmpleadoDeportivo (directamente asignados a id_equipo = 2)
INSERT INTO "EmpleadoDeportivo" ("dni", "posicion", "id_equipo") VALUES 
('62222221A', 'JUGADOR', 2),
('62222222B', 'JUGADOR', 2),
('62222223C', 'JUGADOR', 2),
('62222224D', 'JUGADOR', 2);
UPDATE Lesion SET fecha_alta = '2026-09-02' WHERE dni_jugador = '93000002B' AND fecha = '2026-08-20';

-- Horarios periódicos para el resto de empleados no deportivos (Lunes a Viernes)
INSERT INTO "HorarioPeriodico" ("dni_empleado", "dia_semana", "hora_inicio", "hora_fin") VALUES
('70707070A', 1, '09:00', '17:00'), ('70707070A', 2, '09:00', '17:00'), ('70707070A', 3, '09:00', '17:00'), ('70707070A', 4, '09:00', '17:00'), ('70707070A', 5, '09:00', '17:00'),
('70707070B', 1, '09:00', '17:00'), ('70707070B', 2, '09:00', '17:00'), ('70707070B', 3, '09:00', '17:00'), ('70707070B', 4, '09:00', '17:00'), ('70707070B', 5, '09:00', '17:00'),
('70707070C', 1, '10:00', '14:00'), ('70707070C', 2, '10:00', '14:00'), ('70707070C', 3, '10:00', '14:00'), ('70707070C', 4, '10:00', '14:00'), ('70707070C', 5, '10:00', '14:00'),
('70707070E', 1, '09:00', '17:00'), ('70707070E', 2, '09:00', '17:00'), ('70707070E', 3, '09:00', '17:00'), ('70707070E', 4, '09:00', '17:00'), ('70707070E', 5, '09:00', '17:00'),
('70707070G', 1, '08:00', '16:00'), ('70707070G', 2, '08:00', '16:00'), ('70707070G', 3, '08:00', '16:00'), ('70707070G', 4, '08:00', '16:00'), ('70707070G', 5, '08:00', '16:00'),
('70707070H', 1, '09:00', '17:00'), ('70707070H', 2, '09:00', '17:00'), ('70707070H', 3, '09:00', '17:00'), ('70707070H', 4, '09:00', '17:00'), ('70707070H', 5, '09:00', '17:00'),
('70707070I', 1, '09:00', '17:00'), ('70707070I', 2, '09:00', '17:00'), ('70707070I', 3, '09:00', '17:00'), ('70707070I', 4, '09:00', '17:00'), ('70707070I', 5, '09:00', '17:00');

-- Tareas de mantenimiento futuras para pruebas de invalidación en vacaciones y asuntos propios
INSERT INTO "TareaMantenimiento" ("id_instalacion", "fecha", "hora_inicio", "hora_fin", "descripcion")
VALUES (1, '2026-12-01', '08:30', '10:00', 'Corte y riego de césped');
INSERT INTO "TareaMantenimientoJardinero" ("id_tarea", "dni_jardinero")
VALUES ((SELECT last_insert_rowid()), '70707070F');

INSERT INTO "TareaMantenimiento" ("id_instalacion", "fecha", "hora_inicio", "hora_fin", "descripcion")
VALUES (2, '2026-12-02', '09:00', '10:30', 'Resiembra y aireado de césped');
INSERT INTO "TareaMantenimientoJardinero" ("id_tarea", "dni_jardinero")
VALUES ((SELECT last_insert_rowid()), '70707070F');

INSERT INTO "TareaMantenimiento" ("id_instalacion", "fecha", "hora_inicio", "hora_fin", "descripcion")
VALUES (1, '2026-12-03', '10:00', '11:30', 'Tratamiento fitosanitario');
INSERT INTO "TareaMantenimientoJardinero" ("id_tarea", "dni_jardinero")
VALUES ((SELECT last_insert_rowid()), '70707070F');

INSERT INTO "TareaMantenimiento" ("id_instalacion", "fecha", "hora_inicio", "hora_fin", "descripcion")
VALUES (3, '2026-12-04', '11:00', '12:30', 'Revisión de drenaje y riego');
INSERT INTO "TareaMantenimientoJardinero" ("id_tarea", "dni_jardinero")
VALUES ((SELECT MAX(id_tarea) FROM TareaMantenimiento), '70707070F');
INSERT INTO "TareaMantenimientoJardinero" ("id_tarea", "dni_jardinero")
VALUES ((SELECT MAX(id_tarea) FROM TareaMantenimiento), '70707070K');
