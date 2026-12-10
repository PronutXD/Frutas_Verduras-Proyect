<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%-- COMPONENTE: INFORMACIÓN Y COMPRA (nombre, precio, cantidad + "Agregar al pedido" fijo en celular, descripción y usos).
     Su script guarda en el carrito y actualiza el contador #cartBadge de la navbar. --%>
<section class="space-y-3">
    <p class="text-xs font-bold uppercase tracking-wider text-cv-dark/70"><c:out value="${producto.categoria}"/></p>
    <h1 class="text-2xl md:text-3xl font-extrabold leading-tight"><c:out value="${producto.nombre}"/></h1>
    <p class="text-sm text-cv-dark/80"><c:out value="${producto.presentacion}"/></p>
    <p class="text-3xl font-extrabold">L ${producto.precio}</p>
    <p class="text-xs text-cv-dark/70">Pagas al recibir tu pedido.</p>
</section>

<%-- COMPRA: fija abajo en celular --%>
<div class="fixed md:static bottom-0 inset-x-0 z-30 bg-white md:bg-transparent border-t md:border-0 border-cv-dark/10 p-3 md:p-0 flex gap-3">
    <div class="flex items-center rounded-xl border border-cv-dark/20 bg-white">
        <button type="button" id="menos" aria-label="Quitar uno" class="w-11 h-12 text-xl font-bold cursor-pointer">&minus;</button>
        <output id="cantidad" class="w-8 text-center font-bold">1</output>
        <button type="button" id="mas" aria-label="Agregar uno" class="w-11 h-12 text-xl font-bold cursor-pointer">+</button>
    </div>
    <button type="button" id="agregar" data-id="${producto.id}" ${producto.estado == 'DISPONIBLE' ? '' : 'disabled'}
            class="flex-1 min-h-12 rounded-xl bg-cv-dark hover:bg-cv-green text-white text-sm font-bold cursor-pointer disabled:opacity-60 disabled:cursor-not-allowed">
        ${producto.estado == 'DISPONIBLE' ? 'Agregar al pedido' : producto.estado == 'AGOTADO' ? 'Agotado' : 'Próximamente'}
    </button>
</div>
<p id="aviso" role="status" class="text-sm font-semibold empty:hidden"></p>

<c:set var="texto" value="${empty producto.descripcionLarga ? producto.descripcion : producto.descripcionLarga}"/>
<c:if test="${not empty texto}">
<section class="space-y-2">
    <h2 class="text-base font-bold">Descripción</h2>
    <p class="text-sm leading-relaxed text-cv-dark/85 whitespace-pre-line"><c:out value="${texto}"/></p>
</section>
</c:if>
<c:if test="${not empty producto.usos}">
<section class="space-y-2">
    <h2 class="text-base font-bold">Disfrútala con</h2>
    <ul class="flex flex-wrap gap-2">
        <c:forEach var="uso" items="${fn:split(producto.usos, ',')}">
            <li class="px-3 py-1.5 rounded-full bg-cv-orange/20 text-xs font-semibold"><c:out value="${fn:trim(uso)}"/></li>
        </c:forEach>
    </ul>
</section>
</c:if>

<script>
    (function () {
        let cantidad = 1;
        const salida = document.getElementById('cantidad');
        const aviso = document.getElementById('aviso');
        const agregar = document.getElementById('agregar');
        function cambiar(paso) {
            cantidad = Math.min(20, Math.max(1, cantidad + paso));
            salida.textContent = cantidad;
        }
        document.getElementById('menos').addEventListener('click', function () { cambiar(-1); });
        document.getElementById('mas').addEventListener('click', function () { cambiar(1); });
        agregar.addEventListener('click', async function () {
            try {
                const r = await fetch('${pageContext.request.contextPath}/carrito', {
                    method: 'POST',
                    body: new URLSearchParams({ accion: 'agregar', productoId: agregar.dataset.id, cantidad: cantidad })
                });
                if (!r.ok) throw new Error();
                document.getElementById('cartBadge').textContent = await r.text();
                aviso.textContent = 'Agregado a tu pedido: ' + cantidad;
            } catch (err) {
                aviso.textContent = 'No se pudo agregar. Intenta de nuevo.';
            }
        });
    })();
</script>
