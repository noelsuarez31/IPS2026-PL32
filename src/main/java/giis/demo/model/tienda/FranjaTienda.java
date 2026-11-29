package giis.demo.model.tienda;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.time.format.TextStyle;
import java.util.Locale;

/**
 * Una franja de apertura de la tienda en un dia concreto
 */
public class FranjaTienda {
    private static final DateTimeFormatter FORMATO_DIA = DateTimeFormatter.ofPattern("dd/MM");
    private static final Locale ESPANOL = Locale.forLanguageTag("es-ES");

    private final LocalDate dia;
    private final FranjaApertura franja;

    public FranjaTienda(LocalDate dia, FranjaApertura franja) {
        this.dia = dia;
        this.franja = franja;
    }

    public LocalDate getDia() {
        return dia;
    }

    public LocalDateTime getInicio() {
        return dia.atStartOfDay().plusMinutes(franja.getInicio());
    }

    /**
     * Si la franja acaba a las 24:00, el fin es las 00:00 del dia siguiente
     */
    public LocalDateTime getFin() {
        return dia.atStartOfDay().plusMinutes(franja.getFin());
    }

    public String getHoraFinTexto() {
        return franja.getFinTexto();
    }

    /**
     * El inicio cuenta como dentro y el fin como fuera:
     */
    public boolean contiene(LocalDateTime momento) {
        return !momento.isBefore(getInicio()) && momento.isBefore(getFin());
    }

    public String getNombreDia() {
        String nombre = dia.getDayOfWeek().getDisplayName(TextStyle.FULL, ESPANOL);
        return Character.toUpperCase(nombre.charAt(0)) + nombre.substring(1) + " " + dia.format(FORMATO_DIA);
    }

    public String getHoras() {
        return franja.toString();
    }

    @Override
    public String toString() {
        return getNombreDia() + ", " + getHoras();
    }
}