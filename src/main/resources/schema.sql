-- Primero se borran todas las tablas, respetando las claves foráneas.

--Para giis.demo.tkrun:
DROP TABLE IF EXISTS AlertaGerente;
DROP TABLE IF EXISTS ElementoInvalidadoAsuntoPropio;
DROP TABLE IF EXISTS AsuntoPropioEmpleado;
DROP TABLE IF EXISTS ElementoInvalidadoVacacion;
DROP TABLE IF EXISTS VacacionEmpleado;
drop table if exists Noticia;
drop table if exists ImagenNoticia;
DROP TABLE IF EXISTS Entrada;
DROP TABLE IF EXISTS PrecioSeccion;
DROP TABLE IF EXISTS Partido;
DROP TABLE IF EXISTS LineaVenta;
DROP TABLE IF EXISTS Abono;
DROP TABLE IF EXISTS TareaMantenimientoJardinero;
DROP TABLE IF EXISTS CampanaAccionista;
DROP TABLE IF EXISTS Accion;
DROP TABLE IF EXISTS HorarioPeriodico;
DROP TABLE IF EXISTS HorarioEspecifico;
DROP TABLE IF EXISTS FranjaAperturaTienda;
DROP TABLE IF EXISTS HorarioAperturaTienda;
DROP TABLE IF EXISTS Entrevista;
DROP TABLE IF EXISTS FranjaHoraria;
DROP TABLE IF EXISTS Entrenamiento;
DROP TABLE IF EXISTS Reserva;
DROP TABLE IF EXISTS TareaMantenimiento;
DROP TABLE IF EXISTS EmpleadoDeportivo;
DROP TABLE IF EXISTS EmpleadoNoDeportivo;
DROP TABLE IF EXISTS Abonado;
DROP TABLE IF EXISTS Accionista;
DROP TABLE IF EXISTS BaseEmpleado;
DROP TABLE IF EXISTS Miembro;
DROP TABLE IF EXISTS Venta;
DROP TABLE IF EXISTS Butaca;
DROP TABLE IF EXISTS Producto;
DROP TABLE IF EXISTS Instalacion;
DROP TABLE IF EXISTS Equipo;
DROP TABLE IF EXISTS CategoriaEquipo;
DROP TABLE IF EXISTS Campana;
DROP TABLE IF EXISTS Usuario;

DROP TABLE IF EXISTS EvolucionLesion;
DROP TABLE IF EXISTS Lesion;

CREATE TABLE IF NOT EXISTS "butaca" (
	"id_butaca"	INTEGER,
	"tribuna"	TEXT NOT NULL CHECK("tribuna" IN ('A', 'B', 'C', 'D')),
	"seccion"	TEXT NOT NULL CHECK("seccion" IN ('A', 'B', 'C', 'D', 'E', 'F')),
	"fila"	INTEGER NOT NULL CHECK("fila" BETWEEN 1 AND 10),
	"asiento"	INTEGER NOT NULL CHECK("asiento" BETWEEN 1 AND 15),
	PRIMARY KEY("id_butaca"),
	UNIQUE("tribuna","seccion","fila","asiento")
);
CREATE TABLE IF NOT EXISTS "entrada" (
	"id_entrada"	INTEGER,
	"id_partido"	INTEGER NOT NULL,
	"id_venta"	INTEGER NOT NULL,
	"id_butaca"	INTEGER NOT NULL,
	"precio"	REAL NOT NULL DEFAULT 30.0,
	PRIMARY KEY("id_entrada"),
	UNIQUE("id_partido","id_butaca"),
	FOREIGN KEY("id_butaca") REFERENCES "butaca"("id_butaca"),
	FOREIGN KEY("id_partido") REFERENCES "partido"("id_partido"),
	FOREIGN KEY("id_venta") REFERENCES "venta"("id_venta")
);

CREATE TABLE IF NOT EXISTS "venta" (
	"id_venta"	INTEGER,
	"fecha"	TEXT NOT NULL,
	"concepto"	TEXT,
	"tipo"	TEXT NOT NULL CHECK("tipo" IN ('ENTRADAS', 'MERCHANDISING', 'ABONOS', 'CAMPANAS_ACCIONISTAS')),
	"total"	REAL NOT NULL,
	PRIMARY KEY("id_venta")
);

CREATE TABLE IF NOT EXISTS "BaseEmpleado" (
	
    "dni" TEXT NOT NULL,
    "nombre" TEXT NOT NULL,
    "apellido" TEXT NOT NULL,
    "id_miembro" INTEGER NOT NULL UNIQUE,
    "salario" NUMERIC NOT NULL CHECK(salario > 0),
    "fecha_nacimiento" DATE NOT NULL,
    "numero_de_telefono" TEXT NOT NULL UNIQUE,
    PRIMARY KEY("dni"),
    FOREIGN KEY(id_miembro) REFERENCES Miembro(id_miembro)
		ON DELETE CASCADE
        ON UPDATE CASCADE
    

);

CREATE TABLE IF NOT EXISTS "EmpleadoDeportivo" (
	"dni" TEXT,
	"posicion" TEXT NOT NULL,
	"id_equipo"	INTEGER,
	PRIMARY KEY("dni"),
	FOREIGN KEY("dni") REFERENCES "BaseEmpleado"("dni") ON DELETE CASCADE ON UPDATE CASCADE,
	FOREIGN KEY("id_equipo") REFERENCES "Equipo"("id_equipo") ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS "EmpleadoNoDeportivo" (
    "dni" TEXT,
    "posicion" TEXT NOT NULL,
    PRIMARY KEY("dni"),
    FOREIGN KEY("dni") REFERENCES "BaseEmpleado"("dni") ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS "CategoriaEquipo" (
    "nombre" TEXT NOT NULL,
    "id_categoria" INTEGER PRIMARY KEY AUTOINCREMENT,
    "edad_minima" INTEGER NOT NULL,
    "edad_maxima" INTEGER NOT NULL,
    "tipo_equipo" TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS "Equipo" (
    "id_equipo" INTEGER PRIMARY KEY AUTOINCREMENT,
    "nombre" TEXT NOT NULL,
    "es_propio" INTEGER NOT NULL CHECK("es_propio" IN (0, 1)),
    "tipo_equipo" TEXT NOT NULL,
    "id_categoria" INTEGER NOT NULL,
    FOREIGN KEY("id_categoria") REFERENCES "CategoriaEquipo"("id_categoria") ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS "HorarioPeriodico" (
	"id_horario"	INTEGER PRIMARY KEY AUTOINCREMENT,
	"dni_empleado"	TEXT NOT NULL,
	"dia_semana"	INTEGER NOT NULL CHECK("dia_semana" BETWEEN 1 AND 7),
	"hora_inicio"	TEXT NOT NULL,
	"hora_fin"		TEXT NOT NULL,
	FOREIGN KEY("dni_empleado") REFERENCES "EmpleadoNoDeportivo"("dni") ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS "HorarioEspecifico" (
	"id_horario"	INTEGER PRIMARY KEY AUTOINCREMENT,
	"dni_empleado"	TEXT NOT NULL,
	"fecha"			DATE NOT NULL,
	"hora_inicio"	TEXT NOT NULL,
	"hora_fin"		TEXT NOT NULL,
	FOREIGN KEY("dni_empleado") REFERENCES "EmpleadoNoDeportivo"("dni") ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS "FranjaHoraria" (
	"id_franja" INTEGER PRIMARY KEY AUTOINCREMENT,
	"dni_jugador" TEXT NOT NULL,
	"fecha" DATE NOT NULL,
	"hora_inicio" TIME NOT NULL,
	"hora_fin" TIME NOT NULL,
	FOREIGN KEY ("dni_jugador") REFERENCES "EmpleadoDeportivo"("dni")
);

CREATE TABLE IF NOT EXISTS "HorarioAperturaTienda" (
	"id_horario"	INTEGER PRIMARY KEY AUTOINCREMENT,
	"dia_semana"	INTEGER NOT NULL CHECK("dia_semana" BETWEEN 1 AND 7),
	"fecha_desde"	DATE NOT NULL,
	UNIQUE("dia_semana", "fecha_desde")
);

CREATE TABLE IF NOT EXISTS "FranjaAperturaTienda" (
	"id_franja"		INTEGER PRIMARY KEY AUTOINCREMENT,
	"id_horario"	INTEGER NOT NULL,
	"hora_inicio"	TEXT NOT NULL,
	"hora_fin"		TEXT NOT NULL,
	CHECK("hora_inicio" < "hora_fin"),
	FOREIGN KEY("id_horario") REFERENCES "HorarioAperturaTienda"("id_horario") ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS "Entrevista" (
	"id_entrevista" INTEGER PRIMARY KEY AUTOINCREMENT,
	"id_franja" NOT NULL,
	"nombre_medio" NOT NULL,
	FOREIGN KEY ("id_franja") REFERENCES "FranjaHoraria"("id_franja")
);

CREATE TABLE IF NOT EXISTS "Producto" (
	"id_producto" INTEGER PRIMARY KEY AUTOINCREMENT,
	"nombre" TEXT NOT NULL,
	"tipo" TEXT NOT NULL,
	"precio" REAL NOT NULL
);

CREATE TABLE IF NOT EXISTS "LineaVenta" (
	"id_venta" INTEGER NOT NULL,
	"id_producto" INTEGER NOT NULL,
	"unidades" INTEGER NOT NULL,
	"precio_unitario" REAL NOT NULL,
	PRIMARY KEY("id_venta", "id_producto"),
	FOREIGN KEY("id_venta") REFERENCES "venta"("id_venta") ON DELETE CASCADE,
	FOREIGN KEY("id_producto") REFERENCES "Producto"("id_producto") ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS "Partido" (
	"id_partido" INTEGER PRIMARY KEY AUTOINCREMENT,
	"fecha"	DATE NOT NULL,
	"hora_inicio" TIME NOT NULL,
	"hora_fin" TIME NOT NULL,
	"id_local"	INTEGER NOT NULL,
	"id_visitante"	INTEGER NOT NULL,
	"id_instalacion" INTEGER NOT NULL,
	
	"dia_del_club" INTEGER NOT NULL DEFAULT 0 CHECK("dia_del_club" IN (0,1)),
	"precio_abonado" REAL CHECK("precio_abonado" IS NULL OR "precio_abonado" >= 0),
	
	FOREIGN KEY("id_local") REFERENCES "Equipo"("id_equipo"),
	FOREIGN KEY("id_visitante") REFERENCES "Equipo"("id_equipo"),
	FOREIGN KEY("id_instalacion") REFERENCES "Instalacion"("id_instalacion"),
	CHECK("id_local" <> "id_visitante")
);

CREATE TABLE IF NOT EXISTS "PrecioSeccion" (
	
	"id_partido" INTEGER NOT NULL,
	"seccion" TEXT NOT NULL,
	"precio" REAL NOT NULL CHECK("precio" >= 0),
	PRIMARY KEY("id_partido", "seccion"),
	FOREIGN KEY("id_partido") REFERENCES "Partido"("id_partido")
	
);

CREATE TABLE IF NOT EXISTS "Entrenamiento" (
	"id_entrenamiento" INTEGER PRIMARY KEY AUTOINCREMENT,
	"fecha" DATE NOT NULL,
	"hora_inicio" TIME NOT NULL,
	"hora_fin" TIME NOT NULL,
	"id_equipo" INTEGER NOT NULL,
	"id_instalacion" INTEGER NOT NULL,
	FOREIGN KEY ("id_equipo") REFERENCES "Equipo"("id_equipo"),
	FOREIGN KEY("id_instalacion") REFERENCES "Instalacion"("id_instalacion")
);

CREATE TABLE IF NOT EXISTS "Reserva" (
	"id_reserva" INTEGER PRIMARY KEY AUTOINCREMENT,
	"fecha" TEXT NOT NULL,
	"hora_inicio" TEXT NOT NULL,
	"hora_fin" TEXT NOT NULL,
	"importe" REAL NOT NULL CHECK("importe" > 0),
	"fecha_registro" TEXT NOT NULL,
	"id_usuario" INTEGER NOT NULL,
	"id_instalacion" INTEGER NOT NULL,
	FOREIGN KEY("id_usuario") REFERENCES "Usuario"("id_usuario"),
	FOREIGN KEY("id_instalacion") REFERENCES "Instalacion"("id_instalacion"),
	CHECK("hora_inicio" >= '08:00'),
	CHECK("hora_fin" <= '22:00'),
	CHECK("hora_inicio" < "hora_fin")
);

CREATE TABLE IF NOT EXISTS "Usuario" (
	"id_usuario" INTEGER PRIMARY KEY AUTOINCREMENT,
	"nombre" TEXT NOT NULL,
	"tarjeta_bancaria" TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS "Instalacion" (
	"id_instalacion" INTEGER PRIMARY KEY,
	"nombre" TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS "Abonado" (
	"id_abonado" INTEGER PRIMARY KEY AUTOINCREMENT,
	"dni" TEXT NOT NULL UNIQUE,
	"nombre" TEXT NOT NULL,
	"apellidos" TEXT NOT NULL,
	"fecha_nacimiento" TEXT NOT NULL,
	"email" TEXT NOT NULL

);

CREATE TABLE IF NOT EXISTS "Abono" (
	"id_abono" INTEGER PRIMARY KEY AUTOINCREMENT,
	"id_venta" INTEGER NOT NULL,
	"id_abonado" INTEGER NOT NULL,
	"id_equipo" INTEGER NOT NULL,
	"id_butaca" INTEGER NOT NULL,
	"fecha_inicio" TEXT NOT NULL,
	"fecha_fin" TEXT NOT NULL,
	"fecha_registro" TEXT NOT NULL,
	"categoria" TEXT NOT NULL CHECK("categoria" IN ('INFANTIL', 'SUB_26', 'ADULTO', 'JUBILADO')),
	"precio" REAL NOT NULL,
	UNIQUE("id_abonado", "fecha_inicio"),
	UNIQUE("id_butaca", "id_equipo", "fecha_inicio"),
	FOREIGN KEY("id_venta") REFERENCES "Venta"("id_venta"),
	FOREIGN KEY("id_abonado") REFERENCES "Abonado"("id_abonado"),
	FOREIGN KEY("id_equipo") REFERENCES "Equipo"("id_equipo"),
	FOREIGN KEY("id_butaca") REFERENCES "Butaca"("id_butaca")
);

CREATE TABLE IF NOT EXISTS "TareaMantenimiento" (
	"id_tarea" INTEGER PRIMARY KEY AUTOINCREMENT,
	"id_instalacion" INTEGER NOT NULL,
	"fecha" DATE NOT NULL,
	"hora_inicio" TEXT NOT NULL,
	"hora_fin" TEXT NOT NULL,
	"descripcion" TEXT DEFAULT 'Mantenimiento de jardinería',
	FOREIGN KEY("id_instalacion") REFERENCES "Instalacion"("id_instalacion") ON DELETE CASCADE,
	CHECK("hora_inicio" < "hora_fin")
);

CREATE TABLE IF NOT EXISTS "TareaMantenimientoJardinero" (
	"id_tarea" INTEGER NOT NULL,
	"dni_jardinero" TEXT NOT NULL,
	PRIMARY KEY("id_tarea", "dni_jardinero"),
	FOREIGN KEY("id_tarea") REFERENCES "TareaMantenimiento"("id_tarea") ON DELETE CASCADE,
	FOREIGN KEY("dni_jardinero") REFERENCES "EmpleadoNoDeportivo"("dni") ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS "Accionista" (
	"dni" TEXT PRIMARY KEY,
	"id_miembro" INTEGER NOT NULL UNIQUE,
	"nombre" TEXT NOT NULL,
	"apellidos" TEXT NOT NULL,
	"email" TEXT,
	FOREIGN KEY(id_miembro) REFERENCES Miembro(id_miembro)
		ON DELETE CASCADE
        ON UPDATE CASCADE

);

CREATE TABLE IF NOT EXISTS "Campana" (
	"id_campana" INTEGER PRIMARY KEY AUTOINCREMENT,
	"nombre" TEXT NOT NULL,
	"fase" INTEGER NOT NULL CHECK("fase" BETWEEN 1 AND 3),
	"precio_emision" REAL NOT NULL CHECK("precio_emision" > 0),
	"num_acciones" INTEGER NOT NULL CHECK("num_acciones" > 0),
	"acciones_vendidas" INTEGER NOT NULL DEFAULT 0 CHECK("acciones_vendidas" >= 0),
	"estado" TEXT NOT NULL CHECK("estado" IN ('ACTIVA', 'CERRADA')),
	"fecha_lanzamiento" TEXT NOT NULL,
	CHECK("acciones_vendidas" <= "num_acciones")
);

-- Solo puede haber una campana activa a la vez
CREATE UNIQUE INDEX IF NOT EXISTS "idx_campana_unica_activa" ON "Campana"("estado") WHERE "estado" = 'ACTIVA';

CREATE TABLE IF NOT EXISTS "Accion" (
	"id_accion" INTEGER PRIMARY KEY AUTOINCREMENT,
	"dni_propietario" TEXT NOT NULL,
	"fecha_adquisicion" TEXT NOT NULL,
	"precio_adquisicion" REAL NOT NULL CHECK("precio_adquisicion" > 0),
	"en_venta" INTEGER NOT NULL DEFAULT 0 CHECK("en_venta" IN (0, 1)),
	"precio_venta" REAL DEFAULT NULL,
	"origen_tipo" TEXT NOT NULL CHECK("origen_tipo" IN ('CAMPANA', 'COMPRA_ACCIONISTA')),
	"id_campana" INTEGER,
	"vendedor_previo" TEXT,
	FOREIGN KEY("dni_propietario") REFERENCES "Accionista"("dni"),
	FOREIGN KEY("id_campana") REFERENCES "Campana"("id_campana")
);

-- Acciones que poseia cada accionista al lanzarse una campana (limite de la fase 1)
-- y acciones que ha comprado en ella
CREATE TABLE IF NOT EXISTS "CampanaAccionista" (
	"id_campana" INTEGER NOT NULL,
	"dni" TEXT NOT NULL,
	"acciones_iniciales" INTEGER NOT NULL CHECK("acciones_iniciales" >= 0),
	"acciones_compradas" INTEGER NOT NULL DEFAULT 0 CHECK("acciones_compradas" >= 0),
	PRIMARY KEY("id_campana", "dni"),
	FOREIGN KEY("id_campana") REFERENCES "Campana"("id_campana"),
	FOREIGN KEY("dni") REFERENCES "Accionista"("dni")
);

CREATE TABLE IF NOT EXISTS "Noticia" (
    "id_noticia" INTEGER PRIMARY KEY AUTOINCREMENT,
    "titular" TEXT NOT NULL,
    "subtitulo" TEXT,
    "fecha" TEXT NOT NULL,
    "autor" TEXT,
    "cuerpo" TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS "ImagenNoticia" (
    "id_imagen" INTEGER PRIMARY KEY AUTOINCREMENT,
    "id_noticia" INTEGER NOT NULL,
    "ruta_imagen" TEXT NOT NULL,
    FOREIGN KEY ("id_noticia") REFERENCES Noticia("id_noticia") ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS "Miembro" (
    "id_miembro" INTEGER PRIMARY KEY AUTOINCREMENT,
    "dni" TEXT NOT NULL,
    "nombre_usuario" TEXT NOT NULL UNIQUE COLLATE NOCASE,
    "contrasena" TEXT NOT NULL,
    "tipo" TEXT NOT NULL DEFAULT 'EMPLEADO'
        CHECK("tipo" IN ('EMPLEADO', 'ACCIONISTA')),
    UNIQUE("dni", "tipo")
);

CREATE TABLE IF NOT EXISTS "Lesion" (

	"id" INTEGER PRIMARY KEY AUTOINCREMENT,
	"dni_jugador" TEXT NOT NULL,
	"fecha" TEXT NOT NULL,
	"tipo" TEXT NOT NULL,
	"origen" TEXT NOT NULL,
	"estado" TEXT NOT NULL,
	"fecha_alta" TEXT,

	FOREIGN KEY ("dni_jugador") REFERENCES BaseEmpleado("dni")

);

CREATE TABLE IF NOT EXISTS "EvolucionLesion" (
	
	"id" INTEGER PRIMARY KEY AUTOINCREMENT,
	"id_lesion" INTEGER NOT NULL,
	"fecha" TEXT NOT NULL,
	"valoracion" TEXT NOT NULL,
	"actualizacion" TEXT NOT NULL,
	
	FOREIGN KEY ("id_lesion") REFERENCES Lesion("id")
);

CREATE TABLE IF NOT EXISTS "VacacionEmpleado" (
	"id_vacacion" INTEGER PRIMARY KEY AUTOINCREMENT,
	"dni_empleado" TEXT NOT NULL,
	"fecha" DATE NOT NULL,
	"dia_semana" TEXT NOT NULL,
	"estado" TEXT NOT NULL DEFAULT 'Confirmada',
	UNIQUE("dni_empleado", "fecha"),
	FOREIGN KEY("dni_empleado") REFERENCES "EmpleadoNoDeportivo"("dni") ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS "ElementoInvalidadoVacacion" (
	"id_invalidado" INTEGER PRIMARY KEY AUTOINCREMENT,
	"dni_empleado" TEXT NOT NULL,
	"fecha" DATE NOT NULL,
	"tipo" TEXT NOT NULL,
	"detalle" TEXT NOT NULL,
	FOREIGN KEY("dni_empleado") REFERENCES "EmpleadoNoDeportivo"("dni") ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS "AlertaGerente" (
	"id_alerta" INTEGER PRIMARY KEY AUTOINCREMENT,
	"dni_empleado" TEXT NOT NULL,
	"nombre_empleado" TEXT NOT NULL,
	"fecha_creacion" TEXT NOT NULL,
	"mensaje" TEXT NOT NULL,
	"leida" INTEGER NOT NULL DEFAULT 0 CHECK("leida" IN (0, 1)),
	FOREIGN KEY("dni_empleado") REFERENCES "EmpleadoNoDeportivo"("dni") ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS "AsuntoPropioEmpleado" (
	"id_asunto_propio" INTEGER PRIMARY KEY AUTOINCREMENT,
	"dni_empleado" TEXT NOT NULL,
	"fecha" DATE NOT NULL,
	"dia_semana" TEXT NOT NULL,
	"estado" TEXT NOT NULL DEFAULT 'Confirmado',
	UNIQUE("dni_empleado", "fecha"),
	FOREIGN KEY("dni_empleado") REFERENCES "EmpleadoNoDeportivo"("dni") ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS "ElementoInvalidadoAsuntoPropio" (
	"id_invalidado" INTEGER PRIMARY KEY AUTOINCREMENT,
	"dni_empleado" TEXT NOT NULL,
	"fecha" DATE NOT NULL,
	"tipo" TEXT NOT NULL,
	"detalle" TEXT NOT NULL,
	FOREIGN KEY("dni_empleado") REFERENCES "EmpleadoNoDeportivo"("dni") ON DELETE CASCADE ON UPDATE CASCADE
);


