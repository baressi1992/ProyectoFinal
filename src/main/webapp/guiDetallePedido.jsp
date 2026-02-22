<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="model.Pedido" %>
<%@ page import="model.PedidoDetalle" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.List" %>
<%
    Pedido pedido = (Pedido) request.getAttribute("pedido");
    if(pedido == null) {
        response.sendRedirect("guiVenta.jsp");
        return;
    }
    SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy HH:mm");
%>
<!DOCTYPE html>
<html>
<jsp:include page="head.jsp"></jsp:include>

<style media="print">
    .sidebar, .btn, .card-header.bg-light, .col-md-4 {
        display: none !important;
    }
    .card {
        border: none !important;
        box-shadow: none !important;
    }
</style>

<body>

<div class="container-fluid">
    <div class="row">
        <jsp:include page="sidebar.jsp" />
        
        <main class="col-md-9 col-lg-10 ms-sm-auto px-4 py-4">
            
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2 class="text-primary">
                    <i class="bi bi-receipt me-2"></i>Detalle de Venta
                </h2>
                <a href="guiVenta.jsp" class="btn btn-outline-secondary">
                    <i class="bi bi-arrow-left me-2"></i>Volver a ventas
                </a>
            </div>
            
            <div class="row">
                <div class="col-md-8" id="recibo">
                    <div class="card shadow-sm mb-4">
                        <div class="card-header bg-primary text-white">
                            <h5 class="mb-0">Información de la Venta</h5>
                        </div>
                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-6">
                                    <p><strong>Número de Venta:</strong><br>
                                    <%= pedido.getSerie() %>-<%= pedido.getNumero() %></p>
                                    
                                    <p><strong>Cliente:</strong><br>
                                    <%= pedido.getNombreCliente() %></p>
                                    
                                    <p><strong>DNI:</strong><br>
                                    <%= pedido.getDniCliente() %></p>
                                </div>
                                <div class="col-md-6">
                                    <p><strong>Fecha de Emisión:</strong><br>
                                    <%= sdf.format(pedido.getFechaEmision()) %></p>
                                    
                                    <p><strong>Estado:</strong><br>
                                    <span class="badge <%= pedido.getEstado().equals("COMPLETADO") ? "bg-success" : "bg-danger" %>">
                                        <%= pedido.getEstado() %>
                                    </span></p>
                                    
                                    <p><strong>Registrado el:</strong><br>
                                    <%= sdf.format(pedido.getCreadoEn()) %></p>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <div class="card shadow-sm">
                        <div class="card-header bg-light">
                            <h5 class="mb-0">Productos Vendidos</h5>
                        </div>
                        <div class="card-body">
                            <div class="table-responsive">
                                <table class="table">
                                    <thead>
                                        <tr>
                                            <th>Producto</th>
                                            <th class="text-center">Cantidad</th>
                                            <th class="text-end">Precio Unit.</th>
                                            <th class="text-end">Subtotal</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <%
                                            List<PedidoDetalle> detalles = pedido.getDetalles();
                                            if(detalles != null && !detalles.isEmpty()) {
                                                for(PedidoDetalle detalle : detalles) {
                                        %>
                                        <tr>
                                            <td><%= detalle.getNombreProducto() %></td>
                                            <td class="text-center"><%= detalle.getCantidad() %></td>
                                            <td class="text-end">S/ <%= String.format("%.2f", detalle.getPrecioUnitario()) %></td>
                                            <td class="text-end">S/ <%= String.format("%.2f", detalle.getSubtotal()) %></td>
                                        </tr>
                                        <%
                                                }
                                            } else {
                                        %>
                                        <tr>
                                            <td colspan="4" class="text-center">No hay detalles disponibles</td>
                                        </tr>
                                        <% } %>
                                    </tbody>
                                    <tfoot>
                                        <tr>
                                            <td colspan="3" class="text-end fw-bold">Subtotal:</td>
                                            <td class="text-end fw-bold">S/ <%= String.format("%.2f", pedido.getSubtotal()) %></td>
                                        </tr>
                                        <tr>
                                            <td colspan="3" class="text-end fw-bold">IGV (18%):</td>
                                            <td class="text-end fw-bold">S/ <%= String.format("%.2f", pedido.getIgv()) %></td>
                                        </tr>
                                        <tr class="table-active">
                                            <td colspan="3" class="text-end fw-bold fs-5">Total:</td>
                                            <td class="text-end fw-bold fs-5 text-success">S/ <%= String.format("%.2f", pedido.getTotal()) %></td>
                                        </tr>
                                    </tfoot>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="col-md-4">
                    <div class="card shadow-sm">
                        <div class="card-header bg-light">
                            <h5 class="mb-0">Acciones</h5>
                        </div>
                        <div class="card-body">
                            <div class="d-grid gap-2">
                                <button class="btn btn-primary" onclick="imprimirRecibo()">
                                    <i class="bi bi-printer me-2"></i>Imprimir Recibo
                                </button>
                                <a href="guiModuloVenta.jsp" class="btn btn-success">
                                    <i class="bi bi-plus-circle me-2"></i>Nueva Venta
                                </a>
                                <% if(pedido.getEstado().equals("COMPLETADO")) { %>
                                <button class="btn btn-warning" onclick="anularVenta(<%= pedido.getIdPedido() %>)">
                                    <i class="bi bi-x-circle me-2"></i>Anular Venta
                                </button>
                                <% } %>
                            </div>
                            
                            <hr>
                            
                            <div class="text-center">
                                <p class="text-muted mb-1">¿Necesitas ayuda?</p>
                                <a href="#" class="btn btn-outline-info btn-sm">
                                    <i class="bi bi-question-circle me-1"></i>Soporte
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
        </main>
    </div>
</div>

<jsp:include page="footer.jsp"></jsp:include>

<script>
function imprimirRecibo() {
    Swal.fire({
        title: 'Imprimir recibo',
        text: '¿Desea imprimir el recibo de esta venta?',
        icon: 'question',
        showCancelButton: true,
        confirmButtonText: 'Sí, imprimir',
        cancelButtonText: 'Cancelar'
    }).then((result) => {
        if (result.isConfirmed) {
            window.print();
        }
    });
}

function anularVenta(id) {
    Swal.fire({
        title: '¿Anular venta?',
        html: `<p>Esta acción no se puede deshacer</p>
               <p class="text-danger"><small>Se registrará como anulada en el sistema</small></p>`,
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

</script>
</body>
</html>