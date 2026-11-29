package giis.demo.jdbc.tienda;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import giis.demo.model.tienda.FranjaApertura;
import giis.demo.model.tienda.HorarioDiaTienda;

public class HorarioAperturaJdbc {

    // todos los horarios con sus franjas; un horario sin franjas (dia cerrado) sale una vez con las horas a null
    private static final String QUERY_GET_HORARIOS = "SELECT h.id_horario, h.dia_semana, h.fecha_desde, f.hora_inicio, f.hora_fin "
            + "FROM HorarioAperturaTienda h LEFT JOIN FranjaAperturaTienda f ON f.id_horario = h.id_horario "
            + "ORDER BY h.id_horario, f.hora_inicio";

    private static final String QUERY_INSERT_HORARIO = "INSERT INTO HorarioAperturaTienda (dia_semana, fecha_desde) VALUES (?, ?)";

    private static final String QUERY_INSERT_FRANJA = "INSERT INTO FranjaAperturaTienda (id_horario, hora_inicio, hora_fin) VALUES (?, ?, ?)";

    // los cambios pendientes de un dia de la semana son los que empiezan despues de hoy
    private static final String QUERY_DELETE_FRANJAS_PENDIENTES = "DELETE FROM FranjaAperturaTienda WHERE id_horario IN "
            + "(SELECT id_horario FROM HorarioAperturaTienda WHERE dia_semana = ? AND fecha_desde > ?)";

    private static final String QUERY_DELETE_HORARIOS_PENDIENTES = "DELETE FROM HorarioAperturaTienda WHERE dia_semana = ? AND fecha_desde > ?";

    /**
     * Devuelve todos los horarios de apertura guardados, con sus franjas
     */
    public static List<HorarioDiaTienda> getHorarios(Connection con) throws SQLException {
        List<HorarioDiaTienda> horarios = new ArrayList<>();
        try (PreparedStatement ps = con.prepareStatement(QUERY_GET_HORARIOS); ResultSet rs = ps.executeQuery()) {
            int idActual = -1;
            int dia = 0;
            LocalDate desde = null;
            List<FranjaApertura> franjas = new ArrayList<>();
            while (rs.next()) {
                int id = rs.getInt("id_horario");
                if (id != idActual) {
                    if (idActual != -1) {
                        horarios.add(new HorarioDiaTienda(dia, desde, franjas));
                    }
                    idActual = id;
                    dia = rs.getInt("dia_semana");
                    desde = LocalDate.parse(rs.getString("fecha_desde"));
                    franjas = new ArrayList<>();
                }
                String inicio = rs.getString("hora_inicio");
                if (inicio != null) {
                    franjas.add(FranjaApertura.de(inicio, rs.getString("hora_fin")));
                }
            }
            if (idActual != -1) {
                horarios.add(new HorarioDiaTienda(dia, desde, franjas));
            }
        }
        return horarios;
    }

    /**
     * Inserta un horario con sus franjas
     */
    public static void insertar(Connection con, HorarioDiaTienda horario) throws SQLException {
        int idHorario;
        try (PreparedStatement ps = con.prepareStatement(QUERY_INSERT_HORARIO, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, horario.getDiaSemana());
            ps.setString(2, horario.getFechaDesde().toString());
            ps.executeUpdate();
            try (ResultSet rs = ps.getGeneratedKeys()) {
                rs.next();
                idHorario = rs.getInt(1);
            }
        }
        try (PreparedStatement ps = con.prepareStatement(QUERY_INSERT_FRANJA)) {
            for (FranjaApertura franja : horario.getFranjas()) {
                ps.setInt(1, idHorario);
                ps.setString(2, franja.getInicioTexto());
                ps.setString(3, franja.getFinTexto());
                ps.executeUpdate();
            }
        }
    }

    /**
     * Borra los cambios de ese dia de la semana que aun no se aplican hoy
     *
     * @return horarios borrados
     */
    public static int borrarPendientes(Connection con, int diaSemana, LocalDate hoy) throws SQLException {
        try (PreparedStatement ps = con.prepareStatement(QUERY_DELETE_FRANJAS_PENDIENTES)) {
            ps.setInt(1, diaSemana);
            ps.setString(2, hoy.toString());
            ps.executeUpdate();
        }
        try (PreparedStatement ps = con.prepareStatement(QUERY_DELETE_HORARIOS_PENDIENTES)) {
            ps.setInt(1, diaSemana);
            ps.setString(2, hoy.toString());
            return ps.executeUpdate();
        }
    }
}