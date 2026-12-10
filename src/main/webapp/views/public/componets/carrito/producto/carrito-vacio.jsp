<%@ page pageEncoding="UTF-8" %>
<%-- PRODUCTO > CARRITO VACÍO: se muestra cuando se eliminan todos los productos. --%>
<div id="vacio" class="hidden bg-white rounded-2xl border border-cv-dark/10 p-4 md:p-5 text-center space-y-3 py-12">
    <p class="font-bold">Tu pedido está vacío</p>
    <a href="${pageContext.request.contextPath}/catalogo" class="inline-block px-5 py-3 rounded-xl bg-cv-dark text-white text-sm font-bold">Ver productos</a>
</div>
