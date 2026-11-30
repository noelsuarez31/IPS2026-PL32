package giis.demo.jdbc;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.List;
import java.util.Map;

import giis.demo.exceptions.AbonoNoPermitidoException;
import giis.demo.exceptions.PersistenceException;
import giis.demo.jdbc.abonados.AbonadoJdbc;
import giis.demo.jdbc.abonados.AbonoJdbc;
import giis.demo.jdbc.abonados.EntradaAbonadoJdbc;
import giis.demo.jdbc.accion.AccionJdbc;
import giis.demo.jdbc.accion.CampanaJdbc;
import giis.demo.jdbc.accion.CompraCampanaJdbc;
import giis.demo.jdbc.asuntospropios.AsuntosPropiosJdbc;
import giis.demo.jdbc.empleado.BaseEmpleadoJdbc;
import giis.demo.jdbc.empleado.EmpleadoDeportivoJdbc;
import giis.demo.jdbc.empleado.EmpleadoNoDeportivoJdbc;
import giis.demo.jdbc.entradas.ButacaJdbc;
import giis.demo.jdbc.entradas.PartidoJdbc;
import giis.demo.jdbc.entradas.PrecioSeccionJdbc;
import giis.demo.jdbc.entradas.RegistrarVentaJdbc;
import giis.demo.jdbc.entrevistas.EntrevistaJdbc;
import giis.demo.jdbc.entrevistas.FranjaJdbc;
import giis.demo.jdbc.equipo.CategoriaEquipoJdbc;
import giis.demo.jdbc.equipo.EntrenamientoJdbc;
import giis.demo.jdbc.equipo.EquipoJdbc;
import giis.demo.jdbc.historial.HistorialJdbc;
import giis.demo.jdbc.horarios.HorarioEspecificoJdbc;
import giis.demo.jdbc.horarios.HorarioPeriodicoJdbc;
import giis.demo.jdbc.login.MiembroJdbc;
import giis.demo.jdbc.mantenimiento.TareaMantenimientoJdbc;
import giis.demo.jdbc.medico.LesionJdbc;
import giis.demo.jdbc.noticias.NoticiaJdbc;
import giis.demo.jdbc.reservas.ComprobarDisponibilidadJdbc;
import giis.demo.jdbc.reservas.InstalacionJdbc;
import giis.demo.jdbc.reservas.ReservaJdbc;
import giis.demo.jdbc.reservas.UsuarioJdbc;
import giis.demo.jdbc.tienda.ProductoJdbc;
import giis.demo.jdbc.tienda.RegistrarVentaMerchandising;
import giis.demo.jdbc.vacaciones.VacacionesJdbc;
import giis.demo.model.abonos.Abonado;
import giis.demo.model.abonos.Abono;
import giis.demo.model.accion.Accion;
import giis.demo.model.accion.Accionista;
import giis.demo.model.accion.Campana;
import giis.demo.model.accion.ResultadoCompra;
import giis.demo.model.asuntospropios.AsuntoPropioEmpleado;
import giis.demo.model.asuntospropios.ElementoInvalidadoAsuntoPropio;
import giis.demo.model.empleado.BaseEmpleado;
import giis.demo.model.empleado.EmpleadoDeportivo;
import giis.demo.model.empleado.EmpleadoNoDeportivo;
import giis.demo.model.entradas.Butaca;
import giis.demo.model.entradas.Partido;
import giis.demo.model.entradas.enumerados.TipoSeccion;
import giis.demo.model.entradas.enumerados.TipoTribuna;
import giis.demo.model.entrevistas.FranjaHoraria;
import giis.demo.model.equipo.CategoriaEquipo;
import giis.demo.model.equipo.Equipo;
import giis.demo.model.equipo.EventoOcupacion;
import giis.demo.model.historial.Ingreso;
import giis.demo.model.historial.LineaDetalle;
import giis.demo.model.horarios.HorarioEspecifico;
import giis.demo.model.horarios.HorarioPeriodico;
import giis.demo.model.log.GestionLogSesion;
import giis.demo.model.mantenimiento.TareaMantenimiento;
import giis.demo.model.medico.EvolucionLesion;
import giis.demo.model.medico.Lesion;
import giis.demo.model.noticias.Noticia;
import giis.demo.model.reserva.Instalacion;
import giis.demo.model.reserva.Intervalo;
import giis.demo.model.reserva.Reserva;
import giis.demo.model.reserva.Usuario;
import giis.demo.model.tienda.Producto;
import giis.demo.model.vacaciones.AlertaGerente;
import giis.demo.model.vacaciones.ElementoInvalidadoVacacion;
import giis.demo.model.vacaciones.VacacionEmpleado;
import giis.demo.util.ApplicationException;
import giis.demo.util.UnexpectedException;

import giis.demo.jdbc.tienda.HorarioAperturaJdbc;
import giis.demo.model.tienda.HorarioDiaTienda;

public class JDBC {

	// public static final String DRIVER_GROUP2 = "org.sqlite.JDBC";
	public static final String URL_GROUP2 = "jdbc:sqlite:DemoDB.db";

	private Connection con;

	/**
	 * Constructor de la clase, inicializa la conexion
	 */
	public JDBC() {

		try {

			con = DriverManager.getConnection(URL_GROUP2);

		} catch (SQLException e) {
			e.printStackTrace();
			throw new UnexpectedException(e);
		}

	}

	/**
	 * Obtiene las butacas libres disponibles
	 * 
	 * @param idPartido
	 * @param tribuna
	 * @param seccion
	 * @return las butcas libres
	 * @throws SQLException
	 */
	public List<Butaca> getFreeButacas(int idPartido, TipoTribuna tribuna, TipoSeccion seccion) throws SQLException {

		return ButacaJdbc.getFreeButacas(con, idPartido, tribuna, seccion);

	}

	/**
	 * Obtienes los distintos partidos disponibles
	 * 
	 * @return los partidos disponibles
	 * @throws SQLException
	 */
	public List<Partido> getPartidos() throws SQLException {

		return PartidoJdbc.getPartidos(con);

	}

	/**
	 * Almacena las entradas y la venta
	 * 
	 * @param idPartido
	 * @param butacasSeleccionadas
	 * @throws SQLException
	 */
	public void almacenar(int idPartido, List<Butaca> butacasSeleccionadas) throws SQLException {

		RegistrarVentaJdbc.registrar(con, idPartido, butacasSeleccionadas);
		GestionLogSesion.registrarModificacionBBDD("insert",
				"Entrada / Venta (partido=" + idPartido + ", butacas=" + butacasSeleccionadas.size() + ")");

	}

	/**
	 * Obtiene todas las butacas en una tribuna y sección
	 * 
	 * @param idPartido
	 * @param tribuna
	 * @param seccion
	 * @return butacas de una tribuna y seccion
	 * @throws SQLException
	 */
	public List<Butaca> getAllButacas(int idPartido, TipoTribuna tribuna, TipoSeccion seccion) throws SQLException {

		return ButacaJdbc.getAllButacas(con, idPartido, tribuna, seccion);

	}

	/**
	 * Cierra la conexion
	 * 
	 * @throws SQLException
	 */
	public void close() throws SQLException {

		if (con != null && !con.isClosed()) {

			con.close();
		}

	}

	/**
	 * Devuelve el objeto categoria con todos los atributos a partir del nombre de
	 * la categoria
	 * 
	 * @param nombreCategoriaSeleccionada
	 * @return
	 * @throws SQLException
	 */
	public CategoriaEquipo obtenerObjetoCategoria(String nombreCategoriaSeleccionada) throws SQLException {
		return CategoriaEquipoJdbc.obtenerObjetoCategoria(con, nombreCategoriaSeleccionada);
	}

	/**
	 * Devuelve una lista con empleados deportivos cuya posicion es
	 * TECNICO_ADICIONAL
	 * 
	 * @return
	 * @throws SQLException
	 */
	public List<EmpleadoDeportivo> obtenerRestoTecnicos() throws SQLException {
		return EmpleadoDeportivoJdbc.obtenerRestoTecnicos(con);
	}

	/**
	 * Devuelve una lista con el nombre de las categorias para un tipo de equipo
	 * correspondiente
	 * 
	 * @param tipo
	 * @return
	 * @throws SQLException
	 */
	public List<String> obtenerNombreDeCategoriasPorTipo(String tipo) throws SQLException {
		return CategoriaEquipoJdbc.obtenerNombreDeCategoriasPorTipo(con, tipo);
	}

	/**
	 * Devuelve una lista con los empleados deportivos cuya posicion es JUGADOR y no
	 * tienen equipo asignado
	 * 
	 * @param categoria
	 * @return
	 * @throws SQLException
	 */
	public List<EmpleadoDeportivo> obtenerJugadoresDisponibles(CategoriaEquipo categoria) throws SQLException {
		return EmpleadoDeportivoJdbc.obtenerJugadoresDisponibles(con, categoria);
	}

	/**
	 * Devuelve una lista de empleados deportivos con posicion ENTRENADOR que no
	 * tienen equipo asignado
	 * 
	 * @return
	 * @throws SQLException
	 */
	public List<EmpleadoDeportivo> obtenerEntrenadoresDisponibles() throws SQLException {
		return EmpleadoDeportivoJdbc.obtenerEntrenadoresDisponibles(con);
	}

	/**
	 * Almacena el equipo creado en la BBDD. Validando que los jugadores,
	 * entrenadores y tecnicos adicionales no tengan un equipo asignado ya. Les
	 * asigna el id del nuevo equipo.
	 * 
	 * @param equipo
	 * @param jugadores
	 * @param entrenadores
	 * @param tecnicosAdicionales
	 * @throws SQLException
	 */
	public void almacenarEquipo(Equipo equipo, List<EmpleadoDeportivo> jugadores, List<EmpleadoDeportivo> entrenadores,
			List<EmpleadoDeportivo> tecnicosAdicionales) throws SQLException {
		EquipoJdbc.almacenarEquipo(con, equipo, jugadores, entrenadores, tecnicosAdicionales);
		GestionLogSesion.registrarModificacionBBDD("insert", "Equipo (" + equipo.getNombre() + ")");
	}

	/**
	 * Inserta el horario en la tabla
	 * 
	 * @param horario
	 * @throws SQLException
	 */
	public void añadirHorarioPeriodico(HorarioPeriodico horario) throws SQLException {
		HorarioPeriodicoJdbc.añadirHorario(con, horario);
		GestionLogSesion.registrarModificacionBBDD("insert",
				"HorarioPeriodico (dni=" + horario.getDni_empleado() + ", dia=" + horario.getDia_semana() + ", "
						+ horario.getHora_inicio() + "-" + horario.getHora_fin() + ")");
	}

	/**
	 * Devuelve los horarios de un empleado
	 * 
	 * @param idEmpleado
	 * @throws SQLException
	 */
	public List<HorarioPeriodico> getHorariosPeriodicosEmpleado(String dniEmpleado) throws SQLException {
		return HorarioPeriodicoJdbc.getHorariosEmpleado(con, dniEmpleado);
	}

	public List<EmpleadoNoDeportivo> getEmpleadosNoDeportivos() throws SQLException {
		return EmpleadoNoDeportivoJdbc.getEmpleadosNoDeportivos(con);
	}

	public void añadirHorarioEspecifico(HorarioEspecifico horario) throws SQLException {
		HorarioEspecificoJdbc.añadirHorarioEspecifico(con, horario);
		GestionLogSesion.registrarModificacionBBDD("insert",
				"HorarioEspecifico (dni=" + horario.getDni_empleado() + ", fecha=" + horario.getFecha() + ", "
						+ horario.getHora_inicio() + "-" + horario.getHora_fin() + ")");
	}
	
	/**
     * Devuelve todos los horarios de apertura de la tienda: los que ya valen y los cambios pendientes
     */
    public List<HorarioDiaTienda> getHorariosAperturaTienda() throws SQLException {
        return HorarioAperturaJdbc.getHorarios(con);
    }

    /**
     * Guarda un cambio del horario de apertura de un dia de la semana, sustituyendo al cambio pendiente si lo habia
     */
    public void guardarCambioAperturaTienda(HorarioDiaTienda horario, LocalDate hoy) throws SQLException {
        boolean autoCommitOriginal = con.getAutoCommit();
        try {
            con.setAutoCommit(false);
            HorarioAperturaJdbc.borrarPendientes(con, horario.getDiaSemana(), hoy);
            HorarioAperturaJdbc.insertar(con, horario);
            con.commit();
        } catch (SQLException e) {
            con.rollback();
            throw e;
        } finally {
            con.setAutoCommit(autoCommitOriginal);
        }
        GestionLogSesion.registrarModificacionBBDD("insert", "HorarioAperturaTienda (dia=" + horario.getDiaSemana()
                + ", desde=" + horario.getFechaDesde() + ", " + horario.getDescripcion() + ")");
    }

    /**
     * Borra el cambio pendiente del horario de apertura de un dia de la semana, si lo hay
     */
    public void descartarCambioAperturaTienda(int diaSemana, LocalDate hoy) throws SQLException {
        boolean autoCommitOriginal = con.getAutoCommit();
        int borrados;
        try {
            con.setAutoCommit(false);
            borrados = HorarioAperturaJdbc.borrarPendientes(con, diaSemana, hoy);
            con.commit();
        } catch (SQLException e) {
            con.rollback();
            throw e;
        } finally {
            con.setAutoCommit(autoCommitOriginal);
        }
        if (borrados > 0) {
            GestionLogSesion.registrarModificacionBBDD("delete",
                    "HorarioAperturaTienda (dia=" + diaSemana + ", cambio pendiente descartado)");
        }
    }

	public boolean tieneHorariosPeriodicos(String dniEmpleado) throws SQLException {
		return HorarioEspecificoJdbc.tieneHorariosPeriodicos(con, dniEmpleado);
	}

	public List<HorarioEspecifico> getHorariosEspecificosFecha(String dniEmpleado, String fecha) throws SQLException {
		return HorarioEspecificoJdbc.getHorariosFecha(con, dniEmpleado, fecha);
	}

	public List<HorarioEspecifico> getHorariosEspecificosRango(String dniEmpleado, String fechaInicio, String fechaFin)
			throws SQLException {
		return HorarioEspecificoJdbc.getHorariosRango(con, dniEmpleado, fechaInicio, fechaFin);
	}

	public List<HorarioEspecifico> getHorariosEspecificosEmpleado(String dniEmpleado) throws SQLException {
		return HorarioEspecificoJdbc.getHorariosEmpleado(con, dniEmpleado);
	}

	/**
	 * Devuelve las instalaciones disponibles a reservar
	 * 
	 * @return instalaciones disponibles para que un usuario externo realice la
	 *         reserva
	 * @throws SQLException
	 */
	public List<Instalacion> getAvailableInstalations() throws SQLException {

		return InstalacionJdbc.getAvailableInstalations(con);

	}

	/**
	 * Devuelve el id del usuario con el nombre y la tarjeta dados. Si no existe, se
	 * crea
	 * 
	 * @param name
	 * @param card
	 * @return el id del usuario en la BBDD
	 * @throws SQLException
	 */
	public void obtenerOCrearUsuario(Usuario user) throws SQLException {

		boolean existia = UsuarioJdbc.checkUserExists(con, user) != -1;
		UsuarioJdbc.obtenerOCrear(con, user);
		if (!existia) {
			GestionLogSesion.registrarModificacionBBDD("insert", "Usuario (" + user.getName() + ")");
		}
	}

	/**
	 * Da de alta un empleado (datos comunes + datos de su tipo) en una unica
	 * transaccion
	 * 
	 * @param empleado EmpleadoDeportivo o EmpleadoNoDeportivo
	 * @throws SQLException
	 */
	public void almacenarEmpleado(BaseEmpleado empleado) throws SQLException {

		boolean autoCommitOriginal = con.getAutoCommit();

		try {
			con.setAutoCommit(false);

			// Comprobamos si ya existe una cuenta de tipo EMPLEADO
			if (!MiembroJdbc.existeMiembro(con, empleado.getDni(), "EMPLEADO")) {

				// Si no existe, creamos la cuenta de empleado
				MiembroJdbc.insertarMiembro(con, empleado.getDni(), empleado.getUsuario(), empleado.getContrasena(),
						"EMPLEADO");
			}

			BaseEmpleadoJdbc.insertarBaseEmpleado(con, empleado);

			if (empleado instanceof EmpleadoDeportivo) {
				EmpleadoDeportivoJdbc.insertarEmpleadoDeportivo(con, (EmpleadoDeportivo) empleado);
			} else {
				EmpleadoNoDeportivoJdbc.insertarEmpleadoNoDeportivo(con, (EmpleadoNoDeportivo) empleado);
			}

			con.commit();

			GestionLogSesion.registrarModificacionBBDD("insert",
					"BaseEmpleado (dni=" + empleado.getDni() + ", usuario=" + empleado.getUsuario() + ", puesto="
							+ empleado.getPosicion() + ")");
		} catch (SQLException e) {
			con.rollback();
			throw e;

		} finally {
			con.setAutoCommit(autoCommitOriginal);
		}
	}

	public boolean existeDniEmpleado(String dni) throws SQLException {
		return BaseEmpleadoJdbc.existeDni(con, dni);
	}

	public boolean existeTelefonoEmpleado(String telefono) throws SQLException {
		return BaseEmpleadoJdbc.existeTelefono(con, telefono);
	}

	public Connection getCon() {
		return con;
	}

	/**
	 * Devuelve una lista de los jugadores que pertenecen al equipo que tiene como
	 * id el pasado por parametro
	 * 
	 * @param idEquipoProfesional
	 * @return
	 * @throws SQLException
	 */
	public List<EmpleadoDeportivo> cargarJugadoresEquipoProfesional(int idEquipoProfesional) throws SQLException {
		return FranjaJdbc.cargarJugadoresEquipoProfesional(con, idEquipoProfesional);
	}

	/**
	 * Devuelve una lista de dnis que pertenecen a entrenadores de equipos
	 * profesionales
	 * 
	 * @return
	 * @throws SQLException
	 */
	public List<String> obtenerDnisEntrenadoresDeEquiposProfesionales() throws SQLException {
		return FranjaJdbc.obtenerDnisEntrenadoresDeEquiposProfesionales(con);
	}

	/**
	 * Almacena la franja segun los datos pasados por parametro
	 * 
	 * @param nuevaFranja
	 * @throws SQLException
	 */
	public void almacenarFranja(FranjaHoraria nuevaFranja) throws SQLException {
		FranjaJdbc.almacenarFranja(con, nuevaFranja);
		GestionLogSesion.registrarModificacionBBDD("insert",
				"FranjaHoraria (jugador=" + nuevaFranja.getDniJugador() + ", fecha=" + nuevaFranja.getFecha() + ")");
	}

	/**
	 * Devuelve true si el jugador tiene asignada una entrevista para esa fecha
	 * 
	 * @param jugador
	 * @param fechaFranja
	 * @return
	 * @throws SQLException
	 */
	public boolean jugadorTieneAsignadaEntrevista(EmpleadoDeportivo jugador, LocalDate fechaFranja)
			throws SQLException {
		return FranjaJdbc.jugadorTieneAsignadaEntrevista(con, jugador, fechaFranja);
	}

	/**
	 * Devuelve el id del equipo al que entrena el entrenador con dni el que se pasa
	 * por parametro
	 * 
	 * @param dniEntrenador
	 * @return
	 * @throws SQLException
	 */
	public int getIdEquipo(String dniEntrenador) throws SQLException {
		return FranjaJdbc.getIdEquipo(con, dniEntrenador);
	}

	/**
	 * Devuelve true si el equipo al que pertenece el jugador tiene asignado un
	 * entrenamiento/partido que tenga conflicto con la fecha y horas pasadas por
	 * parametro
	 * 
	 * @param jugador
	 * @param fechaFranja
	 * @param horaInicio
	 * @param horaFin
	 * @return
	 * @throws SQLException
	 */
	public String equipoTienePartidoOEntrenamiento(EmpleadoDeportivo jugador, LocalDate fechaFranja,
			LocalTime horaInicio, LocalTime horaFin) throws SQLException {
		return FranjaJdbc.equipoTienePartidoOEntrenamiento(con, jugador, fechaFranja, horaInicio, horaFin);
	}

	/**
	 * Devuelve true si el jugador pasado por parametro ya tiene una franja para esa
	 * fecha y hora o tiene otra que tenga conflicto
	 * 
	 * @param jugador
	 * @param fechaFranja
	 * @param horaInicio
	 * @param horaFin
	 * @return
	 * @throws SQLException
	 */
	public boolean yaHayEsaFranjaParaEseJugador(EmpleadoDeportivo jugador, LocalDate fechaFranja, LocalTime horaInicio,
			LocalTime horaFin) throws SQLException {
		return FranjaJdbc.yaHayEsaFranjaParaEseJugador(con, jugador, fechaFranja, horaInicio, horaFin);
	}

	/**
	 * Obtiene el catálogo de productos disponibles en la base de datos
	 * 
	 * @return lista de productos
	 * @throws SQLException
	 */
	public List<Producto> getProductosTienda() throws SQLException {
		return ProductoJdbc.getProductos(con);
	}

	/**
	 * Almacena la venta de merchandising de forma transaccional
	 * 
	 * @param total       Importe total de la cesta
	 * @param lineasCesta Mapa con los productos y sus cantidades
	 * @throws SQLException
	 */
	public void almacenarVentaMerchandising(double total, Map<Producto, Integer> lineasCesta) throws SQLException {
		RegistrarVentaMerchandising.registrar(con, total, lineasCesta);
		GestionLogSesion.registrarModificacionBBDD("insert", "VentaMerchandising (total=" + total + " €)");
	}

	/**
	 * Realiza la reserva de la instalacion
	 * 
	 * @param reserva
	 * @return true si se ha añadido la reserva a la BBDD, false en caso contrario
	 * @throws SQLException
	 */
	public boolean registrarReserva(Reserva reserva) throws SQLException {

		boolean registrada = ReservaJdbc.registrarReserva(con, reserva) == 1;
		if (registrada) {
			GestionLogSesion.registrarModificacionBBDD("insert",
					"Reserva (instalacion=" + reserva.getInstalacionId() + ", fecha=" + reserva.getFechaReserva()
							+ ", " + reserva.getHoraInicio() + "-" + reserva.getHoraFin() + ")");
		}
		return registrada;

	}

	/**
	 * Comprueba si para una fecha y hora de inicio y fin dadas, una instalación
	 * concreta está libre
	 * 
	 * @param id_instalacion
	 * @param fecha
	 * @param horaInicio
	 * @param horaFin
	 * @return true si está libre, false en caso contrario
	 * @throws SQLException
	 */
	public boolean comprobarDisponibilidad(int id_instalacion, LocalDate fecha, LocalTime horaInicio, LocalTime horaFin)
			throws SQLException {

		return ComprobarDisponibilidadJdbc.estaDisponible(con, id_instalacion, fecha, horaInicio, horaFin);

	}

	/**
	 * Obtiene las franjas ocupadas de una instalacion en una fecha indicando el
	 * motivo
	 * 
	 * @param idInstalacion
	 * @param fecha
	 * @return lista de los intervalos
	 * @throws SQLException
	 */
	public List<Intervalo> obtenerOcupaciones(int idInstalacion, LocalDate fecha) throws SQLException {

		return ComprobarDisponibilidadJdbc.obtenerIntervalosOcupados(con, idInstalacion, fecha);

	}

	/**
	 * Obtiene las franjas ocupadas de una instalación relevantes para mantenimiento
	 * en una fecha (partidos, entrenamientos y reservas externas, sin margen de
	 * hora y media ni tareas de mantenimiento).
	 * 
	 * @param idInstalacion
	 * @param fecha
	 * @return lista de los intervalos ocupados para mantenimiento
	 * @throws SQLException
	 */
	public List<Intervalo> obtenerOcupacionesMantenimiento(int idInstalacion, LocalDate fecha) throws SQLException {
		return ComprobarDisponibilidadJdbc.obtenerIntervalosOcupadosMantenimiento(con, idInstalacion, fecha);
	}

	/**
	 * Obtiene los intervalos disponibles
	 * 
	 * @param idInstalacion
	 * @param fecha
	 * @return lista de los intervalos
	 * @throws SQLException
	 */
	public List<Intervalo> obtenerIntervalosDisponibels(int idInstalacion, LocalDate fecha) throws SQLException {

		return ComprobarDisponibilidadJdbc.obtenerIntervalosDisponibles(con, idInstalacion, fecha);

	}

	/**
	 * Crea la entrevista y elimina las franjas del jugador para ese mismo dia
	 * 
	 * @param jugadorSeleccionado
	 * @param franjaSeleccionada
	 * @param nombreMedioCom
	 * @throws SQLException
	 */
	public void crearEntrevistaYEliminarFranjasCoincidentes(EmpleadoDeportivo jugadorSeleccionado,
			FranjaHoraria franjaSeleccionada, String nombreMedioCom) throws SQLException {
		EntrevistaJdbc.crearEntrevistaYEliminarFranjasCoincidentes(con, jugadorSeleccionado, franjaSeleccionada,
				nombreMedioCom);
		GestionLogSesion.registrarModificacionBBDD("insert",
				"Entrevista (jugador=" + jugadorSeleccionado.getDni() + ", medio=" + nombreMedioCom + ")");
	}

	/**
	 * Devuelve una lista de Franjas Horarias para el jugador y fecha seleccionados
	 * 
	 * @param jugadorSeleccionado
	 * @param fechaSeleccionada
	 * @return
	 * @throws SQLException
	 */
	public List<FranjaHoraria> cargarFranjas(EmpleadoDeportivo jugadorSeleccionado, LocalDate fechaSeleccionada)
			throws SQLException {
		return EntrevistaJdbc.cargarFranjas(con, jugadorSeleccionado, fechaSeleccionada);
	}

	/**
	 * Devuelve una lista de los jugadores que tienen franjas creadas sin
	 * entrevistas asociadas
	 * 
	 * @return
	 * @throws SQLException
	 */
	public List<EmpleadoDeportivo> getJugadoresConFranjas() throws SQLException {
		return EntrevistaJdbc.getJugadoresConFranjas(con);
	}

	/**
	 * Devuelve los dias del mes y año seleccionados que el jugador tiene franjas
	 * 
	 * @param jugadorSeleccionado
	 * @param mes
	 * @param año
	 * @return
	 * @throws SQLException
	 */
	public List<LocalDate> getDiasConFranjaYSinEntrevista(EmpleadoDeportivo jugadorSeleccionado, int mes, int año)
			throws SQLException {
		return EntrevistaJdbc.getDiasConFranjaYSinEntrevista(con, jugadorSeleccionado, mes, año);
	}

	/**
	 * Devuelve los ingresos (ventas y reservas) producidos entre dos fechas, ambas
	 * incluidas
	 * 
	 * @throws SQLException
	 */
	public List<Ingreso> getIngresos(LocalDate desde, LocalDate hasta) throws SQLException {
		return HistorialJdbc.getIngresos(con, desde, hasta);
	}

	/**
	 * Devuelve las lineas (producto, unidades, precio unitario) de una venta de
	 * merchandising
	 * 
	 * @throws SQLException
	 */
	public List<LineaDetalle> getDetalleVentaMerchandising(int idVenta) throws SQLException {
		return HistorialJdbc.getDetalleVentaMerchandising(con, idVenta);
	}

	public boolean existeTelefonoEnOtroEmpleado(String telefono, String dniPropio) throws SQLException {
		return BaseEmpleadoJdbc.existeTelefonoEnOtroEmpleado(con, telefono, dniPropio);
	}

	/**
	 * Devuelve todos los empleados (deportivos y no deportivos)
	 * 
	 * @throws SQLException
	 */
	public List<BaseEmpleado> getEmpleados() throws SQLException {
		return BaseEmpleadoJdbc.getEmpleados(con);
	}

	/**
	 * Devuelve la categoria del equipo indicado (con sus limites de edad)
	 * 
	 * @throws SQLException
	 */
	public CategoriaEquipo obtenerCategoriaDeEquipo(int idEquipo) throws SQLException {
		return CategoriaEquipoJdbc.obtenerCategoriaDeEquipo(con, idEquipo);
	}

	/**
	 * Modifica los datos de un empleado en una unica transaccion
	 * 
	 * @param dniOriginal dni que tenia el empleado antes de la modificacion
	 * @param empleado    datos nuevos
	 * @throws SQLException
	 */
	public void modificarEmpleado(String dniOriginal, BaseEmpleado empleado) throws SQLException {
		boolean autoCommitOriginal = con.getAutoCommit();
		try {
			con.setAutoCommit(false);
			BaseEmpleadoJdbc.actualizarEmpleado(con, dniOriginal, empleado);
			con.commit();
			GestionLogSesion.registrarModificacionBBDD("update",
					"BaseEmpleado (dni=" + dniOriginal + " -> " + empleado.getDni() + ")");
		} catch (SQLException e) {
			con.rollback();
			throw e;
		} finally {
			con.setAutoCommit(autoCommitOriginal);
		}
	}

	/**
	 * Elimina un empleado y sus datos dependientes en una unica transaccion
	 * 
	 * @throws SQLException
	 */
	public void eliminarEmpleado(String dni) throws SQLException {
		boolean autoCommitOriginal = con.getAutoCommit();
		try {
			con.setAutoCommit(false);
			BaseEmpleadoJdbc.eliminarEmpleado(con, dni);
			con.commit();
			GestionLogSesion.registrarModificacionBBDD("delete", "BaseEmpleado (dni=" + dni + ")");
		} catch (SQLException e) {
			con.rollback();
			throw e;
		} finally {
			con.setAutoCommit(autoCommitOriginal);
		}
	}

	/**
	 * Obtiene todos los equipos locales disponibles
	 * 
	 * @return una lista con los equipos loclaes
	 * @throws SQLException
	 */
	public Equipo[] getEquiposLocales() throws SQLException {

		List<Equipo> equipos = EquipoJdbc.getEquiposPropios(con);

		return equipos.toArray(new Equipo[0]);
	}

	/**
	 * Obtiene los asientos ocupados
	 * 
	 * @param idEquipo
	 * @param nameTribuna
	 * @param nameSeccion
	 * @param now
	 * @return uan lista con los asientos ocupados
	 * @throws SQLException
	 */
	public List<int[]> getAsientosOcupados(int idEquipo, String nameTribuna, String nameSeccion, LocalDate inicio,
			LocalDate fin) throws SQLException {

		return AbonoJdbc.getAsientosOcupados(con, idEquipo, nameTribuna, nameSeccion, inicio, fin);
	}

	/**
	 * Obtiene la informacion del abono segun dni y una fecha
	 * 
	 * @param dni
	 * @param fechaInicio
	 * @return el Abono si existe
	 * @throws SQLException
	 */
	public Abono getInfoAbono(String dni, LocalDate fechaInicio) throws SQLException {

		return AbonoJdbc.getInfoAbono(con, dni, fechaInicio);

	}

	/**
	 * Comprueba si un dni tiene un abono para la temporada indicada
	 * 
	 * @param dni
	 * @param fechaInicio
	 * @return true si tiene, false en caso contrario
	 * @throws SQLException
	 */
	public boolean tieneAbonoEstaTemporada(String dni, LocalDate fechaInicio) throws SQLException {

		return AbonadoJdbc.tieneAbonoTemporada(con, dni, fechaInicio);
	}

	/**
	 * Inserta el abonado en la BBDD
	 * 
	 * @param abonado
	 * @param abono
	 * @throws SQLException
	 */
	public void insertarAbonado(Abonado abonado, Abono abono) throws SQLException {

		AbonadoJdbc.insertarAbonado(con, abonado);
		GestionLogSesion.registrarModificacionBBDD("insert", "Abonado (dni=" + abonado.getDni() + ")");

	}

	/**
	 * Inserta el abono en la BBDD
	 * 
	 * @param abonado
	 * @param abono
	 * @param idEquipo
	 * @throws SQLException
	 * @throws AbonoNoPermitidoException
	 */
	public void venderAbono(Abonado abonado, Abono abono, int idEquipo) throws SQLException, AbonoNoPermitidoException {

		AbonoJdbc.venderAbono(con, abonado, abono, idEquipo);
		GestionLogSesion.registrarModificacionBBDD("insert",
				"Abono (dni=" + abonado.getDni() + ", equipo=" + idEquipo + ")");

	}

	/**
	 * Devuelve la lista de entrenamientos y partidos que tiene el equipo, de id el
	 * pasado por parametro, asociados
	 * 
	 * @param idEquipo
	 * @param fecha
	 * @return
	 * @throws SQLException
	 */
	public List<String> obtenerPartidosYEntrenamientos(int idEquipo, LocalDate fecha) throws SQLException {
		return FranjaJdbc.obtenerPartidosYEntrenamientos(con, idEquipo, fecha);
	}

	/**
	 * Devuelve el precio de un asiento para un partido y una sección dadas
	 * 
	 * @param idPartido
	 * @param seccion
	 * @return el precio del asiento
	 * @throws SQLException
	 */
	public double obtenerPrecio(int idPartido, String seccion) throws SQLException {

		return PrecioSeccionJdbc.getPrecio(con, idPartido, seccion);

	}

	/**
	 * Devuelve la lista de empleados que tienen puesto de JARDINERIA
	 */
	public List<EmpleadoNoDeportivo> getJardineros() throws SQLException {
		return TareaMantenimientoJdbc.getJardineros(con);
	}

	/**
	 * Comprueba si un jardinero tiene otra tarea de mantenimiento solapada en esa
	 * fecha y horario
	 */
	public boolean tieneTareaSolapadaJardinero(String dniJardinero, String fecha, String horaInicio, String horaFin)
			throws SQLException {
		return TareaMantenimientoJdbc.tieneTareaSolapada(con, dniJardinero, fecha, horaInicio, horaFin);
	}

	/**
	 * Registra una tarea de mantenimiento y vincula a los jardineros asignados de
	 * forma transaccional
	 */
	public void registrarTareaMantenimiento(TareaMantenimiento tarea, List<String> dnisJardineros) throws SQLException {
		TareaMantenimientoJdbc.registrarTareaMantenimiento(con, tarea, dnisJardineros);
		GestionLogSesion.registrarModificacionBBDD("insert",
				"TareaMantenimiento (instalacion=" + tarea.getIdInstalacion() + ", fecha=" + tarea.getFecha() + ", "
						+ tarea.getHoraInicio() + "-" + tarea.getHoraFin() + ")");
	}

	/**
	 * Obtiene las tareas de mantenimiento de una instalación en una fecha
	 * determinada
	 */
	public List<TareaMantenimiento> getTareasInstalacionFecha(int idInstalacion, String fecha) throws SQLException {
		return TareaMantenimientoJdbc.getTareasInstalacionFecha(con, idInstalacion, fecha);
	}

	/**
	 * Obtiene los datos de un abonado dado un dni
	 * 
	 * @param dni
	 * @return datos de un abonado
	 * @throws SQLException
	 */
	public Abonado getObtenerDatosAbonado(String dni) throws SQLException {

		return AbonadoJdbc.obtenerDatosAbonado(con, dni);
	}

	/**
	 * Obtiene el abono disponible dado un dni, un equipo y una fecha
	 * 
	 * @param dni
	 * @param idEquipo
	 * @param fecha
	 * @return
	 * @throws SQLException
	 */
	public Abono getAbonoParaPartido(String dni, int idEquipo, LocalDate fecha) throws SQLException {
		return AbonoJdbc.getAbonoParaPartido(con, dni, idEquipo, fecha);
	}

	/**
	 * Obtiene una lista con los partidos declarados como el dia del club
	 * 
	 * @return una lista con los partidos
	 * @throws SQLException
	 */
	public List<Partido> getPartidosDelDiaDelClub(String dni) throws SQLException {

		return PartidoJdbc.getPartidosDelDiaDelClub(con, dni);

	}

	/**
	 * Comprueba que exista un abonado con ese Dni
	 * 
	 * @param dni
	 * @return
	 * @throws SQLException
	 */
	public boolean comprobarDniAbonado(String dni) throws SQLException {
		return AbonadoJdbc.existeAbonado(con, dni);
	}

	/**
	 * Registra la entrada en la BBDD
	 * 
	 * @param dni
	 * @param partido
	 * @return
	 * @throws SQLException
	 * @throws AbonoNoPermitidoException
	 */
	public int registrarEntradaAbonado(String dni, Partido partido) throws SQLException, AbonoNoPermitidoException {
		int idEntrada = EntradaAbonadoJdbc.registrar(con, dni, partido);
		GestionLogSesion.registrarModificacionBBDD("insert",
				"EntradaAbonado (dni=" + dni + ", partido=" + partido.getId_partido() + ")");
		return idEntrada;
	}

	/**
	 * Devuelve la lista completa de todos los accionistas registrados.
	 */
	public List<Accionista> getAccionistas() throws SQLException {
		return AccionJdbc.getAccionistas(con);
	}

	/**
	 * Busca un accionista por su DNI.
	 */
	public Accionista getAccionistaByDni(String dni) throws SQLException {
		return AccionJdbc.getAccionistaByDni(con, dni);
	}

	/**
	 * Devuelve el número total de acciones emitidas por el club.
	 */
	public int getTotalAccionesEmitidas() throws SQLException {
		return AccionJdbc.getTotalAccionesClub(con);
	}

	/**
	 * Devuelve las acciones pertenecientes a un accionista ordenadas por fecha de
	 * adquisición.
	 */
	public List<Accion> getAccionesPropietario(String dni) throws SQLException {
		return AccionJdbc.getAccionesPropietario(con, dni);
	}

	/**
	 * Devuelve la lista de equipos externos rivales (visitantes)
	 */
	public List<Equipo> getEquiposVisitantes() throws SQLException {
		return EquipoJdbc.getEquiposExternos(con);
	}

	/**
	 * Devuelve la lista de equipos propios de la organización (locales)
	 */
	public List<Equipo> getEquiposPropios() throws SQLException {
		return EquipoJdbc.getEquiposPropios(con);
	}

	/**
	 * Comprueba colisiones de horario para un partido en la instalación y fecha.
	 */
	public void comprobarColisionesPartido(LocalDate fecha, LocalTime horaInicio, LocalTime horaFin, int idInstalacion)
			throws SQLException {
		EquipoJdbc.comprobarColisionesPartido(con, fecha, horaInicio, horaFin, idInstalacion);
	}

	public List<EventoOcupacion> obtenerSobreescribiblesPartidoSolapados(int idEquipoLocal, int idInstalacion,
			LocalDate fecha, LocalTime horaInicio, LocalTime horaFin) throws SQLException {
		return EquipoJdbc.obtenerSobreescribiblesPartidoSolapados(con, idEquipoLocal, idInstalacion, fecha, horaInicio,
				horaFin);
	}

	/**
	 * Cancela y elimina de la base de datos las actividades sobreescritas (reservas, jardinería, franjas, entrevistas).
	 */
	public void cancelarEventosSobreescritos(List<EventoOcupacion> cancelables) throws SQLException {
		EquipoJdbc.cancelarEventosSobreescritos(con, cancelables);
	}

	/**
	 * Registra el partido, sus precios de sección y cancela atómicamente los
	 * eventos sobreescritos.
	 */
	public void guardarPartidoCancelandoCoincidentes(int idLocal, int idVisitante, int idInstalacion, LocalDate fecha,
			LocalTime horaInicio, LocalTime horaFin, boolean esDiaClub, double precioAbonado,
			Map<TipoSeccion, Double> preciosSeccion, List<EventoOcupacion> cancelables) throws SQLException {
		EquipoJdbc.guardarPartidoCancelandoCoincidentes(con, idLocal, idVisitante, idInstalacion, fecha, horaInicio,
				horaFin, esDiaClub, precioAbonado, preciosSeccion, cancelables);
		GestionLogSesion.registrarModificacionBBDD("insert",
				"Partido (local=" + idLocal + ", visitante=" + idVisitante + ", fecha=" + fecha + ")");
	}

	public List<EventoOcupacion> obtenerEventosOcupacionPartido(int idEquipoLocal, int idInstalacion, LocalDate fecha)
			throws SQLException {
		return EquipoJdbc.obtenerEventosOcupacionPartido(con, idEquipoLocal, idInstalacion, fecha);
	}

	/**
	 * Devuelve una lista de dnis de entrenadores con equipos asociados
	 * 
	 * @return
	 * @throws SQLException
	 */
	public List<String> obtenerDnisEntrenadoresConEquipo() throws SQLException {
		return EntrenamientoJdbc.obtenerDnisEntrenadoresConEquipo(con);
	}

	/**
	 * Devuelve un string que es el nombre del equipo al que esta asociado el
	 * entrenador
	 * 
	 * @param dniEntrenador
	 * @return
	 * @throws SQLException
	 */
	public String obtenerNombreEquipoPorDniEntrenador(String dniEntrenador) throws SQLException {
		return EntrenamientoJdbc.obtenerNombreEquipoPorDniEntrenador(con, dniEntrenador);
	}

	/**
	 * Devuelve el id del equipo por el dni del entrenador
	 * 
	 * @param dniEntrenador
	 * @return
	 * @throws SQLException
	 */
	public int obtenerIdEquipoPorDniEntrenador(String dniEntrenador) throws SQLException {
		return EntrenamientoJdbc.obtenerIdEquipoPorDniEntrenador(con, dniEntrenador);
	}
	
	/**
	 * Devuelve la lista de noticias almacenadas en la BBDD
	 * @return
	 * @throws SQLException
	 */
	public List<Noticia> getNoticias() throws SQLException {
		return NoticiaJdbc.getNoticias(con);
	}

	/**
	 * Devuelve una lista de eventos que ocupan las instalaciones. Incluye: Tareas
	 * de jardineria, reservas externas, entrenamientos/partidos de otros equipos o
	 * del equipo que entrena el entrenador y entrevistas de los jugadores
	 * pertenecientes al equipo
	 * 
	 * @param idEquipo
	 * @param idInstalacion
	 * @param fecha
	 * @return
	 * @throws SQLException
	 */
	public List<EventoOcupacion> obtenerEventosOcupacion(int idEquipo, int idInstalacion, LocalDate fecha)
			throws SQLException {
		return EntrenamientoJdbc.obtenerEventosOcupacion(con, idEquipo, idInstalacion, fecha);
	}

	/**
	 * Comprueba las colisiones del entrenamiento a crear con la ocupacion de las
	 * instalaciones
	 * 
	 * @param fecha
	 * @param horaInicio
	 * @param horaFin
	 * @param idEquipo
	 * @param idInstalacion
	 * @throws SQLException
	 * @throws PersistenceException
	 */
	public void comprobarColisionesEntrenamiento(LocalDate fecha, LocalTime horaInicio, LocalTime horaFin, int idEquipo,
			int idInstalacion) throws SQLException, PersistenceException {
		EntrenamientoJdbc.comprobarColisiones(con, fecha, horaInicio, horaFin, idEquipo, idInstalacion);
	}

	public List<EventoOcupacion> obtenerEventosSobreescribiblesSolapados(int idEquipo, int idInstalacion,
			LocalDate fecha, LocalTime horaInicio, LocalTime horaFin) throws SQLException {
		return EntrenamientoJdbc.obtenerEventosSobreescribiblesSolapados(con, idEquipo, idInstalacion, fecha,
				horaInicio, horaFin);
	}

	public void guardarEntrenamientoCancelandoCoincidentes(LocalDate fecha, LocalTime horaInicio, LocalTime horaFin,
			int idEquipo, int idInstalacion, List<EventoOcupacion> eventosACancelar) throws SQLException {
		EntrenamientoJdbc.guardarEntrenamientoCancelandoCoincidentes(con, fecha, horaInicio, horaFin, idEquipo,
				idInstalacion, eventosACancelar);
		GestionLogSesion.registrarModificacionBBDD("insert",
				"Entrenamiento (equipo=" + idEquipo + ", instalacion=" + idInstalacion + ", fecha=" + fecha + ")");
	}

	/**
	 * Devuelve la campaña de acciones activa o null si no hay ninguna.
	 */
	public Campana getCampanaActiva() throws SQLException {
		return CampanaJdbc.getCampanaActiva(con);
	}

    /**
     * Lanza una campaña de acciones en una unica transaccion: la crea en la fase 1
     * y guarda las acciones que posee cada accionista en este momento.
     * 
     * @throws ApplicationException si ya hay una campaña activa
     */
    public void lanzarCampana(double precio, int numAcciones) throws SQLException {
        boolean autoCommitOriginal = con.getAutoCommit();
        try {
            con.setAutoCommit(false);
            if (CampanaJdbc.getCampanaActiva(con) != null) {
				throw new ApplicationException("Ya hay una campaña activa.");
			}
            int idCampana = CampanaJdbc.insertarCampana(con, precio, numAcciones, LocalDateTime.now());
            CampanaJdbc.insertarAccionesIniciales(con, idCampana);
            con.commit();
            GestionLogSesion.registrarModificacionBBDD("insert",
                    "Campana (acciones=" + numAcciones + ", precio=" + precio + " €)");
        } catch (SQLException | RuntimeException e) {
            con.rollback();
            throw e;
        } finally {
            con.setAutoCommit(autoCommitOriginal);
        }
    }
    
    /**
     * Avanza la campaña a la fase siguiente.
     * 
     * @return false si la campaña ya no estaba en la fase indicada o no se puede avanzar
     */
    public boolean avanzarFaseCampana(int idCampana, int faseActual) throws SQLException {
        boolean avanzada = CampanaJdbc.avanzarFase(con, idCampana, faseActual);
        if (avanzada) {
            GestionLogSesion.registrarModificacionBBDD("update", "Campana (avance de fase id=" + idCampana + ")");
        }
        return avanzada;
    }

	/**
	 * Cierra la campaña (solo posible en la ultima fase).
	 * 
	 * @return false si la campaña ya no estaba activa o no estaba en la ultima fase
	 */
	public boolean cerrarCampana(int idCampana) throws SQLException {
		boolean cerrada = CampanaJdbc.cerrarCampana(con, idCampana);
		if (cerrada) {
			GestionLogSesion.registrarModificacionBBDD("update", "Campana (cierre id=" + idCampana + ")");
		}
		return cerrada;
	}

	/**
	 * Pone una acción a la venta fijando su precio de venta.
	 */
	public void ponerAccionEnVenta(int idAccion, BigDecimal precioVenta) throws SQLException {
		AccionJdbc.ponerAccionEnVenta(con, idAccion, precioVenta);
		GestionLogSesion.registrarModificacionBBDD("update",
				"Accion (puesta en venta id=" + idAccion + ", precio=" + precioVenta + " €)");
	}

	/**
	 * Retira una acción de la venta restableciendo su estado y precio.
	 */
	public void retirarAccionDeVenta(int idAccion) throws SQLException {
		AccionJdbc.retirarAccionDeVenta(con, idAccion);
		GestionLogSesion.registrarModificacionBBDD("update", "Accion (retirada de venta id=" + idAccion + ")");
	}

	/**
	 * Devuelve las acciones puestas a la venta por otros accionistas (excluyendo
	 * las del comprador).
	 */
	public List<Accion> getAccionesEnVenta(String dniCompradorExcluir) throws SQLException {
		return AccionJdbc.getAccionesEnVenta(con, dniCompradorExcluir);
	}

	/**
	 * Ejecuta la compra de una o varias acciones por parte de un comprador.
	 */
	public void comprarAcciones(String dniComprador, List<Integer> idsAcciones) throws SQLException {
		AccionJdbc.comprarAcciones(con, dniComprador, idsAcciones);
		GestionLogSesion.registrarModificacionBBDD("update",
				"Accion (compra por " + dniComprador + ", cantidad=" + idsAcciones.size() + ")");
	}

	/**
	 * Registra la compra de acciones de la campaña en una unica transaccion.
	 * 
	 * @throws ApplicationException si la campaña ha cambiado desde que se mostró o
	 *                              se supera el cupo
	 */
	public ResultadoCompra comprarAccionesCampana(Campana campana, Accionista comprador, boolean esNuevo, int unidades,
			String usuario, String hashContrasena) throws SQLException {

		ResultadoCompra resultado = CompraCampanaJdbc.comprar(con, campana, comprador, esNuevo, unidades, usuario,
				hashContrasena);
		GestionLogSesion.registrarModificacionBBDD("insert",
				"CampanaAccionista / Accion (comprador=" + comprador.getDni() + ", unidades=" + unidades + ")");
		return resultado;
	}
	
	/**
	 * Inserta un partido importado desde archivo externo en la base de datos.
	 */
	public void insertarPartidoImportado(int idLocal, int idVisitante, int idInstalacion,
			LocalDate fecha, LocalTime horaInicio, LocalTime horaFin) throws SQLException {
		EquipoJdbc.insertarPartidoImportado(con, idLocal, idVisitante, idInstalacion, fecha,
				horaInicio, horaFin);

		GestionLogSesion.registrarModificacionBBDD("insert", 
				"Partido (local=" + idLocal + ", visitante=" + idVisitante + ", fecha=" + fecha + ")");
	}
	
	/**
	 * Obtiene el ID del equipo visitante o lo registra si no existe en la base de datos.
	 */
	public int obtenerOCrearEquipoVisitante(String nombreVisitante, int idLocal) throws SQLException {
		return EquipoJdbc.obtenerOCrearEquipoVisitante(con, nombreVisitante, idLocal);
	}

	/**
	 * Comprueba si existe una cuenta de un miembro según su DNI y tipo.
	 */
	public boolean existeMiembro(String dni, String tipo) throws SQLException {
		return MiembroJdbc.existeMiembro(con, dni, tipo);
	}

	/**
	 * Comprueba si existe un nombre de usuario.
	 */
	public boolean existeUsuarioEmpleado(String usuario) throws SQLException {
		return MiembroJdbc.existeNombreUsuario(con, usuario);
	}

	/**
	 * Comprueba si otro miembro utiliza ese nombre de usuario.
	 */
	public boolean existeUsuarioEnOtroEmpleado(String usuario, String dniPropio, String tipo) throws SQLException {
		return MiembroJdbc.existeNombreUsuarioOtroMiembro(con, usuario, dniPropio, tipo);
	}

	/**
	 * Devuelve las credenciales de un usuario. {dni, contrasena, tipo}
	 */
	public String[] getCredenciales(String nombreUsuario) throws SQLException {
		return MiembroJdbc.getCredenciales(con, nombreUsuario);
	}

	/**
	 * Devuelve las credenciales de todas las cuentas asociadas a un DNI. Cada
	 * elemento contiene {nombreUsuario, contrasena, tipo}.
	 */
	public List<String[]> getCredencialesPorDni(String dni) throws SQLException {
		return MiembroJdbc.getCredencialesPorDni(con, dni);
	}

	/**
	 * Actualiza las credenciales de una cuenta concreta.
	 */
	public boolean actualizarCredenciales(String dni, String tipo, String user, String contrasenia)
			throws SQLException {
		boolean actualizado = MiembroJdbc.actualizarCredenciales(con, dni, tipo, user, contrasenia);
		if (actualizado) {
			GestionLogSesion.registrarModificacionBBDD("update",
					"Miembro (dni=" + dni + ", tipo=" + tipo + ", usuario=" + user + ")");
		}
		return actualizado;
	}

	/**
	 * Elimina las credenciales de una cuenta concreta.
	 */
	public boolean eliminarCredenciales(String dni, String tipo) throws SQLException {
		boolean eliminado = MiembroJdbc.eliminarMiembro(con, dni, tipo);
		if (eliminado) {
			GestionLogSesion.registrarModificacionBBDD("delete",
					"Miembro (dni=" + dni + ", tipo=" + tipo + ")");
		}
		return eliminado;
	}
	
	/**
	 * Acciones que aun puede comprar un accionista en la fase 1 de la campaña (0 si
	 * no consta).a
	 */
	public int getCupoFase1Campana(int idCampana, String dni) throws SQLException {
		return CompraCampanaJdbc.getCupoFase1(con, idCampana, dni);
	}
	
	public void insertarNoticia(Noticia noticia) throws SQLException {
		NoticiaJdbc.insertarNoticia(con, noticia);
		GestionLogSesion.registrarModificacionBBDD("insert", "Noticia (" + noticia.getTitular() + ")");
	}
	
	/**
	 * Obtiene todos los jugadores
	 * @return jugadores
	 * @throws SQLException
	 */
	public List<EmpleadoDeportivo> getJugadores() throws SQLException {
		return EmpleadoDeportivoJdbc.getJugadores(con);
	}
	
	/**
	 * Obtiene las lesiones de un jugador
	 * @param dniJugador
	 * @return lista con las lesiones del jugdor
	 * @throws SQLException
	 */
	public List<Lesion> getLesionesJugador(String dniJugador) throws SQLException {
		return LesionJdbc.getLesionesJugador(con, dniJugador);
	}
	
	/**
	 * Obtiene las evoluciones de una lesion
	 * @param idLesion
	 * @return lista con las evoluciones de la lesion especificada
	 * @throws SQLException
	 */
	public List<EvolucionLesion> getEvolucionLesion(int idLesion) throws SQLException {
		return LesionJdbc.getEvolucionLesion(con, idLesion);
	}
	
	/**
	 * Obtiene los jugadores con equipo asignado
	 * @return
	 * @throws SQLException
	 */
	public List<EmpleadoDeportivo> getJugadoresConEquipo() throws SQLException {
		return EmpleadoDeportivoJdbc.getJugadoresConEquipo(con);
	}
	
	/**
	 * Obtiene el equipo de un jugador
	 * @param dni
	 * @return
	 * @throws SQLException
	 */
	public int getIdEquipoJugador(String dni) throws SQLException {
		return LesionJdbc.getIdEquipoJugador(con, dni);
	}

	/**
	 * Obtiene los partidos de un dia
	 * @param idEquipo
	 * @param fecha
	 * @return
	 * @throws SQLException
	 */
	public List<String> getPartidosEquipoDia(int idEquipo, LocalDate fecha) throws SQLException {
		return LesionJdbc.getPartidosEquipoDia(con, idEquipo, fecha);
	}

	/**
	 * Obtiene los entrenamiento de un dia
	 * @param idEquipo
	 * @param fecha
	 * @return
	 * @throws SQLException
	 */
	public List<String> getEntrenamientosEquipoDia(int idEquipo, LocalDate fecha) throws SQLException {
		return LesionJdbc.getEntrenamientosEquipoDia(con, idEquipo, fecha);
	}

	/**
	 * Registra una lesion nueva y su primera evolucion
	 */
	public void registrarLesion(String dniJugador, LocalDate fecha, String tipo, String origen, String valoracion,
			String descripcion) throws SQLException {
		boolean autoCommitOriginal = con.getAutoCommit();
		try {
			con.setAutoCommit(false);
			int idLesion = LesionJdbc.insertarLesion(con, dniJugador, fecha, tipo, origen, Lesion.ESTADO_INICIAL);
			LesionJdbc.insertarEvolucion(con, idLesion, new EvolucionLesion(fecha, valoracion, descripcion));
			con.commit();
			GestionLogSesion.registrarModificacionBBDD("insert",
					"Lesion (jugador=" + dniJugador + ", tipo=" + tipo + ", fecha=" + fecha + ")");
		} catch (SQLException e) {
			con.rollback();
			throw e;
		} finally {
			con.setAutoCommit(autoCommitOriginal);
		}
	}

	/**
	 * Añade una evolucion y actualiza el estado de la lesion 
	 */
	public void registrarEvolucion(Lesion lesion, EvolucionLesion evolucion, String nuevoEstado, LocalDate fechaAlta)
			throws SQLException {
		
		boolean autoCommitOriginal = con.getAutoCommit();
		
		try {
			
			con.setAutoCommit(false);
			
			LesionJdbc.insertarEvolucion(con, lesion.getId(), evolucion);
			LesionJdbc.actualizarEstado(con, lesion.getId(), nuevoEstado, fechaAlta);
			
			con.commit();
			
			GestionLogSesion.registrarModificacionBBDD("insert",
					"EvolucionLesion (lesion=" + lesion.getId() + ", fecha=" + evolucion.getFecha() + ")");
			GestionLogSesion.registrarModificacionBBDD("update",
					"Lesion (id=" + lesion.getId() + ", estado=" + nuevoEstado + ")");
		
		} catch (SQLException e) {
			
			con.rollback();
			
			throw e;
			
		} finally {
			
			con.setAutoCommit(autoCommitOriginal);
			
		}
	}

	public List<VacacionEmpleado> getVacacionesEmpleado(String dniEmpleado) throws SQLException {
		return VacacionesJdbc.getVacacionesEmpleado(con, dniEmpleado);
	}

	public boolean tieneVacacionEnFecha(String dniEmpleado, String fecha) throws SQLException {
		return VacacionesJdbc.tieneVacacionEnFecha(con, dniEmpleado, fecha);
	}

	public List<ElementoInvalidadoVacacion> getElementosInvalidadosVacacion(String dniEmpleado) throws SQLException {
		return VacacionesJdbc.getElementosInvalidadosEmpleado(con, dniEmpleado);
	}

	public List<TareaMantenimiento> getTareasEmpleadoEnFecha(String dniEmpleado, String fecha) throws SQLException {
		return VacacionesJdbc.getTareasEmpleadoEnFecha(con, dniEmpleado, fecha);
	}

	public List<TareaMantenimiento> getTareasEmpleado(String dniEmpleado) throws SQLException {
		return VacacionesJdbc.getTareasEmpleado(con, dniEmpleado);
	}

	public void confirmarVacacionesEmpleado(String dniEmpleado, List<VacacionEmpleado> vacaciones,
			List<ElementoInvalidadoVacacion> invalidados, AlertaGerente alerta) throws SQLException {
		VacacionesJdbc.confirmarVacaciones(con, dniEmpleado, vacaciones, invalidados, alerta);
		GestionLogSesion.registrarModificacionBBDD("insert",
				"VacacionEmpleado (empleado=" + dniEmpleado + ", dias=" + vacaciones.size()
						+ ", invalidados=" + (invalidados != null ? invalidados.size() : 0) + ")");
	}

	public List<AlertaGerente> getAlertasGerentePendientes() throws SQLException {
		return VacacionesJdbc.getAlertasGerentePendientes(con);
	}

	public void marcarAlertasGerenteComoLeidas() throws SQLException {
		VacacionesJdbc.marcarAlertasGerenteComoLeidas(con);
		GestionLogSesion.registrarModificacionBBDD("update", "AlertaGerente (marcadas como leídas)");
	}

	public List<AsuntoPropioEmpleado> getAsuntosPropiosEmpleado(String dniEmpleado) throws SQLException {
		return AsuntosPropiosJdbc.getAsuntosPropiosEmpleado(con, dniEmpleado);
	}

	public boolean tieneAsuntoPropioEnFecha(String dniEmpleado, String fecha) throws SQLException {
		return AsuntosPropiosJdbc.tieneAsuntoPropioEnFecha(con, dniEmpleado, fecha);
	}

	public List<ElementoInvalidadoAsuntoPropio> getElementosInvalidadosAsuntoPropio(String dniEmpleado)
			throws SQLException {
		return AsuntosPropiosJdbc.getElementosInvalidadosEmpleado(con, dniEmpleado);
	}

	public void confirmarAsuntosPropiosEmpleado(String dniEmpleado, List<AsuntoPropioEmpleado> asuntosPropios,
			List<ElementoInvalidadoAsuntoPropio> invalidados, AlertaGerente alerta) throws SQLException {
		AsuntosPropiosJdbc.confirmarAsuntosPropios(con, dniEmpleado, asuntosPropios, invalidados, alerta);
		GestionLogSesion.registrarModificacionBBDD("insert",
				"AsuntoPropioEmpleado (empleado=" + dniEmpleado + ", dias=" + asuntosPropios.size()
						+ ", invalidados/conflictos=" + (invalidados != null ? invalidados.size() : 0) + ")");
	}
}
