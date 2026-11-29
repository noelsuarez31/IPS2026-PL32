package giis.demo.model.tienda;

import java.sql.SQLException;
import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.temporal.TemporalAdjusters;
import java.util.List;

import giis.demo.jdbc.JDBC;
import giis.demo.util.ApplicationException;

/**
 * Consulta y modifica el horario de apertura de la tienda. El horario es uno por dia de la semana y dura hasta que se
 * vuelva a cambiar. Un cambio se aplica desde el siguiente dia completo afectado.
 */
public class GestionHorarioApertura {

    private final JDBC jdbc = new JDBC();

    /**
     * Horario completo de la tienda: lo que vale ahora y los cambios pendientes
     */
    public HorarioTienda cargarHorario() throws SQLException {
        return new HorarioTienda(jdbc.getHorariosAperturaTienda());
    }

    /**
     * Primer dia completo al que afecta un cambio de ese dia de la semana hecho hoy: el siguiente con ese dia de la
     * semana, sin contar hoy
     *
     * @param diaSemana 1 = lunes ... 7 = domingo
     */
    public static LocalDate fechaAplicacion(int diaSemana, LocalDate hoy) {
        return hoy.with(TemporalAdjusters.next(DayOfWeek.of(diaSemana)));
    }

    /**
     * Comprueba que la franja nueva no se solapa con ninguna de las que ya tiene el dia. Que acabe despues de empezar y
     * no quede entre dos dias ya lo comprueba FranjaApertura al crearse.
     *
     * @throws ApplicationException si se solapa
     */
    public static void comprobarFranjaNueva(FranjaApertura nueva, List<FranjaApertura> franjasDelDia) {
        for (FranjaApertura existente : franjasDelDia) {
            if (nueva.seSolapaCon(existente)) {
                throw new ApplicationException("La franja " + nueva + " se solapa con la franja " + existente
                        + " que ya tiene ese día.");
            }
        }
    }

    /**
     * Comprueba que ninguna franja del dia se solapa con otra
     *
     * @throws ApplicationException si alguna se solapa
     */
    public static void comprobarFranjas(List<FranjaApertura> franjas) {
        for (int i = 0; i < franjas.size(); i++) {
            comprobarFranjaNueva(franjas.get(i), franjas.subList(i + 1, franjas.size()));
        }
    }

    /**
     * Guarda el nuevo horario de un dia de la semana, que sustituye al cambio pendiente si lo habia. Si es igual que el
     * que ya vale, solo se descarta el cambio pendiente.
     *
     * @param diaSemana 1 = lunes ... 7 = domingo
     * @param franjas   franjas del dia; vacia para dejarlo cerrado
     * @return fecha desde la que se aplica, o null si el horario no cambia
     */
    public LocalDate guardarCambio(int diaSemana, List<FranjaApertura> franjas, LocalDate hoy) throws SQLException {
        comprobarFranjas(franjas);
        HorarioDiaTienda vigente = cargarHorario().vigente(diaSemana, hoy);
        if (vigente != null && vigente.tieneFranjas(franjas)) {
            jdbc.descartarCambioAperturaTienda(diaSemana, hoy);
            return null;
        }
        LocalDate desde = fechaAplicacion(diaSemana, hoy);
        jdbc.guardarCambioAperturaTienda(new HorarioDiaTienda(diaSemana, desde, franjas), hoy);
        return desde;
    }

    /**
     * Borra el cambio pendiente de ese dia de la semana; se queda con el horario que ya vale
     */
    public void descartarCambio(int diaSemana, LocalDate hoy) throws SQLException {
        jdbc.descartarCambioAperturaTienda(diaSemana, hoy);
    }
}