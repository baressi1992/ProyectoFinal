<footer>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
    (() => {
          'use strict'
    
          const forms = document.querySelectorAll('.needs-validation')
    
          Array.from(forms).forEach(form => {
            form.addEventListener('submit', event => {
              if (!form.checkValidity()) {
                event.preventDefault()
                event.stopPropagation()
              }
    
              form.classList.add('was-validated')
            }, false)
          })
        })()                        
    </script>

    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    
    <script>
    const urlParams = new URLSearchParams(window.location.search);
    const success = urlParams.get('success');
    const error = urlParams.get('error');
    
    if(success) {
        let message = 'Operación realizada correctamente';
        
        if(success === 'eliminado') {
            message = 'Registro eliminado correctamente';
        } else if(success === 'venta') {
            message = 'Venta registrada correctamente';
        }
        
        Swal.fire({
            title: '¡Éxito!',
            text: message,
            icon: 'success',
            confirmButtonText: 'OK',
            timer: 3000,
            timerProgressBar: true
        }).then(() => {
            window.history.replaceState({}, document.title, window.location.pathname);
        });
    }
    
    if(error) {
        let message = 'Ocurrió un error al procesar la solicitud';
        
        if(error === 'login') {
            message = 'Usuario o contraseña incorrectos';
        } else if(error === 'stock') {
            message = 'Stock insuficiente';
        } else if(error === 'conexion') {
            message = 'Error de conexión a la base de datos';
        }
        
        Swal.fire({
            title: 'Error',
            text: message,
            icon: 'error',
            confirmButtonText: 'OK'
        }).then(() => {
            window.history.replaceState({}, document.title, window.location.pathname);
        });
    }
    </script>
</footer>