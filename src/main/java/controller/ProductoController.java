package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;

import dao.ProductoDAO;
import model.Producto;

@WebServlet("/ProductoController")
public class ProductoController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ProductoDAO productoDAO;
    
    public ProductoController() {
        super();
        productoDAO = new ProductoDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        
        if (action != null) {
            switch (action) {
                case "editar":
                    mostrarFormularioEdicion(request, response);
                    break;
                case "eliminar":
                    eliminarProducto(request, response);
                    break;
                default:
                    response.sendRedirect("guiProducto.jsp");
            }
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        
        if (action != null && action.equals("guardar")) {
            guardarProducto(request, response);
        } else if (action != null && action.equals("actualizar")) {
            actualizarProducto(request, response);
        } else {
            guardarProducto(request, response);
        }
    }
    
    private void guardarProducto(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            Producto producto = new Producto();
            
            producto.setSku(request.getParameter("txtCodigo"));
            producto.setNombre(request.getParameter("txtNombre"));
            producto.setPrecioTotal(Double.parseDouble(request.getParameter("txtPrecioTotal")));
            producto.setPrecioUnidad(Double.parseDouble(request.getParameter("txtPrecioUnidad")));
            producto.setStock(Integer.parseInt(request.getParameter("txtStock")));
            
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            Date fechaCompra = sdf.parse(request.getParameter("dtFechaCompra"));
            Date fechaCaducidad = sdf.parse(request.getParameter("dtFechaCaducidad"));
            
            producto.setFechaCompra(fechaCompra);
            producto.setFechaCaducidad(fechaCaducidad);
            
            String proveedor = request.getParameter("cboProveedor");
            int idProveedor = obtenerIdProveedor(proveedor);
            producto.setIdProveedor(idProveedor);
            
            boolean exito = productoDAO.insertarProducto(producto);
            
            if (exito) {
                response.sendRedirect("guiProducto.jsp?success=true");
            } else {
                response.sendRedirect("guiInventario.jsp?error=true");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("guiInventario.jsp?error=true&mensaje=" + e.getMessage());
        }
    }
    
    private void actualizarProducto(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            Producto producto = new Producto();
            
            producto.setIdProducto(Integer.parseInt(request.getParameter("id")));
            producto.setSku(request.getParameter("txtCodigo"));
            producto.setNombre(request.getParameter("txtNombre"));
            producto.setPrecioTotal(Double.parseDouble(request.getParameter("txtPrecioTotal")));
            producto.setPrecioUnidad(Double.parseDouble(request.getParameter("txtPrecioUnidad")));
            producto.setStock(Integer.parseInt(request.getParameter("txtStock")));
            
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            Date fechaCompra = sdf.parse(request.getParameter("dtFechaCompra"));
            Date fechaCaducidad = sdf.parse(request.getParameter("dtFechaCaducidad"));
            
            producto.setFechaCompra(fechaCompra);
            producto.setFechaCaducidad(fechaCaducidad);
            
            String proveedor = request.getParameter("cboProveedor");
            int idProveedor = obtenerIdProveedor(proveedor);
            producto.setIdProveedor(idProveedor);
            
            boolean exito = productoDAO.actualizarProducto(producto);
            
            if (exito) {
                response.sendRedirect("guiProducto.jsp?success=true");
            } else {
                response.sendRedirect("guiProducto.jsp?error=true");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("guiProducto.jsp?error=true&mensaje=" + e.getMessage());
        }
    }
    
    private void mostrarFormularioEdicion(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Producto producto = productoDAO.obtenerProductoPorId(id);
        
        if (producto != null) {
            request.setAttribute("producto", producto);
            request.getRequestDispatcher("guiEditarProducto.jsp").forward(request, response);
        } else {
            response.sendRedirect("guiProducto.jsp?error=producto_no_encontrado");
        }
    }
    
    private void eliminarProducto(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        boolean exito = productoDAO.eliminarProducto(id);
        
        if (exito) {
            response.sendRedirect("guiProducto.jsp?success=eliminado");
        } else {
            response.sendRedirect("guiProducto.jsp?error=eliminar");
        }
    }
    
    private int obtenerIdProveedor(String nombreProveedor) {
        switch (nombreProveedor) {
            case "Las Americas": return 1;
            case "Milenium": return 2;
            case "Romero": return 3;
            case "Farmacia Universal": return 4;
            default: return 1;
        }
    }
}