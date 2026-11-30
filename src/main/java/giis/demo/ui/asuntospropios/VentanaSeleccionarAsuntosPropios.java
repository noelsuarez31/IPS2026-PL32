package giis.demo.ui.asuntospropios;

import java.awt.BorderLayout;
import java.awt.Color;
import java.awt.Component;
import java.awt.Dimension;
import java.awt.FlowLayout;
import java.awt.Font;
import java.awt.GridBagConstraints;
import java.awt.GridBagLayout;
import java.awt.GridLayout;
import java.awt.Insets;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.awt.event.ComponentAdapter;
import java.awt.event.ComponentEvent;
import java.awt.event.WindowAdapter;
import java.awt.event.WindowEvent;
import java.sql.SQLException;
import java.text.SimpleDateFormat;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

import javax.swing.JButton;
import javax.swing.JFrame;
import javax.swing.JLabel;
import javax.swing.JOptionPane;
import javax.swing.JPanel;
import javax.swing.JScrollPane;
import javax.swing.JTable;
import javax.swing.JTextArea;
import javax.swing.JTextField;
import javax.swing.ListSelectionModel;
import javax.swing.SwingUtilities;
import javax.swing.UIManager;
import javax.swing.border.EmptyBorder;
import javax.swing.table.DefaultTableModel;
import javax.swing.table.TableCellRenderer;
import javax.swing.table.TableColumn;

import com.toedter.calendar.IDateEvaluator;
import com.toedter.calendar.JCalendar;

import giis.demo.model.asuntospropios.AsuntoPropioEmpleado;
import giis.demo.model.asuntospropios.ElementoInvalidadoAsuntoPropio;
import giis.demo.model.asuntospropios.GestionAsuntosPropios;
import giis.demo.model.empleado.EmpleadoNoDeportivo;
import giis.demo.model.horarios.HorarioEspecifico;
import giis.demo.model.horarios.HorarioPeriodico;
import giis.demo.model.log.GestionLogSesion;
import giis.demo.model.mantenimiento.TareaMantenimiento;
import giis.demo.model.rol.UsuarioAutenticado;
import giis.demo.model.vacaciones.VacacionEmpleado;
import giis.demo.ui.login.VentanaPrincipal;
import giis.demo.util.ApplicationException;
import giis.demo.util.SwingUtil;
import giis.demo.util.UnexpectedException;

public class VentanaSeleccionarAsuntosPropios extends JFrame {

	private static final long serialVersionUID = 1L;
	private static final String SIN_FECHA = "Ninguno";

	private VentanaPrincipal vp;
	private GestionAsuntosPropios gestionAsuntosPropios;
	private String dniEmpleadoInicial;
	private EmpleadoNoDeportivo empleadoActual;

	// Zona Norte: Empleado (solo lectura), Seleccionar día, Fecha y Añadir
	private JLabel lblEmpleado;
	private JTextField txtEmpleado;
	private JButton btnSeleccionarDia;
	private JLabel lblFecha;
	private JTextField txtFecha;
	private JButton btnAnadir;

	// Zona Centro Izquierda: Días seleccionados + Quitar / Limpiar
	private JLabel lblDiasSeleccionados;
	private JTable tablaDiasSeleccionados;
	private DefaultTableModel modeloDiasSeleccionados;
	private JScrollPane scrollPaneDiasSeleccionados;
	private JButton btnQuitar;
	private JButton btnLimpiar;

	// Zona Centro Derecha: Mis asuntos propios y Turnos/tareas invalidados y conflictos
	private JLabel lblMisAsuntosPropios;
	private JTable tablaMisAsuntosPropios;
	private DefaultTableModel modeloMisAsuntosPropios;
	private JScrollPane scrollPaneMisAsuntosPropios;

	private JLabel lblInvalidados;
	private JTable tablaInvalidados;
	private DefaultTableModel modeloInvalidados;
	private JScrollPane scrollPaneInvalidados;

	// Zona Sur: Contadores Días disponibles (máx. 5) y En selección + botones Atrás y Confirmar
	private JLabel lblDiasDisponiblesTexto;
	private JLabel lblDiasDisponiblesValor;
	private JLabel lblEnSeleccionTexto;
	private JLabel lblEnSeleccionValor;
	private JButton btnAtras;
	private JButton btnConfirmarAsuntosPropios;

	private List<AsuntoPropioEmpleado> diasEnSeleccion = new ArrayList<>();
	private int anioVisualizado = LocalDate.now().getYear();

	public VentanaSeleccionarAsuntosPropios(VentanaPrincipal vp) {
		this.vp = vp;
		this.gestionAsuntosPropios = (vp != null && vp.getGestionAsuntosPropios() != null)
				? vp.getGestionAsuntosPropios()
				: new GestionAsuntosPropios();
		if (vp != null && vp.getUsuarioAutenticado() != null) {
			UsuarioAutenticado ua = vp.getUsuarioAutenticado();
			this.dniEmpleadoInicial = ua.getDni();
		}
		inicializarComponentes();
	}

	public VentanaSeleccionarAsuntosPropios(String dniEmpleado) {
		this.gestionAsuntosPropios = new GestionAsuntosPropios();
		this.dniEmpleadoInicial = dniEmpleado;
		inicializarComponentes();
	}

	public VentanaSeleccionarAsuntosPropios() {
		this.gestionAsuntosPropios = new GestionAsuntosPropios();
		inicializarComponentes();
	}

	private void inicializarComponentes() {
		setTitle("Seleccionar Días de Asuntos Propios");
		setDefaultCloseOperation(JFrame.DISPOSE_ON_CLOSE);
		setBounds(100, 100, 1040, 540);
		setMinimumSize(new Dimension(880, 440));

		JPanel contentPane = new JPanel(new BorderLayout(10, 10));
		contentPane.setBorder(new EmptyBorder(10, 15, 10, 15));
		setContentPane(contentPane);

		// 1. ZONA NORTE: Formulario en una misma línea horizontal (selector de un único día)
		JPanel panelNorte = new JPanel(new FlowLayout(FlowLayout.CENTER, 10, 5));
		panelNorte.add(getLblEmpleado());
		panelNorte.add(getTxtEmpleado());
		panelNorte.add(getBtnSeleccionarDia());
		panelNorte.add(getLblFecha());
		panelNorte.add(getTxtFecha());
		panelNorte.add(getBtnAnadir());
		contentPane.add(panelNorte, BorderLayout.NORTH);

		// 2. ZONA CENTRO: 38% izquierda días seleccionados, 62% derecha asuntos propios e invalidados/conflictos
		JPanel panelCentro = new JPanel(new GridBagLayout());

		JPanel panelIzquierdo = new JPanel(new BorderLayout(0, 5));
		panelIzquierdo.add(getLblDiasSeleccionados(), BorderLayout.NORTH);
		panelIzquierdo.add(getScrollPaneDiasSeleccionados(), BorderLayout.CENTER);

		JPanel panelBotonesSeleccion = new JPanel(new FlowLayout(FlowLayout.RIGHT, 8, 2));
		panelBotonesSeleccion.add(getBtnQuitar());
		panelBotonesSeleccion.add(getBtnLimpiar());
		panelIzquierdo.add(panelBotonesSeleccion, BorderLayout.SOUTH);

		GridBagConstraints gbcIzq = new GridBagConstraints();
		gbcIzq.gridx = 0;
		gbcIzq.gridy = 0;
		gbcIzq.weightx = 0.38;
		gbcIzq.weighty = 1.0;
		gbcIzq.fill = GridBagConstraints.BOTH;
		gbcIzq.insets = new Insets(0, 0, 0, 15);
		panelCentro.add(panelIzquierdo, gbcIzq);

		JPanel panelDerecho = new JPanel(new GridLayout(2, 1, 0, 8));

		JPanel subPanelAsuntosPropios = new JPanel(new BorderLayout(0, 3));
		subPanelAsuntosPropios.add(getLblMisAsuntosPropios(), BorderLayout.NORTH);
		subPanelAsuntosPropios.add(getScrollPaneMisAsuntosPropios(), BorderLayout.CENTER);
		panelDerecho.add(subPanelAsuntosPropios);

		JPanel subPanelInvalidados = new JPanel(new BorderLayout(0, 3));
		subPanelInvalidados.add(getLblInvalidados(), BorderLayout.NORTH);
		subPanelInvalidados.add(getScrollPaneInvalidados(), BorderLayout.CENTER);
		panelDerecho.add(subPanelInvalidados);

		GridBagConstraints gbcDer = new GridBagConstraints();
		gbcDer.gridx = 1;
		gbcDer.gridy = 0;
		gbcDer.weightx = 0.62;
		gbcDer.weighty = 1.0;
		gbcDer.fill = GridBagConstraints.BOTH;
		panelCentro.add(panelDerecho, gbcDer);

		contentPane.add(panelCentro, BorderLayout.CENTER);

		// 3. ZONA SUR: Contadores a la izquierda y botones Atrás / Confirmar Asuntos Propios a la derecha
		JPanel panelSur = new JPanel(new BorderLayout());

		JPanel panelContadores = new JPanel(new FlowLayout(FlowLayout.LEFT, 15, 5));
		panelContadores.add(getLblDiasDisponiblesTexto());
		panelContadores.add(getLblDiasDisponiblesValor());
		panelContadores.add(getLblEnSeleccionTexto());
		panelContadores.add(getLblEnSeleccionValor());

		JPanel panelBotonesSur = new JPanel(new FlowLayout(FlowLayout.RIGHT, 10, 5));
		panelBotonesSur.add(getBtnAtras());
		panelBotonesSur.add(getBtnConfirmarAsuntosPropios());

		panelSur.add(panelContadores, BorderLayout.WEST);
		panelSur.add(panelBotonesSur, BorderLayout.EAST);
		contentPane.add(panelSur, BorderLayout.SOUTH);

		setLocationRelativeTo(null);
		inicializarTablasYEventos();
	}

	private JLabel getLblEmpleado() {
		if (lblEmpleado == null) {
			lblEmpleado = new JLabel("Empleado:");
		}
		return lblEmpleado;
	}

	public JTextField getTxtEmpleado() {
		if (txtEmpleado == null) {
			txtEmpleado = new JTextField();
			txtEmpleado.setEditable(false);
			txtEmpleado.setPreferredSize(new Dimension(200, 26));
			txtEmpleado.setColumns(15);
		}
		return txtEmpleado;
	}

	public JButton getBtnSeleccionarDia() {
		if (btnSeleccionarDia == null) {
			btnSeleccionarDia = new JButton("Seleccionar día");
			btnSeleccionarDia.setPreferredSize(new Dimension(130, 28));
		}
		return btnSeleccionarDia;
	}

	private JLabel getLblFecha() {
		if (lblFecha == null) {
			lblFecha = new JLabel("Fecha:");
		}
		return lblFecha;
	}

	public JTextField getTxtFecha() {
		if (txtFecha == null) {
			txtFecha = new JTextField(SIN_FECHA);
			txtFecha.setEditable(false);
			txtFecha.setPreferredSize(new Dimension(95, 26));
			txtFecha.setColumns(9);
		}
		return txtFecha;
	}

	public JButton getBtnAnadir() {
		if (btnAnadir == null) {
			btnAnadir = new JButton("Añadir");
			btnAnadir.setPreferredSize(new Dimension(85, 28));
		}
		return btnAnadir;
	}

	private JLabel getLblDiasSeleccionados() {
		if (lblDiasSeleccionados == null) {
			lblDiasSeleccionados = new JLabel("Días seleccionados:");
			lblDiasSeleccionados.setFont(new Font("Tahoma", Font.BOLD, 12));
		}
		return lblDiasSeleccionados;
	}

	public JTable getTablaDiasSeleccionados() {
		if (tablaDiasSeleccionados == null) {
			tablaDiasSeleccionados = new JTable();
			tablaDiasSeleccionados.setSelectionMode(ListSelectionModel.SINGLE_SELECTION);
		}
		return tablaDiasSeleccionados;
	}

	private JScrollPane getScrollPaneDiasSeleccionados() {
		if (scrollPaneDiasSeleccionados == null) {
			scrollPaneDiasSeleccionados = new JScrollPane();
			scrollPaneDiasSeleccionados.setViewportView(getTablaDiasSeleccionados());
		}
		return scrollPaneDiasSeleccionados;
	}

	public JButton getBtnQuitar() {
		if (btnQuitar == null) {
			btnQuitar = new JButton("Quitar");
			btnQuitar.setPreferredSize(new Dimension(90, 28));
		}
		return btnQuitar;
	}

	public JButton getBtnLimpiar() {
		if (btnLimpiar == null) {
			btnLimpiar = new JButton("Limpiar");
			btnLimpiar.setPreferredSize(new Dimension(90, 28));
		}
		return btnLimpiar;
	}

	private JLabel getLblMisAsuntosPropios() {
		if (lblMisAsuntosPropios == null) {
			lblMisAsuntosPropios = new JLabel("Mis asuntos propios:");
			lblMisAsuntosPropios.setFont(new Font("Tahoma", Font.BOLD, 12));
		}
		return lblMisAsuntosPropios;
	}

	public JTable getTablaMisAsuntosPropios() {
		if (tablaMisAsuntosPropios == null) {
			tablaMisAsuntosPropios = new JTable();
			tablaMisAsuntosPropios.setSelectionMode(ListSelectionModel.SINGLE_SELECTION);
		}
		return tablaMisAsuntosPropios;
	}

	private JScrollPane getScrollPaneMisAsuntosPropios() {
		if (scrollPaneMisAsuntosPropios == null) {
			scrollPaneMisAsuntosPropios = new JScrollPane();
			scrollPaneMisAsuntosPropios.setViewportView(getTablaMisAsuntosPropios());
		}
		return scrollPaneMisAsuntosPropios;
	}

	private JLabel getLblInvalidados() {
		if (lblInvalidados == null) {
			lblInvalidados = new JLabel("Turnos/tareas invalidados y conflictos:");
			lblInvalidados.setFont(new Font("Tahoma", Font.BOLD, 12));
		}
		return lblInvalidados;
	}

	public JTable getTablaInvalidados() {
		if (tablaInvalidados == null) {
			tablaInvalidados = new JTable();
			tablaInvalidados.setSelectionMode(ListSelectionModel.SINGLE_SELECTION);
		}
		return tablaInvalidados;
	}

	private JScrollPane getScrollPaneInvalidados() {
		if (scrollPaneInvalidados == null) {
			scrollPaneInvalidados = new JScrollPane();
			scrollPaneInvalidados.setViewportView(getTablaInvalidados());
		}
		return scrollPaneInvalidados;
	}

	public JLabel getLblDiasDisponiblesTexto() {
		if (lblDiasDisponiblesTexto == null) {
			lblDiasDisponiblesTexto = new JLabel("Días disponibles (" + anioVisualizado + "):");
			lblDiasDisponiblesTexto.setFont(new Font("Tahoma", Font.BOLD, 12));
		}
		return lblDiasDisponiblesTexto;
	}

	public int getAnioVisualizado() {
		return anioVisualizado;
	}

	public void setAnioVisualizado(int anio) {
		this.anioVisualizado = anio;
		refrescarVistaEmpleado();
	}

	public JLabel getLblDiasDisponiblesValor() {
		if (lblDiasDisponiblesValor == null) {
			lblDiasDisponiblesValor = new JLabel(
					GestionAsuntosPropios.MAX_DIAS_ASUNTOS_PROPIOS + " / " + GestionAsuntosPropios.MAX_DIAS_ASUNTOS_PROPIOS);
			lblDiasDisponiblesValor.setFont(new Font("Tahoma", Font.BOLD, 12));
			lblDiasDisponiblesValor.setForeground(new Color(0, 102, 204));
		}
		return lblDiasDisponiblesValor;
	}

	private JLabel getLblEnSeleccionTexto() {
		if (lblEnSeleccionTexto == null) {
			lblEnSeleccionTexto = new JLabel("En selección:");
			lblEnSeleccionTexto.setFont(new Font("Tahoma", Font.BOLD, 12));
		}
		return lblEnSeleccionTexto;
	}

	public JLabel getLblEnSeleccionValor() {
		if (lblEnSeleccionValor == null) {
			lblEnSeleccionValor = new JLabel("0");
			lblEnSeleccionValor.setFont(new Font("Tahoma", Font.BOLD, 12));
			lblEnSeleccionValor.setForeground(new Color(0, 102, 204));
		}
		return lblEnSeleccionValor;
	}

	public JButton getBtnAtras() {
		if (btnAtras == null) {
			btnAtras = new JButton("Atrás");
			btnAtras.setPreferredSize(new Dimension(100, 30));
			btnAtras.addActionListener(new ActionListener() {
				@Override
				public void actionPerformed(ActionEvent e) {
					cerrarYVolver();
				}
			});
		}
		return btnAtras;
	}

	public JButton getBtnConfirmarAsuntosPropios() {
		if (btnConfirmarAsuntosPropios == null) {
			btnConfirmarAsuntosPropios = new JButton("Confirmar Asuntos Propios");
			btnConfirmarAsuntosPropios.setPreferredSize(new Dimension(200, 30));
		}
		return btnConfirmarAsuntosPropios;
	}

	private void inicializarTablasYEventos() {
		modeloDiasSeleccionados = new DefaultTableModel(new Object[] { "Fecha", "Día semana" }, 0) {
			private static final long serialVersionUID = 1L;

			@Override
			public boolean isCellEditable(int row, int column) {
				return false;
			}
		};
		getTablaDiasSeleccionados().setModel(modeloDiasSeleccionados);

		modeloMisAsuntosPropios = new DefaultTableModel(new Object[] { "Fecha", "Día", "Estado" }, 0) {
			private static final long serialVersionUID = 1L;

			@Override
			public boolean isCellEditable(int row, int column) {
				return false;
			}
		};
		getTablaMisAsuntosPropios().setModel(modeloMisAsuntosPropios);
		configurarColumnasCompactas(getTablaMisAsuntosPropios(), 90, 95);

		modeloInvalidados = new DefaultTableModel(new Object[] { "Fecha", "Tipo", "Detalle" }, 0) {
			private static final long serialVersionUID = 1L;

			@Override
			public boolean isCellEditable(int row, int column) {
				return false;
			}
		};
		getTablaInvalidados().setModel(modeloInvalidados);
		configurarColumnasCompactas(getTablaInvalidados(), 90, 75);
		getTablaInvalidados().getColumnModel().getColumn(2).setCellRenderer(new MultiLineCellRenderer());

		getScrollPaneInvalidados().getViewport().addComponentListener(new ComponentAdapter() {
			@Override
			public void componentResized(ComponentEvent e) {
				ajustarAlturasTablaInvalidados();
			}
		});

		addWindowListener(new WindowAdapter() {
			@Override
			public void windowClosing(WindowEvent e) {
				if (vp != null) {
					vp.setVisible(true);
				}
			}
		});

		getBtnSeleccionarDia().addActionListener(e -> SwingUtil.exceptionWrapper(() -> abrirDialogoCalendario()));
		getBtnAnadir().addActionListener(e -> SwingUtil.exceptionWrapper(() -> anadirDiaSeleccionado()));
		getBtnQuitar().addActionListener(e -> SwingUtil.exceptionWrapper(() -> quitarDiaSeleccionado()));
		getBtnLimpiar().addActionListener(e -> SwingUtil.exceptionWrapper(() -> limpiarDiasSeleccionados()));
		getBtnConfirmarAsuntosPropios().addActionListener(e -> SwingUtil.exceptionWrapper(() -> confirmarAsuntosPropios()));

		cargarEmpleadoActual();
	}

	private void configurarColumnasCompactas(JTable tabla, int anchoCol0, int anchoCol1) {
		tabla.setAutoResizeMode(JTable.AUTO_RESIZE_LAST_COLUMN);
		TableColumn col0 = tabla.getColumnModel().getColumn(0);
		col0.setMinWidth(85);
		col0.setPreferredWidth(anchoCol0);
		col0.setMaxWidth(110);

		TableColumn col1 = tabla.getColumnModel().getColumn(1);
		col1.setMinWidth(65);
		col1.setPreferredWidth(anchoCol1);
		col1.setMaxWidth(115);
	}

	private void cargarEmpleadoActual() {
		this.empleadoActual = null;
		try {
			if (dniEmpleadoInicial != null && !dniEmpleadoInicial.isBlank()) {
				List<EmpleadoNoDeportivo> empleados = gestionAsuntosPropios.obtenerEmpleadosNoDeportivos();
				for (EmpleadoNoDeportivo emp : empleados) {
					if (dniEmpleadoInicial.equalsIgnoreCase(emp.getDni())) {
						this.empleadoActual = emp;
						break;
					}
				}
			}

			if (empleadoActual != null) {
				getTxtEmpleado().setText(empleadoActual.getNombre() + " " + empleadoActual.getApellido());
			} else if (vp != null && vp.getUsuarioAutenticado() != null) {
				getTxtEmpleado().setText(vp.getUsuarioAutenticado().getName());
			} else {
				getTxtEmpleado().setText("");
			}

			refrescarVistaEmpleado();
		} catch (SQLException ex) {
			throw new UnexpectedException(ex);
		}
	}

	private void abrirDialogoCalendario() {
		if (empleadoActual == null) {
			throw new ApplicationException("No se ha podido identificar al empleado no deportivo autenticado.");
		}

		try {
			String dni = empleadoActual.getDni();
			List<HorarioPeriodico> periodicos = gestionAsuntosPropios.obtenerHorariosPeriodicos(dni);
			List<HorarioEspecifico> especificos = gestionAsuntosPropios.obtenerHorariosEspecificos(dni);
			List<TareaMantenimiento> tareas = gestionAsuntosPropios.obtenerTareasEmpleado(dni);
			List<AsuntoPropioEmpleado> confirmados = gestionAsuntosPropios.obtenerAsuntosPropiosConfirmados(dni);
			List<VacacionEmpleado> vacacionesConfirmadas = gestionAsuntosPropios.obtenerVacacionesConfirmadas(dni);

			Set<String> fechasNoDisponibles = new HashSet<>();
			Set<LocalDate> fechasAsuntosPropios = new HashSet<>();
			Map<Integer, Integer> diasUsadosPorAnio = new HashMap<>();

			for (AsuntoPropioEmpleado ap : confirmados) {
				fechasNoDisponibles.add(ap.getFecha());
				LocalDate f = LocalDate.parse(ap.getFecha());
				fechasAsuntosPropios.add(f);
				diasUsadosPorAnio.put(f.getYear(), diasUsadosPorAnio.getOrDefault(f.getYear(), 0) + 1);
			}
			for (AsuntoPropioEmpleado ap : diasEnSeleccion) {
				fechasNoDisponibles.add(ap.getFecha());
				LocalDate f = LocalDate.parse(ap.getFecha());
				fechasAsuntosPropios.add(f);
				diasUsadosPorAnio.put(f.getYear(), diasUsadosPorAnio.getOrDefault(f.getYear(), 0) + 1);
			}
			for (VacacionEmpleado v : vacacionesConfirmadas) {
				fechasNoDisponibles.add(v.getFecha());
			}

			JCalendar calendario = new JCalendar();
			if (!SIN_FECHA.equals(getTxtFecha().getText())) {
				LocalDate fActual = LocalDate.parse(getTxtFecha().getText());
				Date dActual = Date.from(fActual.atStartOfDay(ZoneId.systemDefault()).toInstant());
				calendario.setDate(dActual);
			}

			IDateEvaluator evaluador = new IDateEvaluator() {
				@Override
				public boolean isSpecial(Date date) {
					return !isInvalid(date);
				}

				@Override
				public Color getSpecialForegroundColor() {
					return new Color(0, 102, 51);
				}

				@Override
				public Color getSpecialBackroundColor() {
					return new Color(225, 245, 230);
				}

				@Override
				public String getSpecialTooltip() {
					return "Día disponible para asuntos propios";
				}

				@Override
				public boolean isInvalid(Date date) {
					if (date == null) {
						return true;
					}
					LocalDate f = date.toInstant().atZone(ZoneId.systemDefault()).toLocalDate();
					if (f.isBefore(LocalDate.now())) {
						return true;
					}
					if (fechasNoDisponibles.contains(f.toString())) {
						return true;
					}
					if (gestionAsuntosPropios.esConsecutivoConAlguno(f, fechasAsuntosPropios)) {
						return true;
					}
					if (diasUsadosPorAnio.getOrDefault(f.getYear(), 0) >= GestionAsuntosPropios.MAX_DIAS_ASUNTOS_PROPIOS) {
						return true;
					}
					return !gestionAsuntosPropios.tieneTurnosOTareasEnFecha(f, periodicos, especificos, tareas);
				}

				@Override
				public Color getInvalidForegroundColor() {
					return Color.LIGHT_GRAY;
				}

				@Override
				public Color getInvalidBackroundColor() {
					return null;
				}

				@Override
				public String getInvalidTooltip() {
					return "Día no disponible (sin turnos/tareas, consecutivo a otro asunto propio, ya usado o cupo anual completo)";
				}
			};

			calendario.getDayChooser().addDateEvaluator(evaluador);
			calendario.setCalendar(calendario.getCalendar());

			int opcion = JOptionPane.showConfirmDialog(
					this,
					calendario,
					"Selecciona un día de asuntos propios (no consecutivo)",
					JOptionPane.OK_CANCEL_OPTION,
					JOptionPane.PLAIN_MESSAGE);

			if (opcion == JOptionPane.OK_OPTION) {
				Date fecha = calendario.getDate();
				LocalDate fechaLocal = fecha.toInstant().atZone(ZoneId.systemDefault()).toLocalDate();
				if (evaluador.isInvalid(fecha)) {
					if (gestionAsuntosPropios.esConsecutivoConAlguno(fechaLocal, fechasAsuntosPropios)) {
						throw new ApplicationException(
								"Los días de asuntos propios no pueden ser consecutivos: el día " + fechaLocal
										+ " es adyacente a otro día de asuntos propios.");
					}
					if (diasUsadosPorAnio.getOrDefault(fechaLocal.getYear(), 0) >= GestionAsuntosPropios.MAX_DIAS_ASUNTOS_PROPIOS) {
						throw new ApplicationException(
								"Ya has completado el máximo anual de " + GestionAsuntosPropios.MAX_DIAS_ASUNTOS_PROPIOS
										+ " días de asuntos propios en " + fechaLocal.getYear() + ".");
					}
					throw new ApplicationException(
							"El día seleccionado no está disponible: solo pueden escogerse días futuros con turnos o tareas asignados que no coincidan con vacaciones ni asuntos propios.");
				}
				SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
				getTxtFecha().setText(sdf.format(fecha));
				this.anioVisualizado = fechaLocal.getYear();
				refrescarVistaEmpleado();
			}
		} catch (SQLException ex) {
			throw new UnexpectedException(ex);
		}
	}

	public void anadirDiaSeleccionado() {
		if (empleadoActual == null) {
			throw new ApplicationException("No se ha podido identificar al empleado no deportivo autenticado.");
		}

		String fecha = getTxtFecha().getText();
		try {
			AsuntoPropioEmpleado nuevoDia = gestionAsuntosPropios.validarYCrearDiaAsuntoPropio(
					empleadoActual.getDni(), fecha, diasEnSeleccion);

			diasEnSeleccion.add(nuevoDia);
			Collections.sort(diasEnSeleccion, new Comparator<AsuntoPropioEmpleado>() {
				@Override
				public int compare(AsuntoPropioEmpleado a1, AsuntoPropioEmpleado a2) {
					return a1.getFecha().compareTo(a2.getFecha());
				}
			});

			this.anioVisualizado = LocalDate.parse(fecha).getYear();
			getTxtFecha().setText(SIN_FECHA);
			refrescarVistaEmpleado();
		} catch (SQLException ex) {
			throw new UnexpectedException(ex);
		}
	}

	public void quitarDiaSeleccionado() {
		int fila = getTablaDiasSeleccionados().getSelectedRow();
		if (fila == -1) {
			throw new ApplicationException("Debe seleccionar un día de la tabla 'Días seleccionados' para quitarlo.");
		}
		diasEnSeleccion.remove(fila);
		refrescarVistaEmpleado();
	}

	public void limpiarDiasSeleccionados() {
		diasEnSeleccion.clear();
		refrescarVistaEmpleado();
	}

	public void confirmarAsuntosPropios() {
		if (empleadoActual == null) {
			throw new ApplicationException("No se ha podido identificar al empleado no deportivo autenticado.");
		}
		if (diasEnSeleccion.isEmpty()) {
			throw new ApplicationException("Debe añadir al menos un día a 'Días seleccionados' antes de confirmar.");
		}

		try {
			int numConfirmados = diasEnSeleccion.size();
			gestionAsuntosPropios.confirmarAsuntosPropios(empleadoActual, new ArrayList<>(diasEnSeleccion));
			GestionLogSesion.registrarAccion(
					"Confirmación de asuntos propios (empleado=" + empleadoActual.getDni() + ", dias=" + numConfirmados + ")");

			diasEnSeleccion.clear();
			getTxtFecha().setText(SIN_FECHA);
			refrescarVistaEmpleado();

			JOptionPane.showMessageDialog(
					this,
					"Días de asuntos propios confirmados con éxito. Los turnos y tareas afectados han quedado invalidados.",
					"Éxito",
					JOptionPane.INFORMATION_MESSAGE);
		} catch (SQLException ex) {
			throw new UnexpectedException(ex);
		}
	}

	public void refrescarVistaEmpleado() {
		modeloDiasSeleccionados.setRowCount(0);
		modeloMisAsuntosPropios.setRowCount(0);
		modeloInvalidados.setRowCount(0);

		for (AsuntoPropioEmpleado ap : diasEnSeleccion) {
			modeloDiasSeleccionados.addRow(new Object[] { ap.getFecha(), ap.getDiaSemana() });
		}
		getLblEnSeleccionValor().setText(String.valueOf(diasEnSeleccion.size()));
		getLblDiasDisponiblesTexto().setText("Días disponibles (" + anioVisualizado + "):");

		if (empleadoActual == null) {
			getLblDiasDisponiblesValor().setText(
					GestionAsuntosPropios.MAX_DIAS_ASUNTOS_PROPIOS + " / " + GestionAsuntosPropios.MAX_DIAS_ASUNTOS_PROPIOS);
			return;
		}

		try {
			String dni = empleadoActual.getDni();
			List<AsuntoPropioEmpleado> confirmados = gestionAsuntosPropios.obtenerAsuntosPropiosConfirmados(dni);
			for (AsuntoPropioEmpleado ap : confirmados) {
				modeloMisAsuntosPropios.addRow(new Object[] { ap.getFecha(), ap.getDiaSemana(), ap.getEstado() });
			}

			int confirmadosAnio = gestionAsuntosPropios.contarAsuntosPropiosEnAnio(confirmados, anioVisualizado);
			int disponibles = Math.max(0, GestionAsuntosPropios.MAX_DIAS_ASUNTOS_PROPIOS - confirmadosAnio);
			getLblDiasDisponiblesValor().setText(disponibles + " / " + GestionAsuntosPropios.MAX_DIAS_ASUNTOS_PROPIOS);

			List<ElementoInvalidadoAsuntoPropio> invalidados = gestionAsuntosPropios.obtenerVistaPreviaInvalidados(
					empleadoActual, diasEnSeleccion);
			for (ElementoInvalidadoAsuntoPropio inv : invalidados) {
				modeloInvalidados.addRow(new Object[] { inv.getFecha(), inv.getTipo(), inv.getDetalle() });
			}

			SwingUtilities.invokeLater(this::ajustarAlturasTablaInvalidados);
		} catch (SQLException ex) {
			throw new UnexpectedException(ex);
		}
	}

	private void ajustarAlturasTablaInvalidados() {
		JTable tabla = getTablaInvalidados();
		int filas = tabla.getRowCount();
		if (filas == 0) {
			return;
		}
		TableColumn colDetalle = tabla.getColumnModel().getColumn(2);
		int anchoDetalle = colDetalle.getWidth();
		if (anchoDetalle <= 0) {
			anchoDetalle = 420;
		}

		TableCellRenderer renderer = colDetalle.getCellRenderer();
		if (renderer == null) {
			return;
		}

		for (int fila = 0; fila < filas; fila++) {
			Component comp = tabla.prepareRenderer(renderer, fila, 2);
			comp.setSize(anchoDetalle, Short.MAX_VALUE);
			int alto = Math.max(22, comp.getPreferredSize().height);
			if (tabla.getRowHeight(fila) != alto) {
				tabla.setRowHeight(fila, alto);
			}
		}
	}

	private void cerrarYVolver() {
		dispose();
		if (vp != null) {
			vp.setVisible(true);
		}
	}

	private static class MultiLineCellRenderer extends JTextArea implements TableCellRenderer {

		private static final long serialVersionUID = 1L;

		public MultiLineCellRenderer() {
			setLineWrap(true);
			setWrapStyleWord(true);
			setOpaque(true);
			setBorder(new EmptyBorder(3, 5, 3, 5));
		}

		@Override
		public Component getTableCellRendererComponent(JTable table, Object value, boolean isSelected,
				boolean hasFocus, int row, int column) {
			String texto = value == null ? "" : value.toString();
			setText(texto);
			setToolTipText(texto);
			setFont(table.getFont());

			if (isSelected) {
				setForeground(table.getSelectionForeground());
				setBackground(table.getSelectionBackground());
			} else {
				setForeground(table.getForeground());
				Color alt = UIManager.getColor("Table.alternateRowColor");
				if (alt != null && row % 2 == 1) {
					setBackground(alt);
				} else {
					setBackground(table.getBackground());
				}
			}

			int colWidth = table.getColumnModel().getColumn(column).getWidth();
			if (colWidth <= 0) {
				colWidth = 420;
			}
			setSize(colWidth, Short.MAX_VALUE);
			return this;
		}
	}
}
