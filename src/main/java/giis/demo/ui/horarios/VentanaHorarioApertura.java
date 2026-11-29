package giis.demo.ui.horarios;

import java.awt.BorderLayout;
import java.awt.Color;
import java.awt.Dimension;
import java.awt.FlowLayout;
import java.awt.Font;
import java.awt.GridLayout;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

import javax.swing.BorderFactory;
import javax.swing.Box;
import javax.swing.BoxLayout;
import javax.swing.JButton;
import javax.swing.JFrame;
import javax.swing.JLabel;
import javax.swing.JOptionPane;
import javax.swing.JPanel;
import javax.swing.JScrollPane;
import javax.swing.JSpinner;
import javax.swing.JTable;
import javax.swing.ListSelectionModel;
import javax.swing.SpinnerNumberModel;
import javax.swing.border.EmptyBorder;
import javax.swing.border.TitledBorder;
import javax.swing.table.DefaultTableModel;

import giis.demo.model.tienda.FranjaApertura;
import giis.demo.model.tienda.GestionHorarioApertura;
import giis.demo.model.tienda.HorarioDiaTienda;
import giis.demo.model.tienda.HorarioTienda;
import giis.demo.ui.login.VentanaPrincipal;
import giis.demo.util.ApplicationException;
import giis.demo.util.SwingUtil;
import giis.demo.util.UnexpectedException;

/**
 * El gerente consulta y cambia el horario de apertura de la tienda, que es uno por dia de la semana. Los cambios se
 * aplican desde el siguiente dia completo afectado.
 */
public class VentanaHorarioApertura extends JFrame {

    private static final long serialVersionUID = 1L;
    private static final Locale ESPANOL = Locale.forLanguageTag("es-ES");
    private static final DateTimeFormatter FORMATO_FECHA = DateTimeFormatter.ofPattern("dd/MM/yyyy");
    private static final DateTimeFormatter FORMATO_HOY = DateTimeFormatter.ofPattern("EEEE dd/MM/yyyy", ESPANOL);
    private static final Color COLOR_AVISO = new Color(176, 90, 0);

    private final GestionHorarioApertura gestion;
    private final LocalDate hoy;
    private HorarioTienda horario;

    // franjas del dia seleccionado mientras se editan, todavia sin guardar
    private final List<FranjaApertura> franjasEdicion = new ArrayList<>();
    private int diaSeleccionado = -1;

    private DefaultTableModel modeloSemana;
    private DefaultTableModel modeloFranjas;
    private JTable tablaSemana;
    private JTable tablaFranjas;
    private JSpinner spHoraInicio;
    private JSpinner spMinInicio;
    private JSpinner spHoraFin;
    private JSpinner spMinFin;
    private JButton btnAnadirFranja;
    private JButton btnQuitarFranja;
    private JButton btnDejarCerrado;
    private JButton btnGuardar;
    private JButton btnDescartar;
    private JButton btnAtras;
    private JLabel lblAplicacion;
    private TitledBorder bordeEdicion;

    public VentanaHorarioApertura(VentanaPrincipal vp) {
        this.gestion = vp.getGestionHorarioApertura();
        this.hoy = LocalDate.now();

        setTitle("Horario de apertura de la tienda");
        setDefaultCloseOperation(JFrame.DISPOSE_ON_CLOSE);
        setBounds(100, 100, 780, 560);
        setMinimumSize(new Dimension(720, 520));

        JPanel contentPane = new JPanel(new BorderLayout(10, 10));
        contentPane.setBorder(new EmptyBorder(10, 15, 10, 15));
        setContentPane(contentPane);

        contentPane.add(crearPanelNorte(), BorderLayout.NORTH);
        contentPane.add(crearPanelCentro(), BorderLayout.CENTER);
        contentPane.add(crearPanelSur(), BorderLayout.SOUTH);

        setLocationRelativeTo(null);
        inicializarEventos();
        cargarSemana();
        getTablaSemana().setRowSelectionInterval(0, 0);
    }

    // paneles

    private JPanel crearPanelNorte() {
        JPanel panel = new JPanel(new GridLayout(2, 1, 0, 2));
        JLabel titulo = new JLabel("Horario de apertura de la tienda");
        titulo.setFont(new Font("Tahoma", Font.BOLD, 16));
        JLabel info = new JLabel("Hoy: " + hoy.format(FORMATO_HOY)
                + ".   Los cambios se aplican desde el siguiente día completo afectado.");
        panel.add(titulo);
        panel.add(info);
        return panel;
    }

    private JPanel crearPanelCentro() {
        JPanel panel = new JPanel(new BorderLayout(0, 10));

        JPanel panelSemana = new JPanel(new BorderLayout(0, 5));
        JLabel lblSemana = new JLabel("Horario semanal:");
        lblSemana.setFont(new Font("Tahoma", Font.BOLD, 12));
        panelSemana.add(lblSemana, BorderLayout.NORTH);
        JScrollPane spSemana = new JScrollPane(getTablaSemana());
        spSemana.setPreferredSize(new Dimension(700, 7 * 24 + 30));
        panelSemana.add(spSemana, BorderLayout.CENTER);
        panel.add(panelSemana, BorderLayout.NORTH);

        panel.add(crearPanelEdicion(), BorderLayout.CENTER);
        return panel;
    }

    private JPanel crearPanelEdicion() {
        JPanel panel = new JPanel(new BorderLayout(10, 5));
        bordeEdicion = BorderFactory.createTitledBorder("Editar franjas");
        bordeEdicion.setTitleFont(new Font("Tahoma", Font.BOLD, 12));
        panel.setBorder(BorderFactory.createCompoundBorder(bordeEdicion, new EmptyBorder(5, 8, 5, 8)));

        JScrollPane spFranjas = new JScrollPane(getTablaFranjas());
        spFranjas.setPreferredSize(new Dimension(220, 110));
        panel.add(spFranjas, BorderLayout.WEST);

        JPanel controles = new JPanel();
        controles.setLayout(new BoxLayout(controles, BoxLayout.Y_AXIS));

        JPanel filaHoras = new JPanel(new FlowLayout(FlowLayout.LEFT, 6, 2));
        filaHoras.add(new JLabel("Inicio:"));
        filaHoras.add(getSpHoraInicio());
        filaHoras.add(new JLabel(":"));
        filaHoras.add(getSpMinInicio());
        filaHoras.add(Box.createHorizontalStrut(12));
        filaHoras.add(new JLabel("Fin:"));
        filaHoras.add(getSpHoraFin());
        filaHoras.add(new JLabel(":"));
        filaHoras.add(getSpMinFin());

        JPanel filaBotones = new JPanel(new FlowLayout(FlowLayout.LEFT, 6, 2));
        filaBotones.add(getBtnAnadirFranja());
        filaBotones.add(getBtnQuitarFranja());
        filaBotones.add(getBtnDejarCerrado());

        JPanel filaAviso = new JPanel(new FlowLayout(FlowLayout.LEFT, 6, 6));
        filaAviso.add(getLblAplicacion());

        controles.add(filaHoras);
        controles.add(filaBotones);
        controles.add(filaAviso);
        panel.add(controles, BorderLayout.CENTER);
        return panel;
    }

    private JPanel crearPanelSur() {
        JPanel panel = new JPanel(new BorderLayout());
        JPanel izquierda = new JPanel(new FlowLayout(FlowLayout.LEFT, 10, 5));
        izquierda.add(getBtnDescartar());
        JPanel derecha = new JPanel(new FlowLayout(FlowLayout.RIGHT, 10, 5));
        derecha.add(getBtnAtras());
        derecha.add(getBtnGuardar());
        panel.add(izquierda, BorderLayout.WEST);
        panel.add(derecha, BorderLayout.EAST);
        return panel;
    }

    // eventos y logica de la vista

    private void inicializarEventos() {
        getTablaSemana().getSelectionModel().addListSelectionListener(e -> {
            if (!e.getValueIsAdjusting() && getTablaSemana().getSelectedRow() != -1) {
                seleccionarDia(getTablaSemana().getSelectedRow() + 1);
            }
        });
        getBtnAnadirFranja().addActionListener(e -> SwingUtil.exceptionWrapper(this::anadirFranja));
        getBtnQuitarFranja().addActionListener(e -> SwingUtil.exceptionWrapper(this::quitarFranja));
        getBtnDejarCerrado().addActionListener(e -> {
            franjasEdicion.clear();
            mostrarFranjasEdicion();
        });
        getBtnGuardar().addActionListener(e -> SwingUtil.exceptionWrapper(this::guardar));
        getBtnDescartar().addActionListener(e -> SwingUtil.exceptionWrapper(this::descartar));
        getBtnAtras().addActionListener(e -> dispose());
    }

    /**
     * Recarga el horario de la BBDD y rellena la tabla de los 7 dias
     */
    private void cargarSemana() {
        try {
            horario = gestion.cargarHorario();
        } catch (SQLException ex) {
            throw new UnexpectedException(ex);
        }
        modeloSemana.setRowCount(0);
        for (int dia = 1; dia <= 7; dia++) {
            HorarioDiaTienda vigente = horario.vigente(dia, hoy);
            HorarioDiaTienda pendiente = horario.pendiente(dia, hoy);
            modeloSemana.addRow(new Object[] { HorarioDiaTienda.nombreDia(dia),
                    vigente == null ? "Cerrado" : vigente.getDescripcion(),
                    pendiente == null ? "" : pendiente.getDescripcion(),
                    pendiente == null ? "" : textoFecha(pendiente.getFechaDesde()) });
        }
    }

    /**
     * Carga en la edicion las franjas del dia: las del cambio pendiente si lo hay, y si no las que valen ahora
     */
    private void seleccionarDia(int dia) {
        diaSeleccionado = dia;
        HorarioDiaTienda pendiente = horario.pendiente(dia, hoy);
        HorarioDiaTienda mostrado = pendiente != null ? pendiente : horario.vigente(dia, hoy);
        franjasEdicion.clear();
        if (mostrado != null) {
            franjasEdicion.addAll(mostrado.getFranjas());
        }
        bordeEdicion.setTitle("Editar franjas del " + HorarioDiaTienda.nombreDia(dia).toLowerCase());
        getBtnDescartar().setEnabled(pendiente != null);

        LocalDate aplicacion = GestionHorarioApertura.fechaAplicacion(dia, hoy);
        String motivo = hoy.getDayOfWeek().getValue() == dia
                ? "Hoy es " + HorarioDiaTienda.nombreDia(dia).toLowerCase() + ": el cambio se aplicará desde el "
                : "El cambio se aplicará desde el ";
        getLblAplicacion().setText(motivo + textoFecha(aplicacion) + ".");

        mostrarFranjasEdicion();
        repaint();
    }

    private void mostrarFranjasEdicion() {
        modeloFranjas.setRowCount(0);
        for (FranjaApertura franja : franjasEdicion) {
            modeloFranjas.addRow(new Object[] { franja.getInicioTexto(), franja.getFinTexto() });
        }
    }

    private void anadirFranja() {
        comprobarDiaSeleccionado();
        FranjaApertura nueva = FranjaApertura.de((int) getSpHoraInicio().getValue(),
                (int) getSpMinInicio().getValue(), (int) getSpHoraFin().getValue(), (int) getSpMinFin().getValue());
        GestionHorarioApertura.comprobarFranjaNueva(nueva, franjasEdicion);
        franjasEdicion.add(nueva);
        franjasEdicion.sort(null);
        mostrarFranjasEdicion();
    }

    private void quitarFranja() {
        int fila = getTablaFranjas().getSelectedRow();
        if (fila == -1) {
            throw new ApplicationException("Selecciona en la tabla la franja que quieres quitar.");
        }
        franjasEdicion.remove(fila);
        mostrarFranjasEdicion();
    }

    private void guardar() {
        comprobarDiaSeleccionado();
        int dia = diaSeleccionado;
        LocalDate desde;
        try {
            desde = gestion.guardarCambio(dia, franjasEdicion, hoy);
        } catch (SQLException ex) {
            throw new UnexpectedException(ex);
        }
        String nombre = HorarioDiaTienda.nombreDia(dia).toLowerCase();
        String mensaje = desde == null
                ? "El horario del " + nombre + " es el mismo que ya está en vigor: no queda ningún cambio pendiente."
                : "Horario del " + nombre + " guardado. Se aplicará desde el " + textoFecha(desde) + ".";
        JOptionPane.showMessageDialog(this, mensaje, "Horario guardado", JOptionPane.INFORMATION_MESSAGE);
        recargarManteniendoDia(dia);
    }

    private void descartar() {
        comprobarDiaSeleccionado();
        int dia = diaSeleccionado;
        int opcion = JOptionPane.showConfirmDialog(this,
                "¿Descartar el cambio pendiente del " + HorarioDiaTienda.nombreDia(dia).toLowerCase()
                        + "? Se mantendrá el horario que está en vigor.",
                "Descartar cambio", JOptionPane.YES_NO_OPTION);
        if (opcion != JOptionPane.YES_OPTION) {
            return;
        }
        try {
            gestion.descartarCambio(dia, hoy);
        } catch (SQLException ex) {
            throw new UnexpectedException(ex);
        }
        recargarManteniendoDia(dia);
    }

    private void recargarManteniendoDia(int dia) {
        cargarSemana();
        getTablaSemana().setRowSelectionInterval(dia - 1, dia - 1);
        seleccionarDia(dia);
    }

    private void comprobarDiaSeleccionado() {
        if (diaSeleccionado == -1) {
            throw new ApplicationException("Selecciona un día en la tabla del horario semanal.");
        }
    }

    /**
     * Por ejemplo "miércoles 02/12/2026"
     */
    private static String textoFecha(LocalDate fecha) {
        return HorarioDiaTienda.nombreDia(fecha.getDayOfWeek().getValue()).toLowerCase() + " "
                + fecha.format(FORMATO_FECHA);
    }

    // componentes

    private JTable getTablaSemana() {
        if (tablaSemana == null) {
            modeloSemana = new DefaultTableModel(
                    new Object[] { "Día", "Horario vigente", "Cambio pendiente", "Se aplica desde" }, 0) {
                private static final long serialVersionUID = 1L;

                @Override
                public boolean isCellEditable(int row, int column) {
                    return false;
                }
            };
            tablaSemana = new JTable(modeloSemana);
            tablaSemana.setRowHeight(24);
            tablaSemana.setFillsViewportHeight(true);
            tablaSemana.setSelectionMode(ListSelectionModel.SINGLE_SELECTION);
            tablaSemana.getTableHeader().setReorderingAllowed(false);
            tablaSemana.getColumnModel().getColumn(0).setPreferredWidth(90);
            tablaSemana.getColumnModel().getColumn(1).setPreferredWidth(230);
            tablaSemana.getColumnModel().getColumn(2).setPreferredWidth(170);
            tablaSemana.getColumnModel().getColumn(3).setPreferredWidth(170);
        }
        return tablaSemana;
    }

    private JTable getTablaFranjas() {
        if (tablaFranjas == null) {
            modeloFranjas = new DefaultTableModel(new Object[] { "Inicio", "Fin" }, 0) {
                private static final long serialVersionUID = 1L;

                @Override
                public boolean isCellEditable(int row, int column) {
                    return false;
                }
            };
            tablaFranjas = new JTable(modeloFranjas);
            tablaFranjas.setRowHeight(24);
            tablaFranjas.setFillsViewportHeight(true);
            tablaFranjas.setSelectionMode(ListSelectionModel.SINGLE_SELECTION);
            tablaFranjas.getTableHeader().setReorderingAllowed(false);
        }
        return tablaFranjas;
    }

    /**
     * Horas de 0 a 24, para poder poner las 24:00 como fin del dia
     */
    private static JSpinner crearSpinner(int valor, int maximo) {
        JSpinner spinner = new JSpinner(new SpinnerNumberModel(valor, 0, maximo, 1));
        spinner.setEditor(new JSpinner.NumberEditor(spinner, "00"));
        spinner.setPreferredSize(new Dimension(52, 26));
        return spinner;
    }

    private JSpinner getSpHoraInicio() {
        if (spHoraInicio == null) {
            spHoraInicio = crearSpinner(10, 24);
        }
        return spHoraInicio;
    }

    private JSpinner getSpMinInicio() {
        if (spMinInicio == null) {
            spMinInicio = crearSpinner(0, 59);
        }
        return spMinInicio;
    }

    private JSpinner getSpHoraFin() {
        if (spHoraFin == null) {
            spHoraFin = crearSpinner(14, 24);
        }
        return spHoraFin;
    }

    private JSpinner getSpMinFin() {
        if (spMinFin == null) {
            spMinFin = crearSpinner(0, 59);
        }
        return spMinFin;
    }

    private JButton getBtnAnadirFranja() {
        if (btnAnadirFranja == null) {
            btnAnadirFranja = new JButton("Añadir franja");
        }
        return btnAnadirFranja;
    }

    private JButton getBtnQuitarFranja() {
        if (btnQuitarFranja == null) {
            btnQuitarFranja = new JButton("Quitar franja");
        }
        return btnQuitarFranja;
    }

    private JButton getBtnDejarCerrado() {
        if (btnDejarCerrado == null) {
            btnDejarCerrado = new JButton("Dejar cerrado");
        }
        return btnDejarCerrado;
    }

    private JButton getBtnGuardar() {
        if (btnGuardar == null) {
            btnGuardar = new JButton("Guardar cambios");
        }
        return btnGuardar;
    }

    private JButton getBtnDescartar() {
        if (btnDescartar == null) {
            btnDescartar = new JButton("Descartar cambio pendiente");
        }
        return btnDescartar;
    }

    private JButton getBtnAtras() {
        if (btnAtras == null) {
            btnAtras = new JButton("Atrás");
        }
        return btnAtras;
    }

    private JLabel getLblAplicacion() {
        if (lblAplicacion == null) {
            lblAplicacion = new JLabel(" ");
            lblAplicacion.setForeground(COLOR_AVISO);
        }
        return lblAplicacion;
    }
}