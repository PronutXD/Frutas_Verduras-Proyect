<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%-- COMPONENTE: GALERÍA (foto grande y miniaturas; cada vista será una fila de producto_imagen). Su script cambia la vista activa. --%>
<section aria-label="Fotos del producto" class="min-w-0 md:sticky md:top-20">
    <c:choose>
        <c:when test="${empty imagenes}">
            <div class="aspect-square rounded-3xl bg-white border border-dashed border-cv-dark/25 flex items-center justify-center text-sm font-bold">Foto del producto</div>
        </c:when>
        <c:otherwise>
            <div class="relative">
                <img referrerpolicy="no-referrer" id="fotoGrande" src="<c:out value='${imagenes[0].url}'/>" alt="<c:out value='${imagenes[0].textoAlternativo}'/>" class="w-full aspect-square rounded-3xl object-cover bg-white border border-cv-dark/10 touch-pan-y select-none">
                <c:if test="${imagenes.size() > 1}">
                    <button type="button" id="fotoAnterior" aria-label="Foto anterior"
                            class="absolute left-2 top-1/2 -translate-y-1/2 w-10 h-10 rounded-full bg-white/85 hover:bg-white shadow-md border border-cv-dark/10 flex items-center justify-center cursor-pointer focus:outline-none focus-visible:ring-2 focus-visible:ring-cv-green">
                        <svg class="w-5 h-5 text-cv-dark" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M15 18l-6-6 6-6"/></svg>
                    </button>
                    <button type="button" id="fotoSiguiente" aria-label="Foto siguiente"
                            class="absolute right-2 top-1/2 -translate-y-1/2 w-10 h-10 rounded-full bg-white/85 hover:bg-white shadow-md border border-cv-dark/10 flex items-center justify-center cursor-pointer focus:outline-none focus-visible:ring-2 focus-visible:ring-cv-green">
                        <svg class="w-5 h-5 text-cv-dark" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M9 18l6-6-6-6"/></svg>
                    </button>
                </c:if>
            </div>
            <div class="grid grid-cols-4 gap-2 mt-3">
                <c:forEach var="img" items="${imagenes}" varStatus="st">
                    <button type="button" data-url="<c:out value='${img.url}'/>" data-alt="<c:out value='${img.textoAlternativo}'/>" aria-label="Ver foto ${st.count}" aria-pressed="${st.first}"
                            class="miniatura aspect-square overflow-hidden rounded-xl border-2 ${st.first ? 'border-cv-green' : 'border-cv-dark/10'} bg-white cursor-pointer">
                        <img referrerpolicy="no-referrer" src="<c:out value='${img.url}'/>" alt="<c:out value='${img.textoAlternativo}'/>" class="w-full h-full object-cover">
                    </button>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>
</section>

<script>
    (function () {
        const miniaturas = Array.from(document.querySelectorAll('.miniatura'));
        const foto = document.getElementById('fotoGrande');
        if (!foto || miniaturas.length === 0) { return; }
        let actual = 0;

        function mostrar(i) {
            actual = (i + miniaturas.length) % miniaturas.length;
            miniaturas.forEach(function (b, n) {
                const activa = n === actual;
                b.setAttribute('aria-pressed', activa);
                b.classList.toggle('border-cv-green', activa);
                b.classList.toggle('border-cv-dark/10', !activa);
            });
            foto.src = miniaturas[actual].dataset.url;
            foto.alt = miniaturas[actual].dataset.alt || foto.alt;
        }

        miniaturas.forEach(function (b, n) { b.addEventListener('click', function () { mostrar(n); }); });

        const anterior = document.getElementById('fotoAnterior');
        const siguiente = document.getElementById('fotoSiguiente');
        if (anterior) { anterior.addEventListener('click', function () { mostrar(actual - 1); }); }
        if (siguiente) { siguiente.addEventListener('click', function () { mostrar(actual + 1); }); }

        // Deslizar con el dedo sobre la foto grande
        let x0 = null;
        foto.addEventListener('touchstart', function (e) { x0 = e.touches[0].clientX; }, { passive: true });
        foto.addEventListener('touchend', function (e) {
            if (x0 === null) { return; }
            const dx = e.changedTouches[0].clientX - x0;
            x0 = null;
            if (Math.abs(dx) > 40) { mostrar(actual + (dx < 0 ? 1 : -1)); }
        }, { passive: true });
    })();
</script>
