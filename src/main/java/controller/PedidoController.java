package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.text.SimpleDateFormat;

import java.util.List;

import dao.PedidoDAO;
import dao.ProductoDAO;
import model.Pedido;
import model.PedidoDetalle;
import model.Producto;

@WebServlet("/PedidoController")
public class PedidoController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private PedidoDAO pedidoDAO;
    private ProductoDAO productoDAO;
    
    public PedidoController() {
        super();
        pedidoDAO = new PedidoDAO();
        productoDAO = new ProductoDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        
        if (action != null) {
            switch (action) {
                case "listar":
                    listarPedidos(request, response);
                    break;
                case "ver":
                    verPedido(request, response);
                    break;
                case "eliminar":
                    eliminarPedido(request, response);
                    break;
                default:
                    response.sendRedirect("guiVenta.jsp");
            }
        } else {
            response.sendRedirect("guiVenta.jsp");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        
        if (action != null && action.equals("guardar")) {
            guardarPedido(request, response);
        } else {
            response.sendRedirect("guiModuloVenta.jsp");
        }
    }
    
    private void guardarPedido(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            Pedido pedido = new Pedido();
            pedido.setSerie("B001");
            pedido.setNumero(pedidoDAO.generarNumeroPedido());
            pedido.setNombreCliente(request.getParameter("cliente"));
            pedido.setDniCliente(request.getParameter("dni"));
            
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            pedido.setFechaEmision(sdf.parse(request.getParameter("fecha")));
            
            double subtotal = Double.parseDouble(request.getParameter("subtotal"));
            double igv = Double.parseDouble(request.getParameter("igv"));
            double total = Double.parseDouble(request.getParameter("total"));
            
            pedido.setSubtotal(subtotal);
            pedido.setIgv(igv);
            pedido.setTotal(total);
            
            int idPedido = pedidoDAO.insertarPedido(pedido);
            
            if (idPedido > 0) {
                String[] productos = request.getParameterValues("producto[]");
                String[] cantidades = request.getParameterValues("cantidad[]");
                String[] precios = request.getParameterValues("precio[]");
                
                if (productos != null) {
                    for (int i = 0; i < productos.length; i++) {
                        PedidoDetalle detalle = new PedidoDetalle();
                        detalle.setIdPedido(idPedido);
                        
                        List<Producto> listaProductos = productoDAO.buscarProductos(productos[i]);
                        if (!listaProductos.isEmpty()) {
                            Producto p = listaProductos.get(0);
                            detalle.setIdProducto(p.getIdProducto());
                            detalle.setNombreProducto(p.getNombre());
                            
                            int cantidad = Integer.parseInt(cantidades[i]);
                            productoDAO.actualizarStock(p.getIdProducto(), cantidad);
                        }
                        
                        detalle.setCantidad(Integer.parseInt(cantidades[i]));
                        detalle.setPrecioUnitario(Double.parseDouble(precios[i]));
                        detalle.setSubtotal(detalle.getCantidad() * detalle.getPrecioUnitario());
                        
                        pedidoDAO.insertarDetallePedido(detalle);
                    }
                }
                
                response.sendRedirect("guiVenta.jsp?success=true&id=" + idPedido);
            } else {
                response.sendRedirect("guiModuloVenta.jsp?error=true");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("guiModuloVenta.jsp?error=true&mensaje=" + e.getMessage());
        }
    }
    
    private void listarPedidos(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Pedido> pedidos = pedidoDAO.listarPedidos();
        request.setAttribute("pedidos", pedidos);
        request.getRequestDispatcher("guiVenta.jsp").forward(request, response);
    }
    
    private void verPedido(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Pedido pedido = pedidoDAO.obtenerPedidoPorId(id);
        
        if (pedido != null) {
            request.setAttribute("pedido", pedido);
            request.getRequestDispatcher("guiDetallePedido.jsp").forward(request, response);
        } else {
            response.sendRedirect("guiVenta.jsp?error=pedido_no_encontrado");
        }
    }
    
    private void eliminarPedido(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            
            boolean exito = pedidoDAO.anularPedido(id);
            
            if (exito) {
                response.sendRedirect("guiVenta.jsp?success=anulado&id=" + id);
            } else {
                response.sendRedirect("guiVenta.jsp?error=anular");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("guiVenta.jsp?error=anular&mensaje=" + e.getMessage());
        }
    }
}