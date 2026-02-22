package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import connection.ConexionMySQL;
import model.Producto;

public class ProductoDAO {
    
    public boolean insertarProducto(Producto producto) {
        String sql = "INSERT INTO productos (sku, nombre, precio_total, precio_unidad, stock, fecha_compra, fecha_caducidad, id_proveedor) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection con = ConexionMySQL.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, producto.getSku());
            ps.setString(2, producto.getNombre());
            ps.setDouble(3, producto.getPrecioTotal());
            ps.setDouble(4, producto.getPrecioUnidad());
            ps.setInt(5, producto.getStock());
            ps.setDate(6, new java.sql.Date(producto.getFechaCompra().getTime()));
            ps.setDate(7, new java.sql.Date(producto.getFechaCaducidad().getTime()));
            ps.setInt(8, producto.getIdProveedor());
            
            return ps.executeUpdate() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public List<Producto> listarProductos() {
        List<Producto> lista = new ArrayList<>();
        String sql = "SELECT p.*, pr.nombre as nombre_proveedor FROM productos p LEFT JOIN proveedores pr ON p.id_proveedor = pr.id_proveedor ORDER BY p.id_producto DESC";
        
        try (Connection con = ConexionMySQL.obtenerConexion();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            
            while (rs.next()) {
                Producto p = new Producto();
                p.setIdProducto(rs.getInt("id_producto"));
                p.setSku(rs.getString("sku"));
                p.setNombre(rs.getString("nombre"));
                p.setPrecioTotal(rs.getDouble("precio_total"));
                p.setPrecioUnidad(rs.getDouble("precio_unidad"));
                p.setStock(rs.getInt("stock"));
                p.setFechaCompra(rs.getDate("fecha_compra"));
                p.setFechaCaducidad(rs.getDate("fecha_caducidad"));
                p.setIdProveedor(rs.getInt("id_proveedor"));
                p.setNombreProveedor(rs.getString("nombre_proveedor"));
                lista.add(p);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return lista;
    }
    
    public Producto obtenerProductoPorId(int id) {
        String sql = "SELECT p.*, pr.nombre as nombre_proveedor FROM productos p LEFT JOIN proveedores pr ON p.id_proveedor = pr.id_proveedor WHERE p.id_producto = ?";
        Producto p = null;
        
        try (Connection con = ConexionMySQL.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                p = new Producto();
                p.setIdProducto(rs.getInt("id_producto"));
                p.setSku(rs.getString("sku"));
                p.setNombre(rs.getString("nombre"));
                p.setPrecioTotal(rs.getDouble("precio_total"));
                p.setPrecioUnidad(rs.getDouble("precio_unidad"));
                p.setStock(rs.getInt("stock"));
                p.setFechaCompra(rs.getDate("fecha_compra"));
                p.setFechaCaducidad(rs.getDate("fecha_caducidad"));
                p.setIdProveedor(rs.getInt("id_proveedor"));
                p.setNombreProveedor(rs.getString("nombre_proveedor"));
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return p;
    }
    
    public boolean actualizarProducto(Producto producto) {
        String sql = "UPDATE productos SET sku = ?, nombre = ?, precio_total = ?, precio_unidad = ?, stock = ?, fecha_compra = ?, fecha_caducidad = ?, id_proveedor = ? WHERE id_producto = ?";
        
        try (Connection con = ConexionMySQL.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, producto.getSku());
            ps.setString(2, producto.getNombre());
            ps.setDouble(3, producto.getPrecioTotal());
            ps.setDouble(4, producto.getPrecioUnidad());
            ps.setInt(5, producto.getStock());
            ps.setDate(6, new java.sql.Date(producto.getFechaCompra().getTime()));
            ps.setDate(7, new java.sql.Date(producto.getFechaCaducidad().getTime()));
            ps.setInt(8, producto.getIdProveedor());
            ps.setInt(9, producto.getIdProducto());
            
            return ps.executeUpdate() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean eliminarProducto(int id) {
        String sql = "DELETE FROM productos WHERE id_producto = ?";
        
        try (Connection con = ConexionMySQL.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public List<Producto> buscarProductos(String criterio) {
        List<Producto> lista = new ArrayList<>();
        String sql = "SELECT p.*, pr.nombre as nombre_proveedor FROM productos p LEFT JOIN proveedores pr ON p.id_proveedor = pr.id_proveedor WHERE p.nombre LIKE ? OR p.sku LIKE ? ORDER BY p.nombre";
        
        try (Connection con = ConexionMySQL.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, "%" + criterio + "%");
            ps.setString(2, "%" + criterio + "%");
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Producto p = new Producto();
                p.setIdProducto(rs.getInt("id_producto"));
                p.setSku(rs.getString("sku"));
                p.setNombre(rs.getString("nombre"));
                p.setPrecioTotal(rs.getDouble("precio_total"));
                p.setPrecioUnidad(rs.getDouble("precio_unidad"));
                p.setStock(rs.getInt("stock"));
                p.setFechaCompra(rs.getDate("fecha_compra"));
                p.setFechaCaducidad(rs.getDate("fecha_caducidad"));
                p.setIdProveedor(rs.getInt("id_proveedor"));
                p.setNombreProveedor(rs.getString("nombre_proveedor"));
                lista.add(p);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return lista;
    }
    
    public boolean actualizarStock(int idProducto, int cantidad) {
        String sql = "UPDATE productos SET stock = stock - ? WHERE id_producto = ? AND stock >= ?";
        
        try (Connection con = ConexionMySQL.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, cantidad);
            ps.setInt(2, idProducto);
            ps.setInt(3, cantidad);
            
            return ps.executeUpdate() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}