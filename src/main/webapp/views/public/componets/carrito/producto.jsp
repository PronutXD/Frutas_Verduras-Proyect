<%@ page pageEncoding="UTF-8" %>
<%-- PASO 1: PRODUCTOS. Reúne los componentes de la carpeta producto/. --%>
<section id="pasoCarrito" class="space-y-4">
    <%@ include file="producto/lista-productos.jsp" %>

    <%@ include file="producto/como-funciona.jsp" %>

    <%@ include file="producto/sugeridos.jsp" %>
</section>

<%@ include file="producto/carrito-vacio.jsp" %>
