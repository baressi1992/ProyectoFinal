<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="true" %>
<%@ page import="dao.ProductoDAO" %>
<%@ page import="model.Producto" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Locale" %>
<!DOCTYPE html>
<html>
<jsp:include page="head.jsp"></jsp:include>
<body>
<div class="container-fluid">
    <div class="row">
        <jsp:include page="sidebar.jsp" />
    <main class="col-md-9 col-lg-10 ms-sm-auto px-4 py-4">

    <h2 class="mb-4 text-primary">
        <i class="bi bi-receipt me-2"></i>Módulo de Ventas
    </h2>

    <div class="row">
        <div class="col-lg-8 col-md-12 mb-4">
            <div class="card shadow-sm mb-4">
                <div class="card-body">
                    <div class="input-group">
                        <span class="input-group-text">
                            <i class="bi bi-search"></i>
                        </span>
                        <input type="text" id="buscarProducto" class="form-control" 
                               placeholder="Buscar producto por nombre o SKU" 
                               onkeyup="buscarProductos()">
                    </div>
                </div>
            </div>

            <div class="card shadow-sm mb-4">
                <div class="card-header bg-light fw-bold">
                    Productos Disponibles
                </div>
                <div class="card-body table-responsive" style="max-height: 300px; overflow-y: auto;">
                    <table class="table table-hover align-middle">
                        <thead class="table-dark">
                            <tr>
                                <th>SKU</th>
                                <th>Nombre</th>
                                <th>Stock</th>
                                <th>P. Venta</th>
                                <th></th>
                            </tr>
                        </thead>
                        <tbody id="resultadosProductos">
                            <%
                                ProductoDAO productoDAO = new ProductoDAO();
                                List<Producto> productos = productoDAO.listarProductos();
                                
                                for(Producto p : productos) {
                                    if(p.getStock() > 0) {
                            %>
                            <tr>
                                <td><%= p.getSku() %></td>
                                <td><%= p.getNombre() %></td>
                                <td><span class="badge bg-success"><%= p.getStock() %></span></td>
                                <td>S/ <%= String.format("%.2f", p.getPrecioUnidad()) %></td>
                                <td>
                                    <button class="btn btn-sm btn-primary" 
                                            onclick="agregarAlCarrito(<%= p.getIdProducto() %>, '<%= p.getNombre() %>', <%= String.format(Locale.US, "%.2f", p.getPrecioUnidad()) %>, <%= p.getStock() %>)">
                                        <i class="bi bi-plus-circle"></i> Agregar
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

            <div class="card shadow-sm">
                <div class="card-header bg-light fw-bold d-flex justify-content-between align-items-center">
                    <span>Detalle de la venta</span>
                    <button class="btn btn-sm btn-danger" onclick="vaciarCarrito()">
                        <i class="bi bi-trash"></i> Vaciar
                    </button>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table align-middle">
                            <thead>
                                <tr>
                                    <th>Producto</th>
                                    <th>Cant.</th>
                                    <th>P.Unit</th>
                                    <th>Total</th>
                                    <th></th>
                                </tr>
                            </thead>
                            <tbody id="cuerpoCarrito">
                                <!-- Productos carrito -->
                                <tr id="carritoVacio">
                                    <td colspan="5" class="text-center text-muted py-4">
                                        <i class="bi bi-cart" style="font-size: 2rem;"></i>
                                        <p class="mt-2">No hay productos en el carrito</p>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-lg-4 col-md-12">
            <div class="card shadow border-0">
                <div class="card-header bg-primary text-white text-center">
                    <h5 class="mb-0">
                        <i class="bi bi-file-text me-2"></i>Boleta de Venta
                    </h5>
                </div>

                <div class="card-body">
                    <form id="formVenta" action="PedidoController?action=guardar" method="POST" class="needs-validation" novalidate>
                        
                        <input type="hidden" id="inputSubtotal" name="subtotal" value="0">
                        <input type="hidden" id="inputIgv" name="igv" value="0">
                        <input type="hidden" id="inputTotal" name="total" value="0">
                        
                        <div class="row mb-3">
                            <div class="col-6">
                                <div class="form-floating">
                                    <input type="text" name="serie" class="form-control" value="B001" readonly>
                                    <label>Serie</label>
                                </div>
                            </div>
                            <div class="col-6">
                                <div class="form-floating">
                                    <%
                                        dao.PedidoDAO pedidoDAO = new dao.PedidoDAO();
                                        String nroPedido = pedidoDAO.generarNumeroPedido();
                                    %>
                                    <input type="text" name="numero" class="form-control" value="<%= nroPedido %>" readonly>
                                    <label>Número</label>
                                </div>
                            </div>
                        </div>

                        <div class="form-floating mb-3">
                            <input type="text" name="cliente" id="cliente" class="form-control" 
                                   placeholder="Cliente" required>
                            <label>Cliente</label>
                            <div class="invalid-feedback">Ingrese el nombre del cliente</div>
                        </div>

                        <div class="form-floating mb-3">
                            <input type="text" name="dni" id="dni" class="form-control" 
                                   placeholder="DNI" required pattern="[0-9]{8}">
                            <label>DNI</label>
                            <div class="invalid-feedback">Ingrese 8 dígitos del DNI</div>
                        </div>

                        <div class="form-floating mb-3">
                            <input type="date" name="fecha" class="form-control" 
                                   value="<%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date()) %>" 
                                   required>
                            <label>Fecha emisión</label>
                        </div>

                        <hr>

                        <div class="mb-3">
                            <div class="d-flex justify-content-between mb-2">
                                <span>Subtotal:</span>
                                <span id="displaySubtotal" class="fw-bold">S/ 0.00</span>
                            </div>
                            <div class="d-flex justify-content-between mb-2">
                                <span>IGV (18%):</span>
                                <span id="displayIgv" class="fw-bold">S/ 0.00</span>
                            </div>
                            <div class="d-flex justify-content-between mb-3">
                                <span class="fw-bold">Total:</span>
                                <span id="displayTotal" class="fw-bold text-success fs-5">S/ 0.00</span>
                            </div>
                        </div>

                        <div class="form-floating mb-3">
                            <input type="number" id="montoPagado" class="form-control" 
                                   placeholder="Pagado" step="0.01" min="0" 
                                   oninput="calcularVuelto()">
                            <label>Monto pagado</label>
                        </div>

                        <div class="form-floating mb-4">
                            <input type="number" id="vuelto" class="form-control" 
                                   placeholder="Vuelto" readonly>
                            <label>Vuelto</label>
                        </div>

                        <div class="d-grid">
                            <button type="button" class="btn btn-success btn-lg" onclick="validarVenta()">
                                <i class="bi bi-check-circle me-2"></i>Registrar Venta
                            </button>
                        </div>

                    </form>
                </div>
            </div>
        </div>
    </div>
</main>
    
    </div>
</div>

<jsp:include page="footer.jsp"></jsp:include>

<script>
let carrito = [];
let subtotal = 0;

// Buscar productos
function buscarProductos() {
    let criterio = document.getElementById('buscarProducto').value.toLowerCase();
    let filas = document.querySelectorAll('#resultadosProductos tr');
    
    filas.forEach(fila => {
        let texto = fila.textContent.toLowerCase();
        fila.style.display = texto.includes(criterio) ? '' : 'none';
    });
}

// Agregar producto al carrito
function agregarAlCarrito(id, nombre, precio, stockMaximo) {
    // let cantidad = prompt(`Ingrese cantidad para "${nombre}" (Stock disponible: ${stockMaximo}):`, "1");
    cantidad = 1;
    
    if (!cantidad || cantidad <= 0) {
        Swal.fire('Error', 'Ingrese una cantidad válida', 'error');
        return;
    }
    
    if (cantidad > stockMaximo) {
        Swal.fire('Error', `Stock insuficiente. Máximo disponible: ${stockMaximo}`, 'error');
        return;
    }
    
    let itemExistente = carrito.find(item => item.id === id);
    
    if (itemExistente) {
        let nuevaCantidad = itemExistente.cantidad + cantidad;
        if (nuevaCantidad > stockMaximo) {
            Swal.fire('Error', `No hay suficiente stock. Total requerido: ${nuevaCantidad}, Disponible: ${stockMaximo}`, 'error');
            return;
        }
        itemExistente.cantidad = nuevaCantidad;
        itemExistente.total = nuevaCantidad * precio;
    } else {
        carrito.push({
            id: id,
            nombre: nombre,
            precio: precio,
            cantidad: cantidad,
            total: cantidad * precio
        });
    }
    
    actualizarCarrito();
    document.getElementById('buscarProducto').value = '';
    buscarProductos();
}

// Actualizar carrito en la tabla
function actualizarCarrito() {
    let cuerpo = document.getElementById('cuerpoCarrito');
    cuerpo.innerHTML = '';
    subtotal = 0;
    
    if (carrito.length === 0) {
        cuerpo.innerHTML = `
            <tr id="carritoVacio">
                <td colspan="5" class="text-center text-muted py-4">
                    <i class="bi bi-cart" style="font-size: 2rem;"></i>
                    <p class="mt-2">No hay productos en el carrito</p>
                </td>
            </tr>
        `;
    } else {
        carrito.forEach((item, index) => {
            subtotal += item.total;
            
            let fila = `
                <tr>
                    <td>${item.nombre}</td>
                    <td>
                        <div class="input-group input-group-sm" style="width: 120px;">
                            <button class="btn btn-outline-secondary" type="button" onclick="cambiarCantidad(${index}, ${item.cantidad - 1})">-</button>
                            <input type="number" class="form-control text-center" value="${item.cantidad}" min="1" 
                                   onchange="cambiarCantidad(${index}, this.value)" style="max-width: 60px;">
                            <button class="btn btn-outline-secondary" type="button" onclick="cambiarCantidad(${index}, ${item.cantidad + 1})">+</button>
                        </div>
                    </td>
                    <td>S/ ${item.precio.toFixed(2)}</td>
                    <td>S/ ${item.total.toFixed(2)}</td>
                    <td>
                        <button class="btn btn-sm btn-danger" onclick="eliminarDelCarrito(${index})">
                            <i class="bi bi-trash"></i>
                        </button>
                    </td>
                </tr>
            `;
            cuerpo.innerHTML += fila;
        });
    }
    
    calcularTotales();
}

// Eliminar item del carrito
function eliminarDelCarrito(index) {
    Swal.fire({
        title: '¿Eliminar producto?',
        text: "¿Está seguro de eliminar este producto del carrito?",
        icon: 'warning',
        showCancelButton: true,
        confirmButtonColor: '#d33',
        cancelButtonColor: '#3085d6',
        confirmButtonText: 'Sí, eliminar',
        cancelButtonText: 'Cancelar'
    }).then((result) => {
        if (result.isConfirmed) {
            carrito.splice(index, 1);
            actualizarCarrito();
        }
    });
}

// Cambiar cantidad
function cambiarCantidad(index, nuevaCantidad) {
    nuevaCantidad = parseInt(nuevaCantidad);
    
    if (nuevaCantidad < 1) {
        eliminarDelCarrito(index);
        return;
    }
    
    carrito[index].cantidad = nuevaCantidad;
    carrito[index].total = nuevaCantidad * carrito[index].precio;
    actualizarCarrito();
}

// Vaciar todo el carrito
function vaciarCarrito() {
    if (carrito.length === 0) return;
    
    Swal.fire({
        title: '¿Vaciar carrito?',
        text: "¿Está seguro de vaciar todo el carrito?",
        icon: 'warning',
        showCancelButton: true,
        confirmButtonColor: '#d33',
        cancelButtonColor: '#3085d6',
        confirmButtonText: 'Sí, vaciar',
        cancelButtonText: 'Cancelar'
    }).then((result) => {
        if (result.isConfirmed) {
            carrito = [];
            actualizarCarrito();
        }
    });
}

// Calcular totales
function calcularTotales() {
    let igv = subtotal * 0.18;
    let total = subtotal + igv;
    
    document.getElementById('displaySubtotal').textContent = 'S/ ' + subtotal.toFixed(2);
    document.getElementById('displayIgv').textContent = 'S/ ' + igv.toFixed(2);
    document.getElementById('displayTotal').textContent = 'S/ ' + total.toFixed(2);
    
    document.getElementById('inputSubtotal').value = subtotal.toFixed(2);
    document.getElementById('inputIgv').value = igv.toFixed(2);
    document.getElementById('inputTotal').value = total.toFixed(2);
    
    calcularVuelto();
}

// Calcular vuelto
function calcularVuelto() {
    let montoPagado = parseFloat(document.getElementById('montoPagado').value) || 0;
    let total = parseFloat(document.getElementById('inputTotal').value) || 0;
    let vuelto = montoPagado - total;
    
    document.getElementById('vuelto').value = vuelto > 0 ? vuelto.toFixed(2) : '0.00';
}

// Validar venta antes de enviar
function validarVenta() {
    if (carrito.length === 0) {
        Swal.fire('Error', 'Agregue al menos un producto al carrito', 'error');
        return;
    }
    
    let cliente = document.getElementById('cliente').value;
    let dni = document.getElementById('dni').value;
    
    if (!cliente || !dni) {
        Swal.fire('Error', 'Complete los datos del cliente', 'error');
        return;
    }
    
    if (!/^\d{8}$/.test(dni)) {
        Swal.fire('Error', 'El DNI debe tener 8 dígitos', 'error');
        return;
    }
    
    let montoPagado = parseFloat(document.getElementById('montoPagado').value) || 0;
    let total = parseFloat(document.getElementById('inputTotal').value) || 0;
    
    if (montoPagado < total) {
        Swal.fire('Error', 'El monto pagado es menor al total', 'error');
        return;
    }
    
    let form = document.getElementById('formVenta');
    
    document.querySelectorAll('input[name="producto[]"]').forEach(input => input.remove());
    document.querySelectorAll('input[name="cantidad[]"]').forEach(input => input.remove());
    document.querySelectorAll('input[name="precio[]"]').forEach(input => input.remove());
    
    carrito.forEach(item => {
        let inputProducto = document.createElement('input');
        inputProducto.type = 'hidden';
        inputProducto.name = 'producto[]';
        inputProducto.value = item.nombre;
        form.appendChild(inputProducto);
        
        let inputCantidad = document.createElement('input');
        inputCantidad.type = 'hidden';
        inputCantidad.name = 'cantidad[]';
        inputCantidad.value = item.cantidad;
        form.appendChild(inputCantidad);
        
        let inputPrecio = document.createElement('input');
        inputPrecio.type = 'hidden';
        inputPrecio.name = 'precio[]';
        inputPrecio.value = item.precio;
        form.appendChild(inputPrecio);
    });
    
    Swal.fire({
        title: '¿Confirmar venta?',
        html: `<p>Cliente: ${cliente}</p>
               <p>Total: S/ ${total.toFixed(2)}</p>
               <p>Productos: ${carrito.length} items</p>`,
        icon: 'question',
        showCancelButton: true,
        confirmButtonColor: '#28a745',
        cancelButtonColor: '#6c757d',
        confirmButtonText: 'Sí, registrar venta',
        cancelButtonText: 'Cancelar'
    }).then((result) => {
        if (result.isConfirmed) {
            form.submit();
        }
    });
}

// Inicializar
window.onload = function() {
    actualizarCarrito();
};
</script>
</body>
</html>