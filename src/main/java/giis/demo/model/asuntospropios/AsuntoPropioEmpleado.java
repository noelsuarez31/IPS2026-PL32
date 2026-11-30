package giis.demo.model.asuntospropios;

public class AsuntoPropioEmpleado {

	private int idAsuntoPropio;
	private String dniEmpleado;
	private String fecha;
	private String diaSemana;
	private String estado;

	public AsuntoPropioEmpleado(int idAsuntoPropio, String dniEmpleado, String fecha, String diaSemana, String estado) {
		this.idAsuntoPropio = idAsuntoPropio;
		this.dniEmpleado = dniEmpleado;
		this.fecha = fecha;
		this.diaSemana = diaSemana;
		this.estado = estado;
	}

	public int getIdAsuntoPropio() {
		return idAsuntoPropio;
	}

	public void setIdAsuntoPropio(int idAsuntoPropio) {
		this.idAsuntoPropio = idAsuntoPropio;
	}

	public String getDniEmpleado() {
		return dniEmpleado;
	}

	public void setDniEmpleado(String dniEmpleado) {
		this.dniEmpleado = dniEmpleado;
	}

	public String getFecha() {
		return fecha;
	}

	public void setFecha(String fecha) {
		this.fecha = fecha;
	}

	public String getDiaSemana() {
		return diaSemana;
	}

	public void setDiaSemana(String diaSemana) {
		this.diaSemana = diaSemana;
	}

	public String getEstado() {
		return estado;
	}

	public void setEstado(String estado) {
		this.estado = estado;
	}
}
