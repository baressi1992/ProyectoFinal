<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<jsp:include page="head.jsp"></jsp:include>
<body>

<div class="container-fluid">
    <div class="row">

        <jsp:include page="sidebar.jsp" />

        <main class="col-md-9 col-lg-10 ms-sm-auto px-4 py-4">

            <h2 class="mb-4 text-primary">
                Gestión de Inventario
            </h2>

            <div class="col-12 mb-4">
                <div class="card border-0 mt-5">
        
                    <div class="card-body mt-3">
        
                        <form class="needs-validation" action="ProductoController?action=guardar" method="POST" novalidate>

                            <h6 class="text-secondary mb-3">
                                <i class="bi bi-info-circle me-2"></i>Datos generales
                            </h6>
        
                            <div class="row">
                                <div class="col-md-4 mb-3">
                                    <div class="form-floating">
                                        <input type="text" name="txtCodigo" class="form-control" placeholder="SKU" required>
                                        <label>SKU</label>
                                        <div class="invalid-feedback">Ingrese el SKU</div>
                                    </div>
                                </div>
        
                                <div class="col-md-8 mb-3">
                                    <div class="form-floating">
                                        <input type="text" name="txtNombre" class="form-control" placeholder="Nombre" required>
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
                                        <input type="number" name="txtPrecioTotal" min="0" step="0.01" class="form-control" required>
                                        <label>Precio Total</label>
                                        <div class="invalid-feedback">Ingrese el precio total</div>
                                    </div>
                                </div>
        
                                <div class="col-md-4 mb-3">
                                    <div class="form-floating">
                                        <input type="number" name="txtPrecioUnidad" min="0" step="0.01" class="form-control" required>
                                        <label>Precio Unidad</label>
                                        <div class="invalid-feedback">Ingrese el precio por unidad</div>
                                    </div>
                                </div>
        
                                <div class="col-md-4 mb-3">
                                    <div class="form-floating">
                                        <input type="number" name="txtStock" min="0" step="1" class="form-control" required>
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
                                        <input type="date" name="dtFechaCompra" class="form-control" required>
                                        <label>Fecha de compra</label>
                                        <div class="invalid-feedback">Ingrese la fecha de compra</div>
                                    </div>
                                </div>
        
                                <div class="col-md-4 mb-3">
                                    <div class="form-floating">
                                        <input type="date" name="dtFechaCaducidad" class="form-control" required>
                                        <label>Fecha de caducidad</label>
                                        <div class="invalid-feedback">Ingrese la fecha de caducidad</div>
                                    </div>
                                </div>
        
                                <div class="col-md-4 mb-3">
                                    <div class="form-floating">
                                        <select class="form-select" name="cboProveedor" required>
                                            <option value="">Seleccione proveedor</option>
                                            <option value="Las Americas">Las Américas</option>
                                            <option value="Milenium">Milenium</option>
                                            <option value="Romero">Romero</option>
                                            <option value="Farmacia Universal">Farmacia Universal</option>
                                        </select>
                                        <label>Proveedor</label>
                                        <div class="invalid-feedback">Seleccione un proveedor</div>
                                    </div>
                                </div>
                            </div>

                            <div class="text-end mt-4">
                                <button class="btn btn-primary px-4">
                                    <i class="bi bi-save me-2"></i>Guardar
                                </button>
                                <button type="reset" class="btn btn-outline-secondary ms-2 px-4">
                                    Limpiar
                                </button>
                                <a href="guiProducto.jsp" class="btn btn-outline-info ms-2 px-4">
                                    <i class="bi bi-list me-1"></i>Ver Productos
                                </a>
                            </div>
        
                        </form>
        
                    </div>
                </div>
            </div>
            
            <!-- Mensaje -->
            <div class="row">
                <div class="col-12">
                    <%
                        String success = request.getParameter("success");
                        String error = request.getParameter("error");
                        
                        if(success != null) {
                    %>
                    <div class="alert alert-success alert-dismissible fade show" role="alert">
                        <i class="bi bi-check-circle me-2"></i>Producto guardado correctamente!
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                    <% 
                        } 
                        if(error != null) {
                    %>
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="bi bi-exclamation-triangle me-2"></i>Error al guardar el producto.
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                    <% } %>
                </div>
            </div>
            
        </main>

    </div>
</div>
<jsp:include page="footer.jsp"></jsp:include>
</body>
</html>