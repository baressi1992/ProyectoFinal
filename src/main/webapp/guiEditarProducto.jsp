<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="model.Producto" %>
<%@ page import="dao.ProductoDAO" %>
<%
    Producto producto = null;
    String error = null;
    
    try {
        int id = Integer.parseInt(request.getParameter("id"));
        ProductoDAO dao = new ProductoDAO();
        producto = dao.obtenerProductoPorId(id);
        
        if(producto == null) {
            error = "Producto no encontrado";
        }
    } catch(Exception e) {
        error = "ID de producto inválido";
    }
%>
<!DOCTYPE html>
<html>
<jsp:include page="head.jsp"></jsp:include>
<body>

<div class="container-fluid">
    <div class="row">
        <jsp:include page="sidebar.jsp" />

        <main class="col-md-9 col-lg-10 ms-sm-auto px-4 py-4">
        
            <% if(error != null) { %>
            <div class="alert alert-danger">
                <i class="bi bi-exclamation-triangle me-2"></i><%= error %>
                <a href="guiProducto.jsp" class="btn btn-sm btn-outline-danger ms-3">Volver</a>
            </div>
            <% } else { %>
            
            <h2 class="mb-4 text-primary">
                <i class="bi bi-pencil-square me-2"></i>Editar Producto
            </h2>

            <div class="col-12 mb-4">
                <div class="card border-0 mt-5">
                    <div class="card-body mt-3">
                        <form class="needs-validation" action="ProductoController?action=actualizar" method="POST" novalidate>
                            <input type="hidden" name="id" value="<%= producto.getIdProducto() %>">
                            
                            <h6 class="text-secondary mb-3">
                                <i class="bi bi-info-circle me-2"></i>Datos generales
                            </h6>
                            
                            <div class="row">
                                <div class="col-md-4 mb-3">
                                    <div class="form-floating">
                                        <input type="text" name="txtCodigo" class="form-control" 
                                               value="<%= producto.getSku() %>" placeholder="SKU" required>
                                        <label>SKU</label>
                                        <div class="invalid-feedback">Ingrese el SKU</div>
                                    </div>
                                </div>
                                
                                <div class="col-md-8 mb-3">
                                    <div class="form-floating">
                                        <input type="text" name="txtNombre" class="form-control" 
                                               value="<%= producto.getNombre() %>" placeholder="Nombre" required>
                                        <label>Nombre Producto</label>
                                        <div class="invalid-feedback">Ingrese el nombre</div>
                                    </div>
                                </div>
                            </div>
                            
                            <h6 class="text-secondary mt-3 mb-3">
                                <i class="bi bi-cash-coin me-2"></i>Precios y stock
                            </h6>
                            
                            <div class="row">
                                <div class="col-md-4 mb-3">
                                    <div class="form-floating">
                                        <input type="number" name="txtPrecioTotal" min="0" step="0.01" 
                                               class="form-control" value="<%= producto.getPrecioTotal() %>" required>
                                        <label>Precio Total</label>
                                        <div class="invalid-feedback">Ingrese el precio total</div>
                                    </div>
                                </div>
                                
                                <div class="col-md-4 mb-3">
                                    <div class="form-floating">
                                        <input type="number" name="txtPrecioUnidad" min="0" step="0.01" 
                                               class="form-control" value="<%= producto.getPrecioUnidad() %>" required>
                                        <label>Precio Unidad</label>
                                        <div class="invalid-feedback">Ingrese el precio por unidad</div>
                                    </div>
                                </div>
                                
                                <div class="col-md-4 mb-3">
                                    <div class="form-floating">
                                        <input type="number" name="txtStock" min="0" step="1" 
                                               class="form-control" value="<%= producto.getStock() %>" required>
                                        <label>Stock</label>
                                        <div class="invalid-feedback">Ingrese el stock</div>
                                    </div>
                                </div>
                            </div>
                            
                            <h6 class="text-secondary mt-3 mb-3">
                                <i class="bi bi-calendar-event me-2"></i>Fechas y proveedor
                            </h6>
                            
                            <div class="row">
                                <div class="col-md-4 mb-3">
                                    <div class="form-floating">
                                        <%
                                            java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("yyyy-MM-dd");
                                            String fechaCompra = "";
                                            if(producto.getFechaCompra() != null) {
                                                fechaCompra = sdf.format(producto.getFechaCompra());
                                            }
                                        %>
                                        <input type="date" name="dtFechaCompra" class="form-control" 
                                               value="<%= fechaCompra %>" required>
                                        <label>Fecha de compra</label>
                                        <div class="invalid-feedback">Ingrese la fecha de compra</div>
                                    </div>
                                </div>
                                
                                <div class="col-md-4 mb-3">
                                    <div class="form-floating">
                                        <%
                                            String fechaCaducidad = "";
                                            if(producto.getFechaCaducidad() != null) {
                                                fechaCaducidad = sdf.format(producto.getFechaCaducidad());
                                            }
                                        %>
                                        <input type="date" name="dtFechaCaducidad" class="form-control" 
                                               value="<%= fechaCaducidad %>" required>
                                        <label>Fecha de caducidad</label>
                                        <div class="invalid-feedback">Ingrese la fecha de caducidad</div>
                                    </div>
                                </div>
                                
                                <div class="col-md-4 mb-3">
                                    <div class="form-floating">
                                        <select class="form-select" name="cboProveedor" required>
                                            <option value="">Seleccione proveedor</option>
                                            <option value="Las Americas" <%= "Las Americas".equals(producto.getNombreProveedor()) ? "selected" : "" %>>Las Américas</option>
                                            <option value="Milenium" <%= "Milenium".equals(producto.getNombreProveedor()) ? "selected" : "" %>>Milenium</option>
                                            <option value="Romero" <%= "Romero".equals(producto.getNombreProveedor()) ? "selected" : "" %>>Romero</option>
                                            <option value="Farmacia Universal" <%= "Farmacia Universal".equals(producto.getNombreProveedor()) ? "selected" : "" %>>Farmacia Universal</option>
                                        </select>
                                        <label>Proveedor</label>
                                        <div class="invalid-feedback">Seleccione un proveedor</div>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="text-end mt-4">
                                <button class="btn btn-primary px-4">
                                    <i class="bi bi-save me-2"></i>Actualizar
                                </button>
                                <a href="guiProducto.jsp" class="btn btn-outline-secondary ms-2 px-4">
                                    Cancelar
                                </a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
            <% } %>
        </main>
    </div>
</div>
<jsp:include page="footer.jsp"></jsp:include>
</body>
</html>