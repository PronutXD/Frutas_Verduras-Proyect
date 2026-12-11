package fvp.frutas_verduras.proyect.controller;

import fvp.frutas_verduras.proyect.model.Usuario;
import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter(urlPatterns = {"/views/privete/*", "/views/public/*", "/catalogo"})
public class RolFilter implements Filter {

    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;
        String path = request.getServletPath();

        HttpSession session = request.getSession(false);
        Usuario u = (session != null) ? (Usuario) session.getAttribute("usuario") : null;

        String rol = (u != null && u.getRol() != null) ? u.getRol().trim() : "";
        boolean esAdmin = "ADMIN".equalsIgnoreCase(rol);

        // 1. Zona privada: solo sesión activa y rol ADMIN
        if (path.startsWith("/views/privete/")) {
            if (u == null) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }
            if (!esAdmin) {
                response.sendRedirect(request.getContextPath() + "/catalogo");
                return;
            }
        }

        // 2. Zona pública y catálogo: si es ADMIN, lo manda directo a su panel
        if ((path.startsWith("/views/public/") || "/catalogo".equals(path)) && esAdmin) {
            response.sendRedirect(request.getContextPath() + "/views/privete/admin.jsp");
            return;
        }

        chain.doFilter(req, res);
    }
}