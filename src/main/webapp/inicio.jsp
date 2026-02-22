<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.Connection" %>
<%@ page import="connection.ConexionMySQL" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login - JHIREFARMA</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
        }
        .login-card {
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
        }
    </style>
</head>
<body>

<div class="container">
    <div class="row justify-content-center align-items-center min-vh-100">
        <div class="col-md-4">
            <div class="login-card p-4">
                
                <div class="text-center mb-4">
                    <div class="bg-primary rounded-circle d-inline-flex align-items-center justify-content-center mb-3" 
                         style="width: 70px; height: 70px;">
                        <i class="bi bi-capsule-pill text-white fs-3"></i>
                    </div>
                    <h3 class="text-primary fw-bold">JHIRE FARMA</h3>
                    <p class="text-muted">Punto de venta</p>
                </div>
                
                <% 
                    String error = request.getParameter("error");
                    if(error != null && error.equals("1")) {
                %>
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    <i class="bi bi-exclamation-triangle me-2"></i>
                    Usuario o contraseña incorrectos
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
                <% } %>
                
                <form action="LoginController" method="POST">
                    <div class="mb-3">
                        <label class="form-label">Email</label>
                        <div class="input-group">
                            <span class="input-group-text">
                                <i class="bi bi-person-fill"></i>
                            </span>
                            <input type="text" name="txtUsuario" class="form-control" 
                                   placeholder="admin@jhirefarma.com" required>
                        </div>
                    </div>
                    
                    <div class="mb-3">
                        <label class="form-label">Contraseña</label>
                        <div class="input-group">
                            <span class="input-group-text">
                                <i class="bi bi-lock-fill"></i>
                            </span>
                            <input type="password" name="txtPassword" class="form-control" 
                                   placeholder="********" required>
                        </div>
                    </div>
                    
                    <button type="submit" class="btn btn-primary w-100 py-2 fw-bold mb-3">
                        <i class="bi bi-box-arrow-in-right me-2"></i>
                        Ingresar al Sistema
                    </button>
                    
                </form>
                
                <hr class="my-4">
                <%
                    try {
                        Connection con = ConexionMySQL.obtenerConexion();
                        if(con != null && !con.isClosed()){
                %>
                <div class="alert alert-success alert-dismissible fade show mb-0" role="alert">
                    <i class="bi bi-check-circle me-2"></i>
                    <small>Conectado a BD</small>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
                <% 
                            con.close();
                        }
                    } catch(Exception e) {
                %>
                <div class="alert alert-warning alert-dismissible fade show mb-0" role="alert">
                    <i class="bi bi-exclamation-triangle me-2"></i>
                    <small>Error de conexión BD: <%= e.getMessage() %></small>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
                <% } %>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
<script>
    document.querySelector('form').addEventListener('submit', function(e) {
        const usuario = document.querySelector('[name="txtUsuario"]').value;
        const password = document.querySelector('[name="txtPassword"]').value;
        
        if (!usuario || !password) {
            e.preventDefault();
            alert('Completar los campos');
        }
    });
</script>
</body>
</html>