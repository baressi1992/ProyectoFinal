package model;

import java.util.Date;
import java.util.List;

public class Pedido {
    private int idPedido;
    private String serie;
    private String numero;
    private String nombreCliente;
    private String dniCliente;
    private Date fechaEmision;
    private double subtotal;
    private double igv;
    private double total;
    private String estado;
    private Date creadoEn;
    private List<PedidoDetalle> detalles;
    
    // Constructor
    public Pedido() {}
    
    // Getters y Setters
    public int getIdPedido() {
        return idPedido;
    }
    public void setIdPedido(int idPedido) {
        this.idPedido = idPedido;
    }
    
    public String getSerie() {
        return serie;
    }
    public void setSerie(String serie) {
        this.serie = serie;
    }
    
    public String getNumero() {
        return numero;
    }
    public void setNumero(String numero) {
        this.numero = numero;
    }
    
    public String getNombreCliente() {
        return nombreCliente;
    }
    public void setNombreCliente(String nombreCliente) {
        this.nombreCliente = nombreCliente;
    }
    
    public String getDniCliente() {
        return dniCliente;
    }
    public void setDniCliente(String dniCliente) {
        this.dniCliente = dniCliente;
    }
    
    public Date getFechaEmision() {
        return fechaEmision;
    }
    public void setFechaEmision(Date fechaEmision) {
        this.fechaEmision = fechaEmision;
    }
    
    public double getSubtotal() {
        //return subtotal;
    	return total / 1.18;
    }
    public void setSubtotal(double subtotal) {
        this.subtotal = subtotal;
    }
    
    public double getIgv() {
       // return igv;
    	return total - getSubtotal();
    }
    public void setIgv(double igv) {
        this.igv = igv;
    }
    
    public double getTotal() {
        return total;
    }
    public void setTotal(double total) {
        this.total = total;
    }
    
    public String getEstado() {
        return estado;
    }
    public void setEstado(String estado) {
        this.estado = estado;
    }
    
    public Date getCreadoEn() {
        return creadoEn;
    }
    public void setCreadoEn(Date creadoEn) {
        this.creadoEn = creadoEn;
    }
    
    public List<PedidoDetalle> getDetalles() {
        return detalles;
    }
    public void setDetalles(List<PedidoDetalle> detalles) {
        this.detalles = detalles;
    }
}