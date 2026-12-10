<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%-- PASO 2: ENTREGA (aquí se exigirá la sesión iniciada). El envío del formulario lo controla el script de carrito.jsp. --%>
<form id="pasoEntrega" class="hidden bg-white rounded-2xl border border-cv-dark/10 p-4 md:p-5 space-y-4">
    <h2 class="font-bold">¿Dónde te lo entregamos?</h2>
    <c:if test="${empty sessionScope.usuario}">
        <p class="rounded-xl bg-cv-orange/20 p-3 text-sm">Para confirmar tu pedido necesitas
            <a class="font-bold underline" href="${pageContext.request.contextPath}/views/public/auth.jsp?modo=login&amp;volver=/carrito">iniciar sesión</a>.</p>
    </c:if>
    <p class="text-xs text-cv-dark/70">Usaremos estos datos solo para gestionar tu pedido.</p>
    <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
        <div><label for="telefono" class="block text-xs font-semibold mb-1">Teléfono o WhatsApp</label>
            <input id="telefono" name="telefono" type="tel" required maxlength="20" autocomplete="tel" class="w-full px-3 py-3 rounded-xl border border-cv-dark/20 bg-white text-base"></div>
        <div><label for="lugar" class="block text-xs font-semibold mb-1">Lugar de entrega</label>
            <input id="lugar" name="lugar" type="text" required maxlength="255" class="w-full px-3 py-3 rounded-xl border border-cv-dark/20 bg-white text-base"></div>
    </div>
    <button type="button" id="volver" class="min-h-11 text-sm font-semibold underline cursor-pointer">&larr; Volver a mi pedido</button>
</form>
