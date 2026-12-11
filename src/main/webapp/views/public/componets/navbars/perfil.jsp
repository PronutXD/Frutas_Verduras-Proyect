<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%-- PERFIL: sin sesion lleva al login; con sesion muestra el nombre y permite salir. --%>
<c:choose>
    <c:when test="${empty sessionScope.usuario}">
        <a href="${pageContext.request.contextPath}/views/public/auth.jsp?modo=login" aria-label="Iniciar sesión" class="p-2.5 rounded-full hover:bg-cv-dark/5"><svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24" aria-hidden="true"><path stroke-linecap="round" d="M16 6a4 4 0 1 1-8 0 4 4 0 0 1 8 0ZM4.5 20a7.5 7.5 0 0 1 15 0"/></svg></a>
    </c:when>
    <c:otherwise>
        <details class="relative">
            <summary aria-label="Mi cuenta" class="list-none cursor-pointer p-2.5 rounded-full bg-cv-green/15"><svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24" aria-hidden="true"><path stroke-linecap="round" d="M16 6a4 4 0 1 1-8 0 4 4 0 0 1 8 0ZM4.5 20a7.5 7.5 0 0 1 15 0"/></svg></summary>
            <div class="absolute right-0 mt-2 w-48 rounded-xl bg-white border border-cv-dark/10 shadow-lg p-3 space-y-2">
                <p class="text-sm font-bold break-words"><c:out value="${sessionScope.usuario.nombre}"/></p>
                <form method="post" action="${pageContext.request.contextPath}/salir" onsubmit="try{if(navigator.serviceWorker&amp;&amp;navigator.serviceWorker.controller){navigator.serviceWorker.controller.postMessage({tipo:'LIMPIAR_PAGINAS'});}}catch(e){}">
                    <button type="submit" class="w-full min-h-11 rounded-lg bg-cv-dark text-white text-sm font-bold cursor-pointer">Cerrar sesión</button>
                </form>
            </div>
        </details>
    </c:otherwise>
</c:choose>
