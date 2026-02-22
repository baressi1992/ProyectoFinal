package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import connection.ConexionMySQL;
import model.Pedido;
import model.PedidoDetalle;

public class PedidoDAO {
    
    public int insertarPedido(Pedido pedido) {
        String sql = "INSERT INTO pedidos (serie, numero, nombre_cliente, dni_cliente, fecha_emision, total, estado) VALUES (?, ?, ?, ?, ?, ?, ?)";
        int idGenerado = 0;
        
        try (Connection con = ConexionMySQL.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            ps.setString(1, pedido.getSerie());
            ps.setString(2, pedido.getNumero());
            ps.setString(3, pedido.getNombreCliente());
            ps.setString(4, pedido.getDniCliente());
            ps.setDate(5, new java.sql.Date(pedido.getFechaEmision().getTime()));
            ps.setDouble(6, pedido.getTotal());
            ps.setString(7, "COMPLETADO");
            
            int filas = ps.executeUpdate();
            
            if (filas > 0) {
                ResultSet rs = ps.getGeneratedKeys();
                if (rs.next()) {
                    idGenerado = rs.getInt(1);
                }
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return idGenerado;
    }
    
    public boolean insertarDetallePedido(PedidoDetalle detalle) {
        String sql = "INSERT INTO pedido_detalle (id_pedido, id_producto, cantidad, precio_unitario, subtotal) VALUES (?, ?, ?, ?, ?)";
        
        try (Connection con = ConexionMySQL.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, detalle.getIdPedido());
            ps.setInt(2, detalle.getIdProducto());
            ps.setInt(3, detalle.getCantidad());
            ps.setDouble(4, detalle.getPrecioUnitario());
            ps.setDouble(5, detalle.getSubtotal());
            
            return ps.executeUpdate() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public List<Pedido> listarPedidos() {
        List<Pedido> lista = new ArrayList<>();
        String sql = "SELECT * FROM pedidos ORDER BY fecha_emision DESC";
        
        try (Connection con = ConexionMySQL.obtenerConexion();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            
            while (rs.next()) {
                Pedido p = new Pedido();
                p.setIdPedido(rs.getInt("id_pedido"));
                p.setSerie(rs.getString("serie"));
                p.setNumero(rs.getString("numero"));
                p.setNombreCliente(rs.getString("nombre_cliente"));
                p.setDniCliente(rs.getString("dni_cliente"));
                p.setFechaEmision(rs.getDate("fecha_emision"));
                p.setTotal(rs.getDouble("total"));
                p.setEstado(rs.getString("estado"));
                p.setCreadoEn(rs.getDate("creado_en"));
                lista.add(p);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return lista;
    }
    
    //prueba
    public List<Pedido> buscarPedidos(String busqueda, String fechaInicio, String fechaFin) {
        List<Pedido> lista = new ArrayList<>();
        StringBuilder sql = new StringBuilder(
            "SELECT * FROM pedidos WHERE 1=1"
        );

        if (busqueda != null && !busqueda.trim().isEmpty()) {
            sql.append(" AND (nombre_cliente LIKE ? OR dni_cliente LIKE ?)");
        }

        if (fechaInicio != null && !fechaInicio.isEmpty()) {
            sql.append(" AND fecha_emision >= ?");
        }

        if (fechaFin != null && !fechaFin.isEmpty()) {
            sql.append(" AND fecha_emision <= ?");
        }

        sql.append(" ORDER BY fecha_emision DESC");

        try (Connection con = ConexionMySQL.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql.toString())) {

            int index = 1;

            if (busqueda != null && !busqueda.trim().isEmpty()) {
                ps.setString(index++, "%" + busqueda + "%");
                ps.setString(index++, "%" + busqueda + "%");
            }

            if (fechaInicio != null && !fechaInicio.isEmpty()) {
                ps.setDate(index++, Date.valueOf(fechaInicio));
            }

            if (fechaFin != null && !fechaFin.isEmpty()) {
                ps.setDate(index++, Date.valueOf(fechaFin));
            }

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Pedido p = new Pedido();
                p.setIdPedido(rs.getInt("id_pedido"));
                p.setSerie(rs.getString("serie"));
                p.setNumero(rs.getString("numero"));
                p.setNombreCliente(rs.getString("nombre_cliente"));
                p.setDniCliente(rs.getString("dni_cliente"));
                p.setFechaEmision(rs.getDate("fecha_emision"));
                p.setTotal(rs.getDouble("total"));
                p.setEstado(rs.getString("estado"));
                p.setCreadoEn(rs.getDate("creado_en"));
                lista.add(p);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return lista;
    }
    
    //prueba
    
    public Pedido obtenerPedidoPorId(int id) {
        String sql = "SELECT p.*, pd.id_detalle, pd.id_producto, pd.cantidad, pd.precio_unitario, pd.subtotal, "
                   + "pr.nombre as nombre_producto FROM pedidos p "
                   + "LEFT JOIN pedido_detalle pd ON p.id_pedido = pd.id_pedido "
                   + "LEFT JOIN productos pr ON pd.id_producto = pr.id_producto "
                   + "WHERE p.id_pedido = ?";
        Pedido pedido = null;
        List<PedidoDetalle> detalles = new ArrayList<>();
        
        try (Connection con = ConexionMySQL.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                if (pedido == null) {
                    pedido = new Pedido();
                    pedido.setIdPedido(rs.getInt("id_pedido"));
                    pedido.setSerie(rs.getString("serie"));
                    pedido.setNumero(rs.getString("numero"));
                    pedido.setNombreCliente(rs.getString("nombre_cliente"));
                    pedido.setDniCliente(rs.getString("dni_cliente"));
                    pedido.setFechaEmision(rs.getDate("fecha_emision"));
                    pedido.setTotal(rs.getDouble("total"));
                    pedido.setEstado(rs.getString("estado"));
                    pedido.setCreadoEn(rs.getDate("creado_en"));
                }
                
                if (rs.getInt("id_detalle") > 0) {
                    PedidoDetalle detalle = new PedidoDetalle();
                    detalle.setIdDetalle(rs.getInt("id_detalle"));
                    detalle.setIdProducto(rs.getInt("id_producto"));
                    detalle.setNombreProducto(rs.getString("nombre_producto"));
                    detalle.setCantidad(rs.getInt("cantidad"));
                    detalle.setPrecioUnitario(rs.getDouble("precio_unitario"));
                    detalle.setSubtotal(rs.getDouble("subtotal"));
                    detalles.add(detalle);
                }
            }
            
            if (pedido != null) {
                pedido.setDetalles(detalles);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return pedido;
    }
    
    public String generarNumeroPedido() {
        String sql = "SELECT MAX(numero) as max_num FROM pedidos WHERE serie = 'B001'";
        String nuevoNumero = "000001";
        
        try (Connection con = ConexionMySQL.obtenerConexion();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            
            if (rs.next()) {
                String maxNum = rs.getString("max_num");
                if (maxNum != null) {
                    int num = Integer.parseInt(maxNum) + 1;
                    nuevoNumero = String.format("%06d", num);
                }
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return nuevoNumero;
    }
    
    public boolean anularPedido(int idPedido) {
        Connection conn = null;
        CallableStatement stmt = null;
        
        try {
            conn = ConexionMySQL.obtenerConexion();
            
            String sql = "{call AnularVentaRestaurarStock(?)}";
            stmt = conn.prepareCall(sql);
            stmt.setInt(1, idPedido);
            
            boolean tieneResultados = stmt.execute();
            
            if (tieneResultados) {
                ResultSet rs = stmt.getResultSet();
                if (rs.next()) {
                    int exito = rs.getInt("exito");
                    String mensaje = rs.getString("mensaje");
                    System.out.println("Anulación pedido " + idPedido + ": " + mensaje);
                    return exito == 1;
                }
            }
            
        } catch (ClassNotFoundException e) {
            System.err.println("Error: Driver no encontrado - " + e.getMessage());
            e.printStackTrace();
            return false;
        } catch (SQLException e) {
            System.err.println("Error SQL al anular pedido " + idPedido + ": " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            try {
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return false;
    }
}