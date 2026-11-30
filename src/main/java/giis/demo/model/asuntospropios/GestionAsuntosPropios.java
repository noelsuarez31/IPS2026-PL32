package giis.demo.model.asuntospropios;

import java.sql.SQLException;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;

import giis.demo.jdbc.JDBC;
import giis.demo.model.empleado.EmpleadoNoDeportivo;
import giis.demo.model.empleado.Posicion;
import giis.demo.model.horarios.HorarioEspecifico;
import giis.demo.model.horarios.HorarioPeriodico;
import giis.demo.model.mantenimiento.TareaMantenimiento;
import giis.demo.model.tienda.FranjaTienda;
import giis.demo.model.tienda.GestionHorarioApertura;
import giis.demo.model.tienda.HorarioTienda;
import giis.demo.model.vacaciones.AlertaGerente;
import giis.demo.model.vacaciones.VacacionEmpleado;
import giis.demo.util.ApplicationException;

public class GestionAsuntosPropios {

	public static final int MAX_DIAS_ASUNTOS_PROPIOS = 5;

	private JDBC jdbc = new JDBC();

	public List<EmpleadoNoDeportivo> obtenerEmpleadosNoDeportivos() throws SQLException {
		return jdbc.getEmpleadosNoDeportivos();
	}

	public List<AsuntoPropioEmpleado> obtenerAsuntosPropiosConfirmados(String dniEmpleado) throws SQLException {
		if (dniEmpleado == null || dniEmpleado.isBlank()) {
			return new ArrayList<>();
		}
		return jdbc.getAsuntosPropiosEmpleado(dniEmpleado);
	}

	public List<VacacionEmpleado> obtenerVacacionesConfirmadas(String dniEmpleado) throws SQLException {
		if (dniEmpleado == null || dniEmpleado.isBlank()) {
			return new ArrayList<>();
		}
		return jdbc.getVacacionesEmpleado(dniEmpleado);
	}

	public int contarAsuntosPropiosEnAnio(List<AsuntoPropioEmpleado> lista, int anio) {
		int contador = 0;
		if (lista != null) {
			for (AsuntoPropioEmpleado ap : lista) {
				if (ap.getFecha() != null && !ap.getFecha().isBlank()) {
					if (LocalDate.parse(ap.getFecha()).getYear() == anio) {
						contador++;
					}
				}
			}
		}
		return contador;
	}

	public int obtenerDiasDisponiblesEnAnio(String dniEmpleado, int anio) throws SQLException {
		List<AsuntoPropioEmpleado> confirmados = obtenerAsuntosPropiosConfirmados(dniEmpleado);
		return Math.max(0, MAX_DIAS_ASUNTOS_PROPIOS - contarAsuntosPropiosEnAnio(confirmados, anio));
	}

	public List<ElementoInvalidadoAsuntoPropio> obtenerElementosInvalidadosConfirmados(String dniEmpleado)
			throws SQLException {
		if (dniEmpleado == null || dniEmpleado.isBlank()) {
			return new ArrayList<>();
		}
		return jdbc.getElementosInvalidadosAsuntoPropio(dniEmpleado);
	}

	public List<HorarioPeriodico> obtenerHorariosPeriodicos(String dniEmpleado) throws SQLException {
		return jdbc.getHorariosPeriodicosEmpleado(dniEmpleado);
	}

	public List<HorarioEspecifico> obtenerHorariosEspecificos(String dniEmpleado) throws SQLException {
		return jdbc.getHorariosEspecificosEmpleado(dniEmpleado);
	}

	public List<TareaMantenimiento> obtenerTareasEmpleado(String dniEmpleado) throws SQLException {
		return jdbc.getTareasEmpleado(dniEmpleado);
	}

	public boolean esConsecutivoConAlguno(LocalDate fecha, Set<LocalDate> fechasAsuntosPropios) {
		if (fecha == null || fechasAsuntosPropios == null || fechasAsuntosPropios.isEmpty()) {
			return false;
		}
		return fechasAsuntosPropios.contains(fecha.minusDays(1))
				|| fechasAsuntosPropios.contains(fecha.plusDays(1));
	}

	public boolean tieneTurnosOTareasEnFecha(LocalDate fecha, List<HorarioPeriodico> periodicos,
			List<HorarioEspecifico> especificos, List<TareaMantenimiento> tareas) {
		if (fecha == null) {
			return false;
		}
		String fechaStr = fecha.toString();

		if (especificos != null) {
			for (HorarioEspecifico he : especificos) {
				if (fechaStr.equals(he.getFecha())) {
					return true;
				}
			}
		}

		int diaSemana = fecha.getDayOfWeek().getValue();
		if (periodicos != null) {
			for (HorarioPeriodico hp : periodicos) {
				if (hp.getDia_semana() == diaSemana) {
					return true;
				}
			}
		}

		if (tareas != null) {
			for (TareaMantenimiento t : tareas) {
				if (fechaStr.equals(t.getFecha())) {
					return true;
				}
			}
		}

		return false;
	}

	/**
	 * Obtiene los turnos, tareas y conflictos (por ejemplo, menos de dos vendedores en tienda)
	 * que se producirían al asignar un día de asuntos propios al empleado en una fecha concreta.
	 */
	public List<ElementoInvalidadoAsuntoPropio> obtenerElementosYConflictosEnFecha(EmpleadoNoDeportivo empleado,
			String fechaStr) throws SQLException {
		List<ElementoInvalidadoAsuntoPropio> resultado = new ArrayList<>();
		if (empleado == null || empleado.getDni() == null || empleado.getDni().isBlank()
				|| fechaStr == null || fechaStr.isBlank()) {
			return resultado;
		}

		String dniEmpleado = empleado.getDni();
		if (jdbc.tieneAsuntoPropioEnFecha(dniEmpleado, fechaStr) || jdbc.tieneVacacionEnFecha(dniEmpleado, fechaStr)) {
			return resultado;
		}

		LocalDate fecha = LocalDate.parse(fechaStr);
		int numDiaSemana = fecha.getDayOfWeek().getValue();

		List<HorarioEspecifico> especificos = jdbc.getHorariosEspecificosFecha(dniEmpleado, fechaStr);
		if (!especificos.isEmpty()) {
			for (HorarioEspecifico he : especificos) {
				resultado.add(new ElementoInvalidadoAsuntoPropio(
						0,
						dniEmpleado,
						fechaStr,
						"Turno",
						he.getHora_inicio() + " - " + he.getHora_fin()));
			}
		} else {
			List<HorarioPeriodico> periodicos = jdbc.getHorariosPeriodicosEmpleado(dniEmpleado);
			for (HorarioPeriodico hp : periodicos) {
				if (hp.getDia_semana() == numDiaSemana) {
					resultado.add(new ElementoInvalidadoAsuntoPropio(
							0,
							dniEmpleado,
							fechaStr,
							"Turno",
							hp.getHora_inicio() + " - " + hp.getHora_fin()));
				}
			}
		}

		List<TareaMantenimiento> tareas = jdbc.getTareasEmpleadoEnFecha(dniEmpleado, fechaStr);
		for (TareaMantenimiento t : tareas) {
			String desc = (t.getDescripcion() != null && !t.getDescripcion().isBlank())
					? t.getDescripcion()
					: "Mantenimiento";
			resultado.add(new ElementoInvalidadoAsuntoPropio(
					0,
					dniEmpleado,
					fechaStr,
					"Tarea",
					t.getHoraInicio() + " - " + t.getHoraFin() + " (" + desc + ")"));
		}

		// Comprobación de conflictos de tienda (menos de 2 vendedores en alguna franja de apertura)
		if (empleado.getPosicion() == Posicion.EMPLEADO_DE_TIENDA) {
			resultado.addAll(detectarConflictosTiendaEnFecha(dniEmpleado, fecha));
		}

		return resultado;
	}

	private List<ElementoInvalidadoAsuntoPropio> detectarConflictosTiendaEnFecha(String dniExcluido, LocalDate fecha)
			throws SQLException {
		List<ElementoInvalidadoAsuntoPropio> conflictos = new ArrayList<>();
		HorarioTienda horarioTienda = new GestionHorarioApertura().cargarHorario();
		List<FranjaTienda> franjas = horarioTienda.franjasDe(fecha);
		if (franjas.isEmpty()) {
			return conflictos;
		}

		String fechaStr = fecha.toString();
		int diaSemana = fecha.getDayOfWeek().getValue();
		List<LocalDateTime[]> turnosExcluido = obtenerTurnosEfectivosEnFecha(fecha, fechaStr, diaSemana, dniExcluido);
		if (turnosExcluido.isEmpty()) {
			return conflictos;
		}

		List<EmpleadoNoDeportivo> todos = jdbc.getEmpleadosNoDeportivos();
		List<List<LocalDateTime[]>> turnosOtrosVendedores = new ArrayList<>();
		for (EmpleadoNoDeportivo emp : todos) {
			if (emp.getPosicion() != Posicion.EMPLEADO_DE_TIENDA) {
				continue;
			}
			if (emp.getDni().equalsIgnoreCase(dniExcluido)) {
				continue;
			}
			if (jdbc.tieneVacacionEnFecha(emp.getDni(), fechaStr)
					|| jdbc.tieneAsuntoPropioEnFecha(emp.getDni(), fechaStr)) {
				continue;
			}
			List<LocalDateTime[]> turnosEmp = obtenerTurnosEfectivosEnFecha(fecha, fechaStr, diaSemana, emp.getDni());
			if (!turnosEmp.isEmpty()) {
				turnosOtrosVendedores.add(turnosEmp);
			}
		}

		for (FranjaTienda franja : franjas) {
			LocalDateTime inicioFranja = franja.getInicio();
			LocalDateTime finFranja = franja.getFin();

			// Solo comprobar las franjas en las que el empleado excluido trabajaba realmente
			if (!solapaConAlgunTurno(turnosExcluido, inicioFranja, finFranja)) {
				continue;
			}

			int minVendedores = calcularMinimoVendedoresEnFranja(inicioFranja, finFranja, turnosOtrosVendedores);
			if (minVendedores < HorarioTienda.MIN_VENDEDORES) {
				conflictos.add(new ElementoInvalidadoAsuntoPropio(
						0,
						dniExcluido,
						fechaStr,
						"Conflicto",
						"Menos de " + HorarioTienda.MIN_VENDEDORES + " vendedores en tienda ("
								+ inicioFranja.toLocalTime() + " - " + franja.getHoraFinTexto()
								+ ", quedarían " + minVendedores + ")"));
			}
		}

		return conflictos;
	}

	private List<LocalDateTime[]> obtenerTurnosEfectivosEnFecha(LocalDate fecha, String fechaStr, int diaSemana,
			String dniEmpleado) throws SQLException {
		List<LocalDateTime[]> turnos = new ArrayList<>();
		List<HorarioEspecifico> especificos = jdbc.getHorariosEspecificosFecha(dniEmpleado, fechaStr);
		if (!especificos.isEmpty()) {
			for (HorarioEspecifico he : especificos) {
				turnos.add(new LocalDateTime[] {
						fecha.atTime(LocalTime.parse(he.getHora_inicio())),
						fecha.atTime(LocalTime.parse(he.getHora_fin()))
				});
			}
			return turnos;
		}
		List<HorarioPeriodico> periodicos = jdbc.getHorariosPeriodicosEmpleado(dniEmpleado);
		for (HorarioPeriodico hp : periodicos) {
			if (hp.getDia_semana() == diaSemana) {
				turnos.add(new LocalDateTime[] {
						fecha.atTime(LocalTime.parse(hp.getHora_inicio())),
						fecha.atTime(LocalTime.parse(hp.getHora_fin()))
				});
			}
		}
		return turnos;
	}

	private boolean solapaConAlgunTurno(List<LocalDateTime[]> turnos, LocalDateTime inicioFranja,
			LocalDateTime finFranja) {
		for (LocalDateTime[] t : turnos) {
			if (t[0].isBefore(finFranja) && t[1].isAfter(inicioFranja)) {
				return true;
			}
		}
		return false;
	}

	private int calcularMinimoVendedoresEnFranja(LocalDateTime desde, LocalDateTime hasta,
			List<List<LocalDateTime[]>> turnosPorVendedor) {
		TreeSet<LocalDateTime> cortes = new TreeSet<>();
		cortes.add(desde);
		cortes.add(hasta);
		for (List<LocalDateTime[]> turnos : turnosPorVendedor) {
			for (LocalDateTime[] t : turnos) {
				if (t[0].isAfter(desde) && t[0].isBefore(hasta)) {
					cortes.add(t[0]);
				}
				if (t[1].isAfter(desde) && t[1].isBefore(hasta)) {
					cortes.add(t[1]);
				}
			}
		}
		int minimo = Integer.MAX_VALUE;
		LocalDateTime inicioTramo = null;
		for (LocalDateTime corte : cortes) {
			if (inicioTramo != null) {
				int activos = 0;
				for (List<LocalDateTime[]> turnos : turnosPorVendedor) {
					for (LocalDateTime[] t : turnos) {
						if (!t[0].isAfter(inicioTramo) && !t[1].isBefore(corte)) {
							activos++;
							break;
						}
					}
				}
				minimo = Math.min(minimo, activos);
			}
			inicioTramo = corte;
		}
		return minimo == Integer.MAX_VALUE ? 0 : minimo;
	}

	public List<ElementoInvalidadoAsuntoPropio> obtenerVistaPreviaInvalidados(EmpleadoNoDeportivo empleado,
			List<AsuntoPropioEmpleado> diasSeleccionados) throws SQLException {
		if (empleado == null || empleado.getDni() == null || empleado.getDni().isBlank()) {
			return new ArrayList<>();
		}
		List<ElementoInvalidadoAsuntoPropio> total = new ArrayList<>(
				obtenerElementosInvalidadosConfirmados(empleado.getDni()));
		if (diasSeleccionados != null) {
			for (AsuntoPropioEmpleado ap : diasSeleccionados) {
				total.addAll(obtenerElementosYConflictosEnFecha(empleado, ap.getFecha()));
			}
		}
		Collections.sort(total, new Comparator<ElementoInvalidadoAsuntoPropio>() {
			@Override
			public int compare(ElementoInvalidadoAsuntoPropio e1, ElementoInvalidadoAsuntoPropio e2) {
				int cmp = e1.getFecha().compareTo(e2.getFecha());
				if (cmp != 0) {
					return cmp;
				}
				return e1.getTipo().compareTo(e2.getTipo());
			}
		});
		return total;
	}

	/**
	 * Valida y construye un día de asuntos propios individual comprobando:
	 * - Fecha futura y con turnos o tareas asignados.
	 * - No repetida ni coincidente con vacaciones confirmadas.
	 * - No consecutiva con ningún día de asuntos propios confirmado o en selección.
	 * - No supera el límite anual de 5 días.
	 */
	public AsuntoPropioEmpleado validarYCrearDiaAsuntoPropio(String dniEmpleado, String fechaStr,
			List<AsuntoPropioEmpleado> seleccionActual) throws SQLException {
		if (dniEmpleado == null || dniEmpleado.isBlank()) {
			throw new ApplicationException("Debe identificar un empleado no deportivo.");
		}
		if (fechaStr == null || fechaStr.isBlank() || "Ninguno".equals(fechaStr)) {
			throw new ApplicationException("Debe seleccionar una fecha en el calendario.");
		}

		LocalDate fecha = LocalDate.parse(fechaStr);
		if (fecha.isBefore(LocalDate.now())) {
			throw new ApplicationException("No se pueden seleccionar días de asuntos propios anteriores al día actual.");
		}

		List<AsuntoPropioEmpleado> confirmados = obtenerAsuntosPropiosConfirmados(dniEmpleado);
		List<VacacionEmpleado> vacacionesConfirmadas = obtenerVacacionesConfirmadas(dniEmpleado);

		Set<LocalDate> fechasAsuntosPropios = new HashSet<>();
		for (AsuntoPropioEmpleado ap : confirmados) {
			LocalDate f = LocalDate.parse(ap.getFecha());
			if (f.equals(fecha)) {
				throw new ApplicationException("El día " + fechaStr + " ya está confirmado como asunto propio.");
			}
			fechasAsuntosPropios.add(f);
		}

		for (VacacionEmpleado v : vacacionesConfirmadas) {
			if (fechaStr.equals(v.getFecha())) {
				throw new ApplicationException("El día " + fechaStr + " ya está confirmado como día de vacaciones.");
			}
		}

		if (seleccionActual != null) {
			for (AsuntoPropioEmpleado ap : seleccionActual) {
				LocalDate f = LocalDate.parse(ap.getFecha());
				if (f.equals(fecha)) {
					throw new ApplicationException("El día " + fechaStr + " ya se encuentra en 'Días seleccionados'.");
				}
				fechasAsuntosPropios.add(f);
			}
		}

		if (esConsecutivoConAlguno(fecha, fechasAsuntosPropios)) {
			throw new ApplicationException(
					"Los días de asuntos propios no pueden ser consecutivos: el día " + fechaStr
							+ " es adyacente a otro día de asuntos propios.");
		}

		List<HorarioPeriodico> periodicos = obtenerHorariosPeriodicos(dniEmpleado);
		List<HorarioEspecifico> especificos = obtenerHorariosEspecificos(dniEmpleado);
		List<TareaMantenimiento> tareas = obtenerTareasEmpleado(dniEmpleado);
		if (!tieneTurnosOTareasEnFecha(fecha, periodicos, especificos, tareas)) {
			throw new ApplicationException(
					"El día " + fechaStr + " no está disponible porque el empleado no tiene turnos ni tareas asignados.");
		}

		int anio = fecha.getYear();
		int confirmadosAnio = contarAsuntosPropiosEnAnio(confirmados, anio);
		int seleccionadosAnio = contarAsuntosPropiosEnAnio(seleccionActual, anio);
		int disponiblesRestantes = MAX_DIAS_ASUNTOS_PROPIOS - confirmadosAnio - seleccionadosAnio;
		if (disponiblesRestantes <= 0) {
			throw new ApplicationException("No se puede añadir el día " + fechaStr + ": ya ha alcanzado el máximo anual de "
					+ MAX_DIAS_ASUNTOS_PROPIOS + " días de asuntos propios en " + anio + ".");
		}

		return new AsuntoPropioEmpleado(
				0,
				dniEmpleado,
				fechaStr,
				obtenerNombreDia(fecha.getDayOfWeek().getValue()),
				"En selección");
	}

	/**
	 * Confirma los días de asuntos propios seleccionados, invalida los turnos y tareas afectados
	 * y notifica al gerente si se producen invalidaciones o conflictos (salvo si el propio empleado
	 * es el gerente).
	 */
	public void confirmarAsuntosPropios(EmpleadoNoDeportivo empleado, List<AsuntoPropioEmpleado> diasSeleccionados)
			throws SQLException {
		if (empleado == null || empleado.getDni() == null || empleado.getDni().isBlank()) {
			throw new ApplicationException("Debe identificar un empleado no deportivo.");
		}
		if (diasSeleccionados == null || diasSeleccionados.isEmpty()) {
			throw new ApplicationException("Debe añadir al menos un día a 'Días seleccionados' antes de confirmar.");
		}

		String dni = empleado.getDni();
		List<AsuntoPropioEmpleado> confirmados = obtenerAsuntosPropiosConfirmados(dni);

		Map<Integer, Integer> diasPorAnio = new HashMap<>();
		Set<LocalDate> conjuntoFechas = new HashSet<>();
		for (AsuntoPropioEmpleado ap : confirmados) {
			conjuntoFechas.add(LocalDate.parse(ap.getFecha()));
		}

		for (AsuntoPropioEmpleado ap : diasSeleccionados) {
			LocalDate f = LocalDate.parse(ap.getFecha());
			if (esConsecutivoConAlguno(f, conjuntoFechas)) {
				throw new ApplicationException(
						"Los días de asuntos propios no pueden ser consecutivos (conflicto en " + ap.getFecha() + ").");
			}
			conjuntoFechas.add(f);
			int anio = f.getYear();
			diasPorAnio.put(anio, diasPorAnio.getOrDefault(anio, 0) + 1);
		}

		for (Map.Entry<Integer, Integer> entry : diasPorAnio.entrySet()) {
			int anio = entry.getKey();
			int cantidadAnio = entry.getValue();
			int disponiblesAnio = MAX_DIAS_ASUNTOS_PROPIOS - contarAsuntosPropiosEnAnio(confirmados, anio);
			if (cantidadAnio > disponiblesAnio) {
				throw new ApplicationException("El número de días de asuntos propios seleccionados en " + anio + " ("
						+ cantidadAnio + ") supera los días disponibles para ese año ("
						+ Math.max(0, disponiblesAnio) + ").");
			}
		}

		List<ElementoInvalidadoAsuntoPropio> invalidadosNuevos = new ArrayList<>();
		for (AsuntoPropioEmpleado ap : diasSeleccionados) {
			invalidadosNuevos.addAll(obtenerElementosYConflictosEnFecha(empleado, ap.getFecha()));
		}

		String nombreCompleto = empleado.getNombre() + " " + empleado.getApellido();
		AlertaGerente alerta = null;
		if (!invalidadosNuevos.isEmpty() && empleado.getPosicion() != Posicion.GERENTE) {
			StringBuilder sb = new StringBuilder();
			sb.append("El empleado ").append(nombreCompleto).append(" (").append(dni)
					.append(") ha confirmado ").append(diasSeleccionados.size())
					.append(" día(s) de asuntos propios, produciéndose las siguientes invalidaciones/conflictos:\n");
			for (ElementoInvalidadoAsuntoPropio inv : invalidadosNuevos) {
				sb.append(" • ").append(inv.getFecha()).append(" | ").append(inv.getTipo())
						.append(": ").append(inv.getDetalle()).append("\n");
			}
			String ahora = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm"));
			alerta = new AlertaGerente(0, dni, nombreCompleto, ahora, sb.toString().trim(), false);
		}

		jdbc.confirmarAsuntosPropiosEmpleado(dni, diasSeleccionados, invalidadosNuevos, alerta);
	}

	public String obtenerNombreDia(int diaSemana) {
		String[] dias = { "", "Lunes", "Martes", "Miércoles", "Jueves", "Viernes", "Sábado", "Domingo" };
		if (diaSemana >= 1 && diaSemana <= 7) {
			return dias[diaSemana];
		}
		return "Desconocido";
	}
}
