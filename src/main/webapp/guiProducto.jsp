<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="dao.ProductoDAO" %>
<%@ page import="model.Producto" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>

<jsp:include page="head.jsp"></jsp:include>

<body>

<div class="container-fluid">
    <div class="row">

        <jsp:include page="sidebar.jsp" />

        <main class="col-md-9 col-lg-10 ms-sm-auto px-4 py-4">

            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2 class="text-primary mb-0">
                    <i class="bi bi-boxes me-2"></i>Listado de Productos
                </h2>

                <a href="guiInventario.jsp" class="btn btn-primary">
                    <i class="bi bi-plus-circle me-2"></i>Nuevo Producto
                </a>
            </div>

            <!-- Mensajes -->
            <%
                String success = request.getParameter("success");
                String error = request.getParameter("error");
                
                if(success != null) {
            %>
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="bi bi-check-circle me-2"></i>
                <% 
                    if(success.equals("eliminado")) {
                        out.print("Producto eliminado correctamente!");
                    } else {
                        out.print("Operación realizada correctamente!");
                    }
                %>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
            <% 
                } 
                if(error != null) {
            %>
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="bi bi-exclamation-triangle me-2"></i>
                <% 
                    if(error.equals("eliminar")) {
                        out.print("Error al eliminar el producto.");
                    } else if(error.equals("producto_no_encontrado")) {
                        out.print("Producto no encontrado.");
                    } else {
                        out.print("Ocurrió un error al procesar la solicitud.");
                    }
                %>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
            <% } %>

            <div class="card shadow-sm border-0">
                <div class="card-body table-responsive">

                    <table class="table table-hover align-middle">
                        <thead class="table-dark">
                            <tr>
                                <th>ID</th>
                                <th>SKU</th>
                                <th>Nombre</th>
                                <th>Precio Total</th>
                                <th>Precio Unidad</th>
                                <th>Stock</th>
                                <th>Proveedor</th>
                                <th class="text-center">Acciones</th>
                            </tr>
                        </thead>

                        <tbody>
                            <%
                                ProductoDAO productoDAO = new ProductoDAO();
                                List<Producto> productos = productoDAO.listarProductos();
                                
                                if(productos.isEmpty()) {
                            %>
                            <tr>
                                <td colspan="8" class="text-center py-4">
                                    <div class="text-muted">
                                        <i class="bi bi-inbox" style="font-size: 2rem;"></i>
                                        <p class="mt-2">No hay productos registrados</p>
                                    </div>
                                </td>
                            </tr>
                            <%
                                } else {
                                    for(Producto p : productos) {
                            %>
                            <tr>
                                <td><%= p.getIdProducto() %></td>
                                <td><%= p.getSku() %></td>
                                <td><%= p.getNombre() %></td>
                                <td>S/ <%= String.format("%.2f", p.getPrecioTotal()) %></td>
                                <td>S/ <%= String.format("%.2f", p.getPrecioUnidad()) %></td>
                                <td>
                                    <span class="badge <%= p.getStock() > 10 ? "bg-success" : (p.getStock() > 0 ? "bg-warning" : "bg-danger") %>">
                                        <%= p.getStock() %>
                                    </span>
                                </td>
                                <td><%= p.getNombreProveedor() != null ? p.getNombreProveedor() : "Sin proveedor" %></td>
                                <td class="text-center">
                                    <a href="ProductoController?action=editar&id=<%= p.getIdProducto() %>" 
                                       class="btn btn-sm btn-warning me-1" title="Editar">
                                        <i class="bi bi-pencil-square"></i>
                                    </a>
                                    <button class="btn btn-sm btn-danger" 
                                            onclick="confirmarEliminacion(<%= p.getIdProducto() %>)" 
                                            title="Eliminar">
                                        <i class="bi bi-trash"></i>
                                    </button>
                                </td>
                            </tr>
                            <% 
                                    }
                                }
                            %>
                        </tbody>
                    </table>

                </div>
            </div>

        </main>
    </div>
</div>
<jsp:include page="footer.jsp"></jsp:include>

<script>
function confirmarEliminacion(id) {
    Swal.fire({
        title: '¿Estás seguro?',
        text: "¡No podrás revertir esta acción!",
        icon: 'warning',
        showCancelButton: true,
        confirmButtonColor: '#d33',
        cancelButtonColor: '#3085d6',
        confirmButtonText: 'Sí, eliminar',
        cancelButtonText: 'Cancelar',
        width: '400px'
    }).then((result) => {
        if (result.isConfirmed) {
            window.location.href = 'ProductoController?action=eliminar&id=' + id;
        }
    });
}
</script>
</body>
</html>