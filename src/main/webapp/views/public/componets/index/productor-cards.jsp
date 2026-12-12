<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%-- COMPONENTE: TARJETAS DE PRODUCTO + aviso "agregado al carrito".
     Escucha "krocia:categoria" (filtros) y "krocia:busqueda" (header).
     Cualquier botón con data-agregar="Nombre" suma al contador del carrito (#cartBadge, en header.jsp). --%>
<section aria-label="Catálogo de productos">
    <div id="productGrid" class="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-4 gap-3.5 sm:gap-5">

        <c:forEach var="p" items="${productos}">
        <article
            data-category="${fn:toLowerCase(fn:escapeXml(p.categoria))}"
            data-name="${fn:toLowerCase(fn:escapeXml(p.nombre))}"
            class="product-card group bg-white rounded-2xl border border-cv-dark/10 overflow-hidden shadow-xs hover:shadow-md hover:border-cv-green/40 transition flex flex-col">

            <a href="${pageContext.request.contextPath}/producto?id=${p.id}" class="relative block aspect-square bg-cv-cream overflow-hidden">
                <c:choose>
                    <c:when test="${not empty p.imagenUrl}">
                        <img referrerpolicy="no-referrer" src="<c:out value='${p.imagenUrl}'/>" alt="<c:out value='${p.nombre}'/>" loading="lazy" class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300">
                    </c:when>
                    <c:otherwise><span class="w-full h-full flex items-center justify-center text-xs text-cv-dark/60">Foto</span></c:otherwise>
                </c:choose>
                <span class="absolute top-2.5 left-2.5 px-2.5 py-0.5 rounded-full text-[11px] font-semibold text-cv-dark border ${p.categoria == 'Mix' ? 'bg-cv-orange/20 border-cv-orange/40' : 'bg-cv-cream/95 border-cv-dark/10'}">
                    <c:out value="${p.categoria}"/>
                </span>
            </a>

            <div class="p-3.5 sm:p-4 flex-1 flex flex-col justify-between gap-3">
                <div>
                    <h2 class="text-sm sm:text-base font-bold text-cv-dark leading-snug line-clamp-2">
                        <a href="${pageContext.request.contextPath}/producto?id=${p.id}"><c:out value="${p.nombre}"/></a>
                    </h2>
                    <p class="text-[11px] sm:text-xs text-cv-dark/60 mt-0.5"><c:out value="${p.descripcion}"/></p>
                </div>

                <div class="flex flex-wrap items-center justify-between gap-2 pt-1">
                    <span class="text-base sm:text-lg font-extrabold text-cv-dark whitespace-nowrap">L ${p.precio}</span>
                    <c:choose>
                        <c:when test="${p.estado == 'DISPONIBLE'}">
                            <button
                                type="button"
                                data-agregar="<c:out value='${p.nombre}'/>"
                                data-id="${p.id}"
                                aria-label="Agregar <c:out value='${p.nombre}'/>"
                                class="inline-flex items-center justify-center gap-1.5 px-3 py-2 rounded-xl bg-cv-green hover:bg-cv-dark active:scale-95 text-white text-xs sm:text-sm font-semibold transition cursor-pointer">
                                <svg class="w-4 h-4 shrink-0" fill="none" stroke="currentColor" stroke-width="2.4" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M12 4.5v15m7.5-7.5h-15"/>
                        </svg>
                                <span>Agregar</span>
                            </button>
                        </c:when>
                        <c:otherwise>
                            <span class="px-3 py-2 rounded-xl bg-cv-dark/10 text-xs font-bold">${p.estado == 'AGOTADO' ? 'Agotado' : 'Próximamente'}</span>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </article>
        </c:forEach>

    </div>

    <div id="emptyState" class="${empty productos ? '' : 'hidden'} text-center py-12 px-4 bg-white rounded-2xl border border-cv-dark/10 mt-4">
        <p class="text-sm sm:text-base font-semibold text-cv-dark">
            No encontramos productos en esta categoría por ahora.
        </p>
        <p class="text-xs text-cv-dark/60 mt-1">
            Prueba seleccionando "Todos" o limpiando tu búsqueda.
        </p>
    </div>
</section>

<div id="toast" class="fixed bottom-5 left-1/2 -translate-x-1/2 z-50 pointer-events-none opacity-0 transition-opacity duration-200">
    <div class="bg-cv-dark text-white text-xs sm:text-sm font-medium px-4 py-2.5 rounded-full shadow-lg flex items-center gap-2">
        <span class="w-2 h-2 rounded-full bg-cv-orange"></span>
        <span id="toastText">Producto agregado</span>
    </div>
</div>

<script>
    // Catálogo: muestra u oculta tarjetas según la categoría ("krocia:categoria") y el texto ("krocia:busqueda").
    (function () {
        let filtroActual = 'todos';
        let textoBusqueda = '';

        const cards = document.querySelectorAll('.product-card');
        const emptyState = document.getElementById('emptyState');

        function aplicarFiltros() {
            let visibles = 0;
            cards.forEach(card => {
                const categoria = card.dataset.category;
                const nombre = card.dataset.name;
                const coincideCategoria = (filtroActual === 'todos') || (categoria === filtroActual);
                const coincideTexto = nombre.includes(textoBusqueda.trim().toLowerCase());

                if (coincideCategoria && coincideTexto) {
                    card.classList.remove('hidden');
                    visibles++;
                } else {
                    card.classList.add('hidden');
                }
            });

            emptyState.classList.toggle('hidden', visibles > 0);
        }

        document.addEventListener('krocia:categoria', e => { filtroActual = e.detail; aplicarFiltros(); });
        document.addEventListener('krocia:busqueda', e => { textoBusqueda = e.detail; aplicarFiltros(); });
    })();
</script>

<script>
    // "Agregar": guarda en el carrito del servidor y actualiza el contador.
    (function () {
        let toastTimer;
        const toast = document.getElementById('toast');
        const toastText = document.getElementById('toastText');

        function avisar(texto) {
            toastText.textContent = texto;
            toast.classList.remove('opacity-0');
            clearTimeout(toastTimer);
            toastTimer = setTimeout(function () { toast.classList.add('opacity-0'); }, 1800);
        }

        document.addEventListener('click', async function (e) {
            const boton = e.target.closest('[data-agregar]');
            if (!boton) return;
            try {
                const r = await fetch('${pageContext.request.contextPath}/carrito', {
                    method: 'POST',
                    body: new URLSearchParams({ accion: 'agregar', productoId: boton.dataset.id, cantidad: 1 })
                });
                if (!r.ok) throw new Error();
                document.getElementById('cartBadge').textContent = await r.text();
                avisar(boton.dataset.agregar + ' agregado al carrito');
            } catch (err) {
                avisar('No se pudo agregar. Intenta de nuevo.');
            }
        });
    })();
</script>
