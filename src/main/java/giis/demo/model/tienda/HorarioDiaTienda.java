package giis.demo.model.tienda;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/**
 * Horario de apertura de un dia de la semana a partir de una fecha. Vale hasta que haya otro del mismo dia de la
 * semana con una fecha posterior.
 */
public class HorarioDiaTienda {

    private static final String[] NOMBRES_DIA = { "", "Lunes", "Martes", "Miércoles", "Jueves", "Viernes", "Sábado",
            "Domingo" };

    private final int diaSemana;
    private final LocalDate fechaDesde;
    private final List<FranjaApertura> franjas;

    /**
     * @param diaSemana 1 = lunes ... 7 = domingo
     */
    public HorarioDiaTienda(int diaSemana, LocalDate fechaDesde, List<FranjaApertura> franjas) {
        this.diaSemana = diaSemana;
        this.fechaDesde = fechaDesde;
        List<FranjaApertura> ordenadas = new ArrayList<>(franjas);
        Collections.sort(ordenadas);
        this.franjas = List.copyOf(ordenadas);
    }

    public int getDiaSemana() {
        return diaSemana;
    }

    public LocalDate getFechaDesde() {
        return fechaDesde;
    }

    /**
     * Franjas ordenadas por hora de inicio
     */
    public List<FranjaApertura> getFranjas() {
        return franjas;
    }

    public boolean isCerrado() {
        return franjas.isEmpty();
    }

    /**
     * Si tiene exactamente esas franjas, en cualquier orden
     */
    public boolean tieneFranjas(List<FranjaApertura> otras) {
        List<FranjaApertura> ordenadas = new ArrayList<>(otras);
        Collections.sort(ordenadas);
        return franjas.equals(ordenadas);
    }

    public String getDescripcion() {
        return descripcion(franjas);
    }

    public static String descripcion(List<FranjaApertura> franjas) {
        if (franjas.isEmpty()) {
            return "Cerrado";
        }
        StringBuilder sb = new StringBuilder();
        for (FranjaApertura franja : franjas) {
            if (sb.length() > 0) {
                sb.append(", ");
            }
            sb.append(franja);
        }
        return sb.toString();
    }

    /**
     * @param diaSemana 1 = lunes ... 7 = domingo
     */
    public static String nombreDia(int diaSemana) {
        return NOMBRES_DIA[diaSemana];
    }
}