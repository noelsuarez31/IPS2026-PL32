package giis.demo.model.tienda;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.time.format.TextStyle;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/**
 * Horario de apertura de la tienda, con todos los horarios por dia de la semana guardados en la BBDD. Es horario
 * teorico: la tienda puede vender fuera de el, pero dentro de este se exige un minimo de vendedores.
 */
public final class HorarioTienda {

    public static final int MIN_VENDEDORES = 2;

    /**
     * Dias que se miran hacia delante buscando la siguiente apertura. Un cambio se aplica como mucho a los 7 dias, asi
     * que con 14 basta para encontrarla si la tienda abre algun dia.
     */
    private static final int DIAS_BUSQUEDA_APERTURA = 14;
    private static final DateTimeFormatter FORMATO_HORA = DateTimeFormatter.ofPattern("HH:mm");
    private static final Locale ESPANOL = Locale.forLanguageTag("es-ES");

    private final List<HorarioDiaTienda> horarios;

    public HorarioTienda(List<HorarioDiaTienda> horarios) {
        this.horarios = List.copyOf(horarios);
    }

    /**
     * Horario de ese dia de la semana que vale en la fecha: el de fecha desde mas reciente que no sea posterior a ella.
     * Null si no hay ninguno
     */
    public HorarioDiaTienda vigente(int diaSemana, LocalDate fecha) {
        HorarioDiaTienda vigente = null;
        for (HorarioDiaTienda h : horarios) {
            if (h.getDiaSemana() == diaSemana && !h.getFechaDesde().isAfter(fecha)
                    && (vigente == null || h.getFechaDesde().isAfter(vigente.getFechaDesde()))) {
                vigente = h;
            }
        }
        return vigente;
    }

    /**
     * Cambio guardado para ese dia de la semana que todavia no se aplica en la fecha hoy, o null si no hay
     */
    public HorarioDiaTienda pendiente(int diaSemana, LocalDate hoy) {
        HorarioDiaTienda pendiente = null;
        for (HorarioDiaTienda h : horarios) {
            if (h.getDiaSemana() == diaSemana && h.getFechaDesde().isAfter(hoy)
                    && (pendiente == null || h.getFechaDesde().isAfter(pendiente.getFechaDesde()))) {
                pendiente = h;
            }
        }
        return pendiente;
    }

    public boolean abre(LocalDate dia) {
        return !franjasDe(dia).isEmpty();
    }

    /**
     * Franjas de apertura del dia, en orden; ninguna si ese dia esta cerrada
     */
    public List<FranjaTienda> franjasDe(LocalDate dia) {
        List<FranjaTienda> franjas = new ArrayList<>();
        HorarioDiaTienda horario = vigente(dia.getDayOfWeek().getValue(), dia);
        if (horario != null) {
            for (FranjaApertura franja : horario.getFranjas()) {
                franjas.add(new FranjaTienda(dia, franja));
            }
        }
        return franjas;
    }

    public String descripcionDe(LocalDate dia) {
        HorarioDiaTienda horario = vigente(dia.getDayOfWeek().getValue(), dia);
        return horario == null ? HorarioDiaTienda.descripcion(List.of()) : horario.getDescripcion();
    }

    /**
     * @return la franja de apertura que contiene el momento, o null si la tienda esta fuera de su horario
     */
    public FranjaTienda franjaEn(LocalDateTime momento) {
        for (FranjaTienda franja : franjasDe(momento.toLocalDate())) {
            if (franja.contiene(momento)) {
                return franja;
            }
        }
        return null;
    }

    public boolean estaAbierta(LocalDateTime momento) {
        return franjaEn(momento) != null;
    }

    /**
     * Inicio de la siguiente franja de apertura a partir del momento, o null si la tienda no abre en los proximos dias
     */
    public LocalDateTime siguienteApertura(LocalDateTime momento) {
        for (int i = 0; i <= DIAS_BUSQUEDA_APERTURA; i++) {
            for (FranjaTienda franja : franjasDe(momento.toLocalDate().plusDays(i))) {
                if (franja.getInicio().isAfter(momento)) {
                    return franja.getInicio();
                }
            }
        }
        return null;
    }

    /**
     * Cuando ocurre un momento visto desde otro
     */
    public static String cuando(LocalDateTime desde, LocalDateTime momento) {
        String hora = " a las " + momento.format(FORMATO_HORA);
        LocalDate dia = momento.toLocalDate();
        if (dia.equals(desde.toLocalDate())) {
            return "hoy" + hora;
        } else if (dia.equals(desde.toLocalDate().plusDays(1))) {
            return "mañana" + hora;
        }
        return "el " + dia.getDayOfWeek().getDisplayName(TextStyle.FULL, ESPANOL) + hora;
    }
}