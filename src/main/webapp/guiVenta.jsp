<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="dao.PedidoDAO" %>
<%@ page import="model.Pedido" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html>
<jsp:include page="head.jsp"></jsp:include>
<body>

    <div class="container-fluid">
        <div class="row">
            <jsp:include page="sidebar.jsp" />
        
        <main class="col-md-9 col-lg-10 ms-sm-auto px-4 py-4">

            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2 class="text-primary">
                    <i class="bi bi-receipt me-2"></i>Ventas Registradas
                </h2>
                <a href="guiModuloVenta.jsp" class="btn btn-success">
                    <i class="bi bi-plus-circle me-2"></i>Nueva Venta
                </a>
            </div>
            
            <div class="card shadow-sm mb-4">
                <div class="card-body">
                    <form method="GET" class="row g-3">
                        <div class="col-md-4">
                            <input type="text" name="busqueda" class="form-control" 
                                   placeholder="Buscar por cliente o DNI" 
                                   value="<%= request.getParameter("busqueda") != null ? request.getParameter("busqueda") : "" %>">
                        </div>
                        <div class="col-md-3">
                            <input type="date" name="fechaInicio" class="form-control"
                                   value="<%= request.getParameter("fechaInicio") != null ? request.getParameter("fechaInicio") : "" %>">
                        </div>
                        <div class="col-md-3">
                            <input type="date" name="fechaFin" class="form-control"
                                   value="<%= request.getParameter("fechaFin") != null ? request.getParameter("fechaFin") : "" %>">
                        </div>
                        <div class="col-md-2 d-grid">
                            <button type="submit" class="btn btn-primary">
                                <i class="bi bi-search"></i> Buscar
                            </button>
                        </div>
                    </form>
                </div>
            </div>

            <div class="card shadow-sm">
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-hover align-middle">
                            <thead class="table-light">
                                <tr>
                                    <th>#</th>
                                    <th>Serie/N°</th>
                                    <th>Cliente</th>
                                    <th>DNI</th>
                                    <th>Fecha</th>
                                    <th>Total (S/)</th>
                                    <th>Estado</th>
                                    <th>Acciones</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                String busqueda = request.getParameter("busqueda");
                                String fechaInicio = request.getParameter("fechaInicio");
                                String fechaFin = request.getParameter("fechaFin");

                                PedidoDAO pedidoDAO = new PedidoDAO();
                                List<Pedido> pedidos = pedidoDAO.buscarPedidos(busqueda, fechaInicio, fechaFin);

                                SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
                                int contador = 1;
                                    
                                    if(pedidos.isEmpty()) {
                                %>
                                <tr>
                                    <td colspan="8" class="text-center py-4">
                                        <div class="text-muted">
                                            <i class="bi bi-receipt" style="font-size: 2rem;"></i>
                                            <p class="mt-2">No hay ventas registradas</p>
                                            <a href="guiModuloVenta.jsp" class="btn btn-primary btn-sm mt-2">
                                                <i class="bi bi-plus-circle me-1"></i>Registrar primera venta
                                            </a>
                                        </div>
                                    </td>
                                </tr>
                                <%
                                    } else {
                                        for(Pedido pedido : pedidos) {
                                %>
                                <tr>
                                    <td><%= contador++ %></td>
                                    <td><strong><%= pedido.getSerie() %>-<%= pedido.getNumero() %></strong></td>
                                    <td><%= pedido.getNombreCliente() %></td>
                                    <td><%= pedido.getDniCliente() %></td>
                                    <td><%= sdf.format(pedido.getFechaEmision()) %></td>
                                    <td class="fw-bold text-success">S/ <%= String.format("%.2f", pedido.getTotal()) %></td>
                                    <td>
										<span class="badge <%= 
										    pedido.getEstado().equals("COMPLETADO") ? "bg-success" : 
										    pedido.getEstado().equals("PENDIENTE") ? "bg-warning" : 
										    pedido.getEstado().equals("ANULADO") ? "bg-danger" : "bg-secondary" 
										%>">
										    <%= pedido.getEstado() %>
										</span>
                                    </td>
                                    <td>
                                        <button class="btn btn-sm btn-info" title="Ver detalle"
                                                onclick="verDetalle(<%= pedido.getIdPedido() %>)">
                                            <i class="bi bi-eye"></i>
                                        </button>
                                        <button class="btn btn-sm btn-danger" title="Anular"
                                                onclick="anularVenta(<%= pedido.getIdPedido() %>, '<%= pedido.getSerie() %>-<%= pedido.getNumero() %>')">
                                            <i class="bi bi-x-circle"></i>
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
            </div>

        </main>
        
        </div>
    </div>

<jsp:include page="footer.jsp"></jsp:include>

<script>
function verDetalle(idPedido) {
    window.location.href = 'PedidoController?action=ver&id=' + idPedido;
}

function anularVenta(id, numero) {
    Swal.fire({
        title: '¿Anular venta?',
        html: `<p>Venta: <strong>${numero}</strong></p>
               <p class="text-danger">Esta acción restaurará el stock y no se puede deshacer</p>`,
        icon: 'warning',
        showCancelButton: true,
        confirmButtonColor: '#d33',
        cancelButtonColor: '#3085d6',
        confirmButtonText: 'Sí, anular',
        cancelButtonText: 'Cancelar'
    }).then((result) => {
        if (result.isConfirmed) {
            window.location.href = 'PedidoController?action=eliminar&id=' + id;
        }
    });
}
// Mostrar mensajes de éxito/error
<%
    String success = request.getParameter("success");
    String error = request.getParameter("error");
    
    if(success != null) {
        String idPedido = request.getParameter("id");
%>
Swal.fire({
    title: '¡Venta registrada!',
    html: `<p>Venta registrada exitosamente</p>
           <p class="text-muted">N° de venta: <%= idPedido != null ? idPedido : "" %></p>`,
    icon: 'success',
    confirmButtonText: 'OK'
}).then(() => {
    // Remover parámetros de la URL
    window.history.replaceState({}, document.title, window.location.pathname);
});
<% 
    } 
    if(error != null) {
%>
Swal.fire({
    title: 'Error',
    text: 'Ocurrió un error al procesar la venta',
    icon: 'error',
    confirmButtonText: 'OK'
}).then(() => {
    window.history.replaceState({}, document.title, window.location.pathname);
});
<% } %>
</script>
</body>
</html>