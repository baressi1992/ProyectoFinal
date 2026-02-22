package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

import dao.UsuarioDAO;
import model.Usuario;

@WebServlet("/LoginController")
public class LoginController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UsuarioDAO usuarioDAO;
    
    public LoginController() {
        super();
        usuarioDAO = new UsuarioDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        response.sendRedirect("inicio.jsp");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String usuario = request.getParameter("txtUsuario");
        String password = request.getParameter("txtPassword");
        Usuario user = usuarioDAO.validarUsuario(usuario, password);
        
        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("usuario", user.getEmail());
            session.setAttribute("nombre", user.getNombre());
            
            response.sendRedirect("guiInventario.jsp");
        } else {
            response.sendRedirect("inicio.jsp?error=1");
        }
    }
}