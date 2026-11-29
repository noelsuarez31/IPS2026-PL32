package giis.demo.model.horarios;

import java.util.ArrayList;
import java.util.List;
import java.util.TreeSet;

import giis.demo.model.empleado.EmpleadoNoDeportivo;
import giis.demo.model.empleado.Posicion;

/**
 * Filtro de empleados no deportivos por cargo para asignar horarios.
 */
public final class FiltroCargo {

    public static final String TODOS = "Todos";

    private FiltroCargo() {
    }

    /**
     * @param cargo Cargo por el que filtrar; si es null se devuelven todos
     */
    public static List<EmpleadoNoDeportivo> filtrar(List<EmpleadoNoDeportivo> empleados, Posicion cargo) {
        if (cargo == null) {
            return empleados;
        }
        List<EmpleadoNoDeportivo> filtrados = new ArrayList<>();
        for (EmpleadoNoDeportivo emp : empleados) {
            if (emp.getPosicion() == cargo) {
                filtrados.add(emp);
            }
        }
        return filtrados;
    }

    /**
     * Cargos que tienen los empleados, sin repetir y en el orden del enumerado
     */
    public static List<Posicion> cargosDe(List<EmpleadoNoDeportivo> empleados) {
        TreeSet<Posicion> cargos = new TreeSet<>();
        for (EmpleadoNoDeportivo emp : empleados) {
            cargos.add(emp.getPosicion());
        }
        return new ArrayList<>(cargos);
    }

    /**
     * EMPLEADO_DE_TIENDA -> "Empleado de tienda"
     */
    public static String texto(Posicion cargo) {
        String texto = cargo.name().replace('_', ' ').toLowerCase();
        return Character.toUpperCase(texto.charAt(0)) + texto.substring(1);
    }
}