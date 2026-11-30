package giis.demo.jdbc.asuntospropios;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import giis.demo.model.asuntospropios.AsuntoPropioEmpleado;
import giis.demo.model.asuntospropios.ElementoInvalidadoAsuntoPropio;
import giis.demo.model.vacaciones.AlertaGerente;

public class AsuntosPropiosJdbc {

	private static final String QUERY_GET_ASUNTOS_PROPIOS_EMPLEADO =
			"SELECT id_asunto_propio, dni_empleado, fecha, dia_semana, estado "
			+ "FROM AsuntoPropioEmpleado WHERE dni_empleado = ? ORDER BY fecha";

	private static final String QUERY_TIENE_ASUNTO_PROPIO_FECHA =
			"SELECT COUNT(*) FROM AsuntoPropioEmpleado WHERE dni_empleado = ? AND fecha = ?";

	private static final String QUERY_GET_INVALIDADOS_EMPLEADO =
			"SELECT id_invalidado, dni_empleado, fecha, tipo, detalle "
			+ "FROM ElementoInvalidadoAsuntoPropio WHERE dni_empleado = ? ORDER BY fecha, id_invalidado";

	private static final String QUERY_INSERT_ASUNTO_PROPIO =
			"INSERT INTO AsuntoPropioEmpleado (dni_empleado, fecha, dia_semana, estado) VALUES (?, ?, ?, ?)";

	private static final String QUERY_INSERT_INVALIDADO =
			"INSERT INTO ElementoInvalidadoAsuntoPropio (dni_empleado, fecha, tipo, detalle) VALUES (?, ?, ?, ?)";

	private static final String QUERY_DELETE_HORARIO_ESPECIFICO_FECHA =
			"DELETE FROM HorarioEspecifico WHERE dni_empleado = ? AND fecha = ?";

	private static final String QUERY_DELETE_TAREA_JARDINERO_FECHA =
			"DELETE FROM TareaMantenimientoJardinero WHERE dni_jardinero = ? "
			+ "AND id_tarea IN (SELECT id_tarea FROM TareaMantenimiento WHERE fecha = ?)";

	private static final String QUERY_DELETE_TAREAS_SIN_JARDINERO_FECHA =
			"DELETE FROM TareaMantenimiento WHERE fecha = ? "
			+ "AND id_tarea NOT IN (SELECT id_tarea FROM TareaMantenimientoJardinero)";

	private static final String QUERY_INSERT_ALERTA_GERENTE =
			"INSERT INTO AlertaGerente (dni_empleado, nombre_empleado, fecha_creacion, mensaje, leida) "
			+ "VALUES (?, ?, ?, ?, 0)";

	public static List<AsuntoPropioEmpleado> getAsuntosPropiosEmpleado(Connection con, String dniEmpleado)
			throws SQLException {
		List<AsuntoPropioEmpleado> lista = new ArrayList<>();
		try (PreparedStatement ps = con.prepareStatement(QUERY_GET_ASUNTOS_PROPIOS_EMPLEADO)) {
			ps.setString(1, dniEmpleado);
			try (ResultSet rs = ps.executeQuery()) {
				while (rs.next()) {
					lista.add(new AsuntoPropioEmpleado(
							rs.getInt("id_asunto_propio"),
							rs.getString("dni_empleado"),
							rs.getString("fecha"),
							rs.getString("dia_semana"),
							rs.getString("estado")));
				}
			}
		}
		return lista;
	}

	public static boolean tieneAsuntoPropioEnFecha(Connection con, String dniEmpleado, String fecha)
			throws SQLException {
		try (PreparedStatement ps = con.prepareStatement(QUERY_TIENE_ASUNTO_PROPIO_FECHA)) {
			ps.setString(1, dniEmpleado);
			ps.setString(2, fecha);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					return rs.getInt(1) > 0;
				}
			}
		}
		return false;
	}

	public static List<ElementoInvalidadoAsuntoPropio> getElementosInvalidadosEmpleado(Connection con,
			String dniEmpleado) throws SQLException {
		List<ElementoInvalidadoAsuntoPropio> lista = new ArrayList<>();
		try (PreparedStatement ps = con.prepareStatement(QUERY_GET_INVALIDADOS_EMPLEADO)) {
			ps.setString(1, dniEmpleado);
			try (ResultSet rs = ps.executeQuery()) {
				while (rs.next()) {
					lista.add(new ElementoInvalidadoAsuntoPropio(
							rs.getInt("id_invalidado"),
							rs.getString("dni_empleado"),
							rs.getString("fecha"),
							rs.getString("tipo"),
							rs.getString("detalle")));
				}
			}
		}
		return lista;
	}

	public static void confirmarAsuntosPropios(Connection con, String dniEmpleado,
			List<AsuntoPropioEmpleado> asuntosPropios, List<ElementoInvalidadoAsuntoPropio> invalidados,
			AlertaGerente alerta) throws SQLException {
		boolean autoCommitOriginal = con.getAutoCommit();
		try {
			con.setAutoCommit(false);

			try (PreparedStatement psAsunto = con.prepareStatement(QUERY_INSERT_ASUNTO_PROPIO)) {
				for (AsuntoPropioEmpleado ap : asuntosPropios) {
					psAsunto.setString(1, dniEmpleado);
					psAsunto.setString(2, ap.getFecha());
					psAsunto.setString(3, ap.getDiaSemana());
					psAsunto.setString(4, "Confirmado");
					psAsunto.addBatch();
				}
				psAsunto.executeBatch();
			}

			if (invalidados != null && !invalidados.isEmpty()) {
				try (PreparedStatement psInv = con.prepareStatement(QUERY_INSERT_INVALIDADO)) {
					for (ElementoInvalidadoAsuntoPropio inv : invalidados) {
						psInv.setString(1, dniEmpleado);
						psInv.setString(2, inv.getFecha());
						psInv.setString(3, inv.getTipo());
						psInv.setString(4, inv.getDetalle());
						psInv.addBatch();
					}
					psInv.executeBatch();
				}
			}

			try (PreparedStatement psDelHe = con.prepareStatement(QUERY_DELETE_HORARIO_ESPECIFICO_FECHA);
					PreparedStatement psDelTmj = con.prepareStatement(QUERY_DELETE_TAREA_JARDINERO_FECHA);
					PreparedStatement psDelTm = con.prepareStatement(QUERY_DELETE_TAREAS_SIN_JARDINERO_FECHA)) {
				for (AsuntoPropioEmpleado ap : asuntosPropios) {
					psDelHe.setString(1, dniEmpleado);
					psDelHe.setString(2, ap.getFecha());
					psDelHe.executeUpdate();

					psDelTmj.setString(1, dniEmpleado);
					psDelTmj.setString(2, ap.getFecha());
					psDelTmj.executeUpdate();

					psDelTm.setString(1, ap.getFecha());
					psDelTm.executeUpdate();
				}
			}

			if (alerta != null) {
				try (PreparedStatement psAlerta = con.prepareStatement(QUERY_INSERT_ALERTA_GERENTE)) {
					psAlerta.setString(1, alerta.getDniEmpleado());
					psAlerta.setString(2, alerta.getNombreEmpleado());
					psAlerta.setString(3, alerta.getFechaCreacion());
					psAlerta.setString(4, alerta.getMensaje());
					psAlerta.executeUpdate();
				}
			}

			con.commit();
		} catch (SQLException e) {
			con.rollback();
			throw e;
		} finally {
			con.setAutoCommit(autoCommitOriginal);
		}
	}
}
