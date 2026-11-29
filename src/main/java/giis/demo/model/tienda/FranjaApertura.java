package giis.demo.model.tienda;

import java.util.Objects;

import giis.demo.util.ApplicationException;

/**
 * Franja de apertura de la tienda dentro de un dia, sin fecha concreta. Una franja nunca pasa al dia siguiente.
 */
public class FranjaApertura implements Comparable<FranjaApertura> {

    public static final int MINUTOS_DIA = 24 * 60;

    private final int inicio;
    private final int fin;

    /**
     * @param inicio minutos desde las 00:00
     * @param fin    minutos desde las 00:00; como mucho 1440 (las 24:00)
     * @throws ApplicationException si el fin no es posterior al inicio o la franja se sale del dia
     */
    public FranjaApertura(int inicio, int fin) {
        if (inicio < 0 || fin > MINUTOS_DIA) {
            throw new ApplicationException("Una franja no puede quedar entre dos días: debe estar entre las 00:00 y "
                    + "las 24:00.");
        }
        if (fin <= inicio) {
            throw new ApplicationException("La hora de fin (" + texto(fin) + ") debe ser posterior a la de inicio ("
                    + texto(inicio) + "). Una franja no puede quedar entre dos días.");
        }
        this.inicio = inicio;
        this.fin = fin;
    }

    public static FranjaApertura de(int horaInicio, int minutoInicio, int horaFin, int minutoFin) {
        return new FranjaApertura(horaInicio * 60 + minutoInicio, horaFin * 60 + minutoFin);
    }

    /**
     * @param inicio hora en formato "HH:mm"
     * @param fin    hora en formato "HH:mm"; puede ser "24:00"
     */
    public static FranjaApertura de(String inicio, String fin) {
        return new FranjaApertura(minutos(inicio), minutos(fin));
    }

    private static int minutos(String hora) {
        String[] partes = hora.trim().split(":");
        return Integer.parseInt(partes[0]) * 60 + Integer.parseInt(partes[1]);
    }

    public static String texto(int minutos) {
        return String.format("%02d:%02d", minutos / 60, minutos % 60);
    }

    public int getInicio() {
        return inicio;
    }

    public int getFin() {
        return fin;
    }

    public String getInicioTexto() {
        return texto(inicio);
    }

    public String getFinTexto() {
        return texto(fin);
    }

    /**
     * Dos franjas que solo se tocan (una acaba a la hora que empieza la otra) no se solapan
     */
    public boolean seSolapaCon(FranjaApertura otra) {
        return inicio < otra.fin && otra.inicio < fin;
    }

    @Override
    public int compareTo(FranjaApertura otra) {
        return Integer.compare(inicio, otra.inicio);
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof FranjaApertura)) {
            return false;
        }
        FranjaApertura otra = (FranjaApertura) o;
        return inicio == otra.inicio && fin == otra.fin;
    }

    @Override
    public int hashCode() {
        return Objects.hash(inicio, fin);
    }

    @Override
    public String toString() {
        return getInicioTexto() + " – " + getFinTexto();
    }
}