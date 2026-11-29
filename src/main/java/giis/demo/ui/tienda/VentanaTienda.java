package giis.demo.ui.tienda;

import java.awt.BorderLayout;
import java.awt.Color;
import java.awt.Dimension;
import java.awt.FlowLayout;
import java.awt.Font;
import java.awt.GridLayout;
import java.awt.Image;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import javax.swing.BorderFactory;
import javax.swing.ImageIcon;
import javax.swing.JButton;
import javax.swing.JComboBox;
import javax.swing.JFrame;
import javax.swing.JLabel;
import javax.swing.JOptionPane;
import javax.swing.JPanel;
import javax.swing.JScrollPane;
import javax.swing.JTable;
import javax.swing.JTextField;
import javax.swing.ListSelectionModel;
import javax.swing.SwingConstants;
import javax.swing.border.LineBorder;
import javax.swing.table.DefaultTableModel;

import giis.demo.exceptions.EmailException;
import giis.demo.model.email.ResumenCompra;
import giis.demo.model.email.ServicioEmail;
import giis.demo.model.email.ValidadorEmail;
import giis.demo.model.tienda.FiltroProducto;
import giis.demo.model.tienda.FranjaTienda;
import giis.demo.model.tienda.HorarioTienda;
import giis.demo.model.tienda.Producto;
import giis.demo.model.tienda.VentaMerchandising;
import giis.demo.ui.login.VentanaPrincipal;
import giis.demo.model.tienda.GestionHorarioApertura;
import giis.demo.util.UnexpectedException;

public class VentanaTienda extends JFrame {

    private static final long serialVersionUID = 1L;
    private static final Dimension TAMANO_BOTON_PRODUCTO = new Dimension(160, 170);
    private static final DateTimeFormatter FORMATO_MOMENTO = DateTimeFormatter.ofPattern("HH:mm 'del' dd/MM/yyyy");
    private static final Color FONDO_DENTRO_HORARIO = new Color(227, 241, 228);
    private static final Color TEXTO_DENTRO_HORARIO = new Color(20, 73, 26);
    private static final Color FONDO_FUERA_HORARIO = new Color(247, 225, 225);
    private static final Color TEXTO_FUERA_HORARIO = new Color(110, 20, 20);
    private VentaMerchandising controladorVenta;
    private VentanaPrincipal vPrincipal;

    private JPanel contentPane;
    private JPanel pnArticulos;
    private JComboBox<FiltroProducto> cbFiltro;
    private JTextField txPrecio;
    private JTextField txEmailCliente;
    private JTable tablaPedido;
    private DefaultTableModel modeloTablaPedido;
    // Producto de cada fila de la tabla (mismo orden), para eliminar por fila y no por nombre
    private List<Producto> productosEnTabla = new ArrayList<>();

    private AccionBotonProducto accionBotonProducto = new AccionBotonProducto();
    private HorarioTienda horario;

    public VentanaTienda(VentanaPrincipal ventanaPrincipal, VentaMerchandising venta) {
        this.controladorVenta = venta;
        this.vPrincipal = ventanaPrincipal;

        setTitle("Venta de Merchandising");
        setDefaultCloseOperation(JFrame.DISPOSE_ON_CLOSE); // Evita cerrar toda la app
        addWindowListener(new java.awt.event.WindowAdapter() {
            @Override
            public void windowClosed(java.awt.event.WindowEvent e) {
                cerrarVenta(ventanaPrincipal);
            }

            @Override
            public void windowOpened(java.awt.event.WindowEvent e) {
                avisarSiFueraDeHorario();
            }
        });
        setBounds(100, 100, 900, 600);
        setLocationRelativeTo(ventanaPrincipal);

        contentPane = new JPanel(new BorderLayout());
        setContentPane(contentPane);
        try {
            horario = new GestionHorarioApertura().cargarHorario();
        } catch (SQLException e) {
            throw new UnexpectedException(e);
        }
        contentPane.add(crearPanelHorario(), BorderLayout.NORTH);
        contentPane.add(crearPanelCentral(), BorderLayout.CENTER);
        contentPane.add(crearPanelPedido(), BorderLayout.EAST);
        contentPane.add(crearPanelSur(), BorderLayout.SOUTH);

        generarBotonesCatalogo();
        actualizarVistaCesta();
    }

    /**
     * HU 36817: franja superior con el horario de apertura, verde dentro del horario y roja fuera. Se calcula al abrir
     * la ventana. Fuera del horario se puede seguir vendiendo.
     */
    private JPanel crearPanelHorario() {
        LocalDateTime ahora = LocalDateTime.now();
        FranjaTienda franja = horario.franjaEn(ahora);
        boolean dentro = franja != null;

        JLabel lbEstado = new JLabel(dentro ? "Dentro del horario de apertura · hasta las " + franja.getHoraFinTexto()
                : "Fuera del horario de apertura · se reanuda " + cuandoReanuda(ahora));
        lbEstado.setFont(lbEstado.getFont().deriveFont(Font.BOLD));
        lbEstado.setForeground(dentro ? TEXTO_DENTRO_HORARIO : TEXTO_FUERA_HORARIO);

        JPanel pnHorario = new JPanel(new BorderLayout(10, 0));
        pnHorario.setBackground(dentro ? FONDO_DENTRO_HORARIO : FONDO_FUERA_HORARIO);
        pnHorario.setBorder(BorderFactory.createCompoundBorder(
                BorderFactory.createMatteBorder(0, 0, 1, 0, dentro ? TEXTO_DENTRO_HORARIO : TEXTO_FUERA_HORARIO),
                BorderFactory.createEmptyBorder(6, 10, 6, 10)));
        pnHorario.add(lbEstado, BorderLayout.WEST);
        pnHorario.add(new JLabel("Horario de hoy: " + horario.descripcionDe(ahora.toLocalDate())), BorderLayout.EAST);
        return pnHorario;
    }

    /**
     * Fuera del horario de apertura se avisa al abrir la tienda, pero se deja vender igualmente
     */
    private void avisarSiFueraDeHorario() {
        LocalDateTime ahora = LocalDateTime.now();
        if (horario.estaAbierta(ahora)) {
            return;
        }
        JOptionPane.showMessageDialog(this,
                "La tienda está fuera de su horario de apertura (horario de hoy: "
                        + horario.descripcionDe(ahora.toLocalDate()) + ").\n" + "Son las "
                        + ahora.format(FORMATO_MOMENTO) + ". El horario se reanuda " + cuandoReanuda(ahora) + ".\n\n"
                        + "Puede continuar con la venta igualmente.",
                "Fuera del horario de apertura", JOptionPane.INFORMATION_MESSAGE);
    }

    /**
     * Cuando vuelve a abrir la tienda, visto desde ahora
     */
    private String cuandoReanuda(LocalDateTime ahora) {
        LocalDateTime siguiente = horario.siguienteApertura(ahora);
        return siguiente == null ? "cuando se fije un horario de apertura" : HorarioTienda.cuando(ahora, siguiente);
    }

    private JPanel crearPanelCentral() {
        JPanel pnCentral = new JPanel(new BorderLayout());
        pnCentral.setBorder(BorderFactory.createTitledBorder("Catálogo de Productos"));

        pnCentral.add(crearPanelFiltro(), BorderLayout.NORTH);

        pnArticulos = new JPanel(new GridLayout(0, 3, 5, 5));
        pnArticulos.setBorder(new LineBorder(Color.GRAY, 1));

        // La rejilla va anclada arriba para que, con pocos productos, los botones no se estiren
        JPanel pnContenedor = new JPanel(new BorderLayout());
        pnContenedor.add(pnArticulos, BorderLayout.NORTH);

        JScrollPane scrollArticulos = new JScrollPane(pnContenedor);
        scrollArticulos.setVerticalScrollBarPolicy(JScrollPane.VERTICAL_SCROLLBAR_AS_NEEDED);
        scrollArticulos.setHorizontalScrollBarPolicy(JScrollPane.HORIZONTAL_SCROLLBAR_NEVER);
        scrollArticulos.getVerticalScrollBar().setUnitIncrement(16);
        pnCentral.add(scrollArticulos, BorderLayout.CENTER);

        return pnCentral;
    }

    private JPanel crearPanelFiltro() {
        JPanel pnFiltro = new JPanel(new FlowLayout(FlowLayout.LEFT));

        cbFiltro = new JComboBox<FiltroProducto>(FiltroProducto.values());
        cbFiltro.setSelectedItem(FiltroProducto.TODOS);
        cbFiltro.addActionListener(e -> generarBotonesCatalogo());

        pnFiltro.add(new JLabel("Filtrar por:"));
        pnFiltro.add(cbFiltro);
        return pnFiltro;
    }

    private JPanel crearPanelPedido() {
        JPanel pnPedido = new JPanel(new BorderLayout());
        pnPedido.setPreferredSize(new Dimension(350, 0));
        pnPedido.setBorder(BorderFactory.createTitledBorder("Cesta de Compra"));

        String[] columnas = { "Producto", "Uds.", "Subtotal" };
        modeloTablaPedido = new DefaultTableModel(columnas, 0) {
            /**
             * 
             */
            private static final long serialVersionUID = 1L;

            @Override
            public boolean isCellEditable(int row, int column) {
                return false;
            }
        };

        tablaPedido = new JTable(modeloTablaPedido);
        tablaPedido.setSelectionMode(ListSelectionModel.SINGLE_SELECTION);
        tablaPedido.getColumnModel().getColumn(0).setPreferredWidth(180);
        tablaPedido.getColumnModel().getColumn(1).setPreferredWidth(50);
        tablaPedido.getColumnModel().getColumn(2).setPreferredWidth(80);

        pnPedido.add(new JScrollPane(tablaPedido), BorderLayout.CENTER);

        JPanel pnBotonesPedido = new JPanel(new FlowLayout(FlowLayout.RIGHT));
        JButton btnEliminar = new JButton("Eliminar Seleccionado");
        btnEliminar.addActionListener(e -> eliminarProductoSeleccionado());
        pnBotonesPedido.add(btnEliminar);

        pnPedido.add(pnBotonesPedido, BorderLayout.SOUTH);

        return pnPedido;
    }

    private JPanel crearPanelSur() {
        JPanel pnSur = new JPanel(new BorderLayout());
        pnSur.add(crearPanelEmail(), BorderLayout.WEST);

        JPanel pnTotal = new JPanel(new FlowLayout(FlowLayout.RIGHT));

        txPrecio = new JTextField("Total: 0.00 €");
        txPrecio.setEditable(false);
        txPrecio.setFont(new Font("Arial", Font.BOLD, 16));
        txPrecio.setBackground(Color.ORANGE);
        txPrecio.setColumns(12);
        txPrecio.setHorizontalAlignment(JTextField.RIGHT);

        JButton btnFinalizar = new JButton("Finalizar Compra");
        btnFinalizar.setFont(new Font("Arial", Font.BOLD, 14));
        btnFinalizar.setBackground(new Color(0, 128, 0));
        btnFinalizar.setForeground(Color.WHITE);
        btnFinalizar.addActionListener(e -> finalizarCompra());

        pnTotal.add(txPrecio);
        pnTotal.add(btnFinalizar);
        pnSur.add(pnTotal, BorderLayout.EAST);

        return pnSur;
    }

    private JPanel crearPanelEmail() {
        JPanel pnEmail = new JPanel(new FlowLayout(FlowLayout.LEFT));

        JLabel lbEmail = new JLabel("Email del cliente:");
        lbEmail.setFont(new Font("Arial", Font.BOLD, 14));

        txEmailCliente = new JTextField(22);
        txEmailCliente.setFont(new Font("Arial", Font.PLAIN, 14));
        txEmailCliente.setToolTipText("Obligatorio. Ejemplo: nombre@uniovi.es");
        lbEmail.setLabelFor(txEmailCliente);

        pnEmail.add(lbEmail);
        pnEmail.add(txEmailCliente);
        return pnEmail;
    }

    private void generarBotonesCatalogo() {
        pnArticulos.removeAll();
        FiltroProducto filtro = (FiltroProducto) cbFiltro.getSelectedItem();

        for (Producto p : controladorVenta.getCatalogo(filtro)) {
            JButton btnProducto = new JButton(String.format("<html><center><b>%s</b><br>%s<br>%.2f €</center></html>",
                    p.getNombre(), FiltroProducto.descripcionTipo(p.getTipo()), p.getPrecio()));
            btnProducto.setPreferredSize(TAMANO_BOTON_PRODUCTO);

            btnProducto.setActionCommand(String.valueOf(p.getId_producto()));
            btnProducto.addActionListener(accionBotonProducto);

            setImagenAdaptada(btnProducto, "/img/" + p.getId_producto() + ".png");

            btnProducto.setVerticalTextPosition(SwingConstants.BOTTOM);
            btnProducto.setHorizontalTextPosition(SwingConstants.CENTER);
            btnProducto.setBackground(Color.WHITE);

            pnArticulos.add(btnProducto);
        }
        pnArticulos.revalidate();
        pnArticulos.repaint();
    }

    private void añadirAlPedido(String idProductoStr) {
        int idProducto = Integer.parseInt(idProductoStr);
        Producto p = controladorVenta.getProductoPorId(idProducto);
        if (p != null) {
            controladorVenta.getCesta().añadirProducto(p);
            actualizarVistaCesta();
        }
    }

    private void setImagenAdaptada(JButton boton, String rutaImagen) {
        try {
            java.net.URL imgUrl = getClass().getResource(rutaImagen);
            if (imgUrl != null) {
                Image imgOriginal = new ImageIcon(imgUrl).getImage();
                Image imgEscalada = imgOriginal.getScaledInstance(80, 80, Image.SCALE_SMOOTH);
                boton.setIcon(new ImageIcon(imgEscalada));
            } else {
                System.err.println("Aviso: No se encontró la imagen en la ruta " + rutaImagen);
            }
        } catch (Exception e) {
            System.err.println("Error al cargar la imagen: " + rutaImagen);
        }
    }

    private void eliminarProductoSeleccionado() {
        int fila = tablaPedido.getSelectedRow();
        if (fila != -1) {
            controladorVenta.getCesta().eliminarProducto(productosEnTabla.get(fila));
            actualizarVistaCesta();
        } else {
            JOptionPane.showMessageDialog(this, "Seleccione un producto de la tabla para eliminarlo.", "Aviso",
                    JOptionPane.WARNING_MESSAGE);
        }
    }

    private void actualizarVistaCesta() {
        modeloTablaPedido.setRowCount(0);
        productosEnTabla.clear();

        for (Map.Entry<Producto, Integer> linea : controladorVenta.getCesta().getLineas().entrySet()) {
            Producto p = linea.getKey();
            int unidades = linea.getValue();
            double subtotal = p.getPrecio() * unidades;

            productosEnTabla.add(p);
            modeloTablaPedido.addRow(new Object[] { p.getNombre(), unidades, String.format("%.2f €", subtotal) });
        }

        txPrecio.setText(String.format("Total: %.2f €", controladorVenta.getCesta().getTotal()));
    }

    private void finalizarCompra() {
        if (controladorVenta.getCesta().isVacia()) {
            JOptionPane.showMessageDialog(this, "La cesta está vacía. Añada productos antes de finalizar.", "Aviso",
                    JOptionPane.WARNING_MESSAGE);
            return;
        }

        String email = txEmailCliente.getText().trim();
        if (!ValidadorEmail.esValido(email)) {
            JOptionPane.showMessageDialog(this, "Introduzca un email válido.\nEjemplo: nombre@uniovi.es", "Error",
                    JOptionPane.ERROR_MESSAGE);
            txEmailCliente.requestFocus();
            return;
        }

        try {
            ResumenCompra resumenEmail = construirResumenEmail();
            String resumen = construirResumenCompra();

            // Persistir en la base
            controladorVenta.almacenarVenta();

            // Enviar el email y mostrar el mensaje que corresponda
            if (enviarEmail(email, resumenEmail)) {
                JOptionPane.showMessageDialog(this, resumen + "\n\nResumen enviado a " + email, "Compra Finalizada",
                        JOptionPane.INFORMATION_MESSAGE);
            } else {
                JOptionPane
                        .showMessageDialog(this,
                                "La venta se ha guardado correctamente,\npero no se ha podido enviar el email\na "
                                        + email + ".\nInforme al cliente.",
                                "Email no enviado", JOptionPane.WARNING_MESSAGE);
            }
            
            vPrincipal.getGenerarFacturaService().prepararFactura(controladorVenta.getCesta().getLineas());
            VentanaFactura vFactura = new VentanaFactura(this.vPrincipal);
            vFactura.setVisible(true);
            
            // Limpiar la vista
            controladorVenta.getCesta().vaciar();
            actualizarVistaCesta();
            txEmailCliente.setText("");

        } catch (SQLException e) {
            JOptionPane.showMessageDialog(this,
                    "No se pudo guardar la venta en la base de datos.\nRevise su conexión.\n" + e.getMessage(),
                    "Error Crítico", JOptionPane.ERROR_MESSAGE);
            e.printStackTrace();
        }
    }

    private ResumenCompra construirResumenEmail() {
        ResumenCompra resumen = new ResumenCompra("Merchandising", "Venta Merchandising", LocalDateTime.now(),
                controladorVenta.getCesta().getTotal());
        for (Map.Entry<Producto, Integer> linea : controladorVenta.getCesta().getLineas().entrySet()) {
            Producto p = linea.getKey();
            int unidades = linea.getValue();
            resumen.addLinea(p.getNombre(), unidades, p.getPrecio());
        }
        return resumen;
    }

    private boolean enviarEmail(String destinatario, ResumenCompra resumen) {
        try {
            new ServicioEmail().enviar(destinatario, resumen.getAsunto(), resumen.getCuerpo(), resumen.getCuerpoHtml());
            return true;
        } catch (EmailException | RuntimeException e) {
            e.printStackTrace();
            return false;
        }
    }

    private String construirResumenCompra() {
        StringBuilder sb = new StringBuilder("Resumen de compra:\n\n");
        for (Map.Entry<Producto, Integer> linea : controladorVenta.getCesta().getLineas().entrySet()) {
            Producto p = linea.getKey();
            int unidades = linea.getValue();
            sb.append(String.format("- %s: %d x %.2f € = %.2f €\n", p.getNombre(), unidades, p.getPrecio(),
                    p.getPrecio() * unidades));
        }
        sb.append(String.format("\nUnidades totales: %d\nPrecio total a cobrar: %.2f €",
                controladorVenta.getCesta().getTotalUnidades(), controladorVenta.getCesta().getTotal()));
        return sb.toString();
    }

    /**
     * Libera la conexion de la venta y devuelve el control a la ventana principal
     */
    private void cerrarVenta(VentanaPrincipal ventanaPrincipal) {
        try {
            controladorVenta.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        ventanaPrincipal.setVisible(true);
    }

    class AccionBotonProducto implements ActionListener {
        @Override
        public void actionPerformed(ActionEvent e) {
            añadirAlPedido(e.getActionCommand());
        }
    }
}