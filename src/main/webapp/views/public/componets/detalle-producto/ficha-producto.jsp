<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%-- COMPONENTE: FICHAS DESPLEGABLES. Cada una se muestra solo si el producto tiene ese dato. Sin script: usa <details>. --%>
<section aria-label="Información del producto" class="space-y-2">
<c:if test="${not empty producto.ingredientes}">
<details class="group bg-white rounded-2xl border border-cv-dark/10" open>
    <summary class="cursor-pointer list-none min-h-12 px-4 py-3 flex items-center justify-between gap-3 font-bold text-sm">Ingredientes<span class="text-lg group-open:rotate-45 transition-transform" aria-hidden="true">+</span></summary>
    <div class="px-4 pb-4 text-sm leading-relaxed text-cv-dark/85"><p><c:out value="${producto.ingredientes}"/></p></div>
</details>
</c:if>
<c:if test="${not empty producto.saborTextura}">
<details class="group bg-white rounded-2xl border border-cv-dark/10">
    <summary class="cursor-pointer list-none min-h-12 px-4 py-3 flex items-center justify-between gap-3 font-bold text-sm">Sabor y textura<span class="text-lg group-open:rotate-45 transition-transform" aria-hidden="true">+</span></summary>
    <div class="px-4 pb-4 text-sm leading-relaxed text-cv-dark/85"><p class="whitespace-pre-line"><c:out value="${producto.saborTextura}"/></p></div>
</details>
</c:if>
<c:if test="${not empty producto.conservacion or not empty producto.vidaUtil}">
<details class="group bg-white rounded-2xl border border-cv-dark/10">
    <summary class="cursor-pointer list-none min-h-12 px-4 py-3 flex items-center justify-between gap-3 font-bold text-sm">Conservación y vida útil<span class="text-lg group-open:rotate-45 transition-transform" aria-hidden="true">+</span></summary>
    <div class="px-4 pb-4 text-sm leading-relaxed text-cv-dark/85"><p class="whitespace-pre-line"><c:out value="${producto.conservacion}"/></p><c:if test="${not empty producto.vidaUtil}"><p class="mt-2"><strong>Vida útil:</strong> <c:out value="${producto.vidaUtil}"/></p></c:if></div>
</details>
</c:if>
<c:if test="${not empty producto.elaboracion}">
<details class="group bg-white rounded-2xl border border-cv-dark/10">
    <summary class="cursor-pointer list-none min-h-12 px-4 py-3 flex items-center justify-between gap-3 font-bold text-sm">Elaboración<span class="text-lg group-open:rotate-45 transition-transform" aria-hidden="true">+</span></summary>
    <div class="px-4 pb-4 text-sm leading-relaxed text-cv-dark/85"><p><c:out value="${producto.elaboracion}"/></p></div>
</details>
</c:if>
<c:if test="${true}">
<details class="group bg-white rounded-2xl border border-cv-dark/10">
    <summary class="cursor-pointer list-none min-h-12 px-4 py-3 flex items-center justify-between gap-3 font-bold text-sm">Ficha del producto<span class="text-lg group-open:rotate-45 transition-transform" aria-hidden="true">+</span></summary>
    <div class="px-4 pb-4 text-sm leading-relaxed text-cv-dark/85"><dl class="divide-y divide-cv-dark/10"><c:if test="${not empty producto.codigo}"><div class="py-2 grid grid-cols-[7rem_1fr] gap-3"><dt class="font-semibold">Código</dt><dd><c:out value="${producto.codigo}"/></dd></div></c:if><c:if test="${not empty producto.presentacion}"><div class="py-2 grid grid-cols-[7rem_1fr] gap-3"><dt class="font-semibold">Presentación</dt><dd><c:out value="${producto.presentacion}"/></dd></div></c:if><c:if test="${not empty producto.categoria}"><div class="py-2 grid grid-cols-[7rem_1fr] gap-3"><dt class="font-semibold">Categoría</dt><dd><c:out value="${producto.categoria}"/></dd></div></c:if></dl></div>
</details>
</c:if>
</section>
