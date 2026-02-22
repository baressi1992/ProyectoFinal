package model;

import java.util.Date;

public class Producto {
    private int idProducto;
    private String sku;
    private String nombre;
    private double precioTotal;
    private double precioUnidad;
    private int stock;
    private Date fechaCompra;
    private Date fechaCaducidad;
    private int idProveedor;
    private String nombreProveedor;
    
    // Constructores
    public Producto() {}
    
    public Producto(int idProducto, String sku, String nombre, double precioTotal, double precioUnidad, 
                    int stock, Date fechaCompra, Date fechaCaducidad, int idProveedor) {
        this.idProducto = idProducto;
        this.sku = sku;
        this.nombre = nombre;
        this.precioTotal = precioTotal;
        this.precioUnidad = precioUnidad;
        this.stock = stock;
        this.fechaCompra = fechaCompra;
        this.fechaCaducidad = fechaCaducidad;
        this.idProveedor = idProveedor;
    }
    
    // Getters y setters
    public int getIdProducto() {
        return idProducto;
    }
    public void setIdProducto(int idProducto) {
        this.idProducto = idProducto;
    }
    
    public String getSku() {
        return sku;
    }
    public void setSku(String sku) {
        this.sku = sku;
    }
    
    public String getNombre() {
        return nombre;
    }
    public void setNombre(String nombre) {
        this.nombre = nombre;
    }
    
    public double getPrecioTotal() {
        return precioTotal;
    }
    public void setPrecioTotal(double precioTotal) {
        this.precioTotal = precioTotal;
    }
    
    public double getPrecioUnidad() {
        return precioUnidad;
    }
    public void setPrecioUnidad(double precioUnidad) {
        this.precioUnidad = precioUnidad;
    }
    
    public int getStock() {
        return stock;
    }
    public void setStock(int stock) {
        this.stock = stock;
    }
    
    public Date getFechaCompra() {
        return fechaCompra;
    }
    public void setFechaCompra(Date fechaCompra) {
        this.fechaCompra = fechaCompra;
    }
    
    public Date getFechaCaducidad() {
        return fechaCaducidad;
    }
    public void setFechaCaducidad(Date fechaCaducidad) {
        this.fechaCaducidad = fechaCaducidad;
    }
    
    public int getIdProveedor() {
        return idProveedor;
    }
    public void setIdProveedor(int idProveedor) {
        this.idProveedor = idProveedor;
    }
    
    public String getNombreProveedor() {
        return nombreProveedor;
    }
    public void setNombreProveedor(String nombreProveedor) {
        this.nombreProveedor = nombreProveedor;
    }
}