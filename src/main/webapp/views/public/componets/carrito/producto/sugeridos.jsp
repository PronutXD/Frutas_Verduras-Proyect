<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%-- PRODUCTO > SUGERIDOS: "Quizá también te guste". Vienen de CarritoServlet. --%>
<c:if test="${not empty sugeridos}">
<div class="space-y-3 pt-2">
    <h2 class="font-bold">Quizá también te guste</h2>
    <ul class="grid grid-cols-2 md:grid-cols-3 gap-3">
        <c:forEach var="s" items="${sugeridos}">
            <li class="bg-white rounded-2xl border border-cv-dark/10 p-3 space-y-2 last:hidden md:last:block">
                <c:choose>
                    <c:when test="${not empty s.imagenUrl}"><img referrerpolicy="no-referrer" src="<c:out value='${s.imagenUrl}'/>" alt="<c:out value='${s.nombre}'/>" class="w-full aspect-square rounded-xl object-cover"></c:when>
                    <c:otherwise><div class="aspect-square rounded-xl bg-cv-cream border border-dashed border-cv-dark/25 flex items-center justify-center text-xs">Foto</div></c:otherwise>
                </c:choose>
                <p class="text-sm font-bold leading-tight"><c:out value="${s.nombre}"/></p>
                <div class="flex items-center justify-between gap-2"><span class="text-xs text-cv-dark/70"><c:out value="${s.presentacion}"/></span>
                    <a href="${pageContext.request.contextPath}/producto?id=${s.id}" class="min-h-9 inline-flex items-center px-3 rounded-lg bg-cv-green/15 text-xs font-bold">Ver</a></div>
            </li>
        </c:forEach>
    </ul>
</div>
</c:if>
