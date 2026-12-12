<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%-- COMPONENTE: GALERÍA (foto grande y miniaturas; cada vista será una fila de producto_imagen). Su script cambia la vista activa. --%>
<section aria-label="Fotos del producto" class="min-w-0 md:sticky md:top-20">
    <c:choose>
        <c:when test="${empty imagenes}">
            <div class="aspect-square rounded-3xl bg-white border border-dashed border-cv-dark/25 flex items-center justify-center text-sm font-bold">Foto del producto</div>
        </c:when>
        <c:otherwise>
            <img referrerpolicy="no-referrer" id="fotoGrande" src="<c:out value='${imagenes[0].url}'/>" alt="<c:out value='${producto.nombre}'/>" class="w-full aspect-square rounded-3xl object-cover bg-white border border-cv-dark/10">
            <div class="grid grid-cols-4 gap-2 mt-3">
                <c:forEach var="img" items="${imagenes}" varStatus="st">
                    <button type="button" data-url="<c:out value='${img.url}'/>" aria-label="Ver foto ${st.count}" aria-pressed="${st.first}"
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
        document.querySelectorAll('.miniatura').forEach(function (boton) {
            boton.addEventListener('click', function () {
                document.querySelectorAll('.miniatura').forEach(function (b) {
                    const activa = b === boton;
                    b.setAttribute('aria-pressed', activa);
                    b.classList.toggle('border-cv-green', activa);
                    b.classList.toggle('border-cv-dark/10', !activa);
                });
                document.getElementById('fotoGrande').src = boton.dataset.url;
            });
        });
    })();
</script>
