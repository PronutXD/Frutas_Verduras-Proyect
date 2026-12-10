<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%-- COMPONENTE: RESEÑAS (resumen, formulario y lista). Su script va al final de este mismo archivo. --%>
<section aria-labelledby="tituloResenas" class="mt-10 min-w-0 space-y-5 pt-2 border-t border-cv-dark/10">
    <div class="flex flex-wrap items-end justify-between gap-3 pt-5">
        <h2 id="tituloResenas" class="text-xl font-extrabold">Reseñas de clientes</h2>
        <div class="flex items-center gap-2">
            <span id="promedioEstrellas" class="text-cv-orange text-lg tracking-wide" aria-hidden="true"></span>
            <p class="text-sm font-semibold"><span id="promedioNumero">0.0</span> <span class="text-cv-dark/70 font-medium">(<span id="totalResenas">0</span>)</span></p>
        </div>
    </div>

    <div class="grid grid-cols-1 md:grid-cols-2 gap-6 md:gap-10 items-start">

        <%-- FORMULARIO (el nombre se toma del usuario en sesión, no se pide aquí) --%>
        <c:choose>
        <c:when test="${empty sessionScope.usuario}">
        <div class="bg-white rounded-2xl border border-cv-dark/10 p-4 space-y-3">
            <h3 class="text-base font-bold">Escribe tu reseña</h3>
            <p class="text-sm">Inicia sesión para opinar sobre este producto.</p>
            <a href="${pageContext.request.contextPath}/views/public/auth.jsp?modo=login&amp;volver=/producto?id=${producto.id}" class="inline-flex items-center min-h-11 px-5 rounded-xl bg-cv-dark text-white text-sm font-bold">Iniciar sesión</a>
        </div>
        </c:when>
        <c:otherwise>
        <form id="formResena" method="post" action="${pageContext.request.contextPath}/resena" novalidate class="bg-white rounded-2xl border border-cv-dark/10 p-4 space-y-4">
            <input type="hidden" name="productoId" value="${producto.id}">
            <h3 class="text-base font-bold">Escribe tu reseña</h3>

            <div>
                <span id="lblCalificacion" class="block text-sm font-semibold mb-1">Calificación</span>
                <div id="selectorEstrellas" role="group" aria-labelledby="lblCalificacion" class="flex gap-1">
                    <button type="button" data-valor="1" aria-label="1 estrella" aria-pressed="false" class="estrella w-11 h-11 text-3xl leading-none text-cv-dark/25 cursor-pointer">★</button>
                    <button type="button" data-valor="2" aria-label="2 estrellas" aria-pressed="false" class="estrella w-11 h-11 text-3xl leading-none text-cv-dark/25 cursor-pointer">★</button>
                    <button type="button" data-valor="3" aria-label="3 estrellas" aria-pressed="false" class="estrella w-11 h-11 text-3xl leading-none text-cv-dark/25 cursor-pointer">★</button>
                    <button type="button" data-valor="4" aria-label="4 estrellas" aria-pressed="false" class="estrella w-11 h-11 text-3xl leading-none text-cv-dark/25 cursor-pointer">★</button>
                    <button type="button" data-valor="5" aria-label="5 estrellas" aria-pressed="false" class="estrella w-11 h-11 text-3xl leading-none text-cv-dark/25 cursor-pointer">★</button>
                </div>
                <input type="hidden" id="resCalificacion" name="calificacion" value="0">
            </div>

            <div>
                <label for="resComentario" class="block text-sm font-semibold mb-1">Tu comentario</label>
                <textarea id="resComentario" name="comentario" rows="4" maxlength="500" required
                          class="w-full rounded-xl border border-cv-dark/20 bg-white px-3 py-2 text-sm focus:outline-2 focus:outline-cv-green"></textarea>
                <p class="text-xs text-cv-dark/70 mt-1"><span id="contador">0</span>/500</p>
            </div>

            <p id="avisoResena" role="status" class="text-sm font-semibold empty:hidden text-cv-green">${param.resena == 'ok' ? '¡Gracias por tu reseña!' : ''}</p>

            <button type="submit" class="w-full min-h-12 rounded-xl bg-cv-dark hover:bg-cv-green text-white text-sm font-bold cursor-pointer">Publicar reseña</button>
        </form>
        </c:otherwise>
        </c:choose>

        <%-- LISTA DE RESEÑAS --%>
        <div id="listaResenas" class="space-y-3">
            <c:forEach var="r" items="${resenas}">
            <article data-calificacion="${r.calificacion}" class="resena bg-white rounded-2xl border border-cv-dark/10 p-4">
                <div class="flex items-center justify-between gap-3">
                    <p class="text-sm font-bold"><c:out value="${r.nombreUsuario}"/></p>
                    <p class="text-xs text-cv-dark/70"><fmt:formatDate value="${r.creadoEn}" pattern="dd/MM/yyyy" timeZone="America/Tegucigalpa"/></p>
                </div>
                <p class="estrellas-fijas text-cv-orange text-base mt-1"></p>
                <p class="text-sm leading-relaxed text-cv-dark/85 mt-2 break-words"><c:out value="${r.comentario}"/></p>
            </article>
            </c:forEach>
            <c:if test="${empty resenas}"><p class="text-sm text-cv-dark/70">Todavía no hay reseñas. ¡Sé el primero!</p></c:if>
        </div>
    </div>
</section>

<script>
    (function () {
        /* ===== RESEÑAS ===== */
        const listaResenas = document.getElementById('listaResenas');
        const formResena = document.getElementById('formResena');
        const inputCalif = document.getElementById('resCalificacion');
        const inputComentario = document.getElementById('resComentario');
        const avisoResena = document.getElementById('avisoResena');
        const botonesEstrella = document.querySelectorAll('#selectorEstrellas .estrella');

        // Devuelve "★★★★☆" para una calificación de 0 a 5
        function textoEstrellas(n) {
            const llenas = Math.round(n);
            return '★★★★★'.slice(0, llenas) + '☆☆☆☆☆'.slice(0, 5 - llenas);
        }

        // Pinta las estrellas de cada reseña y recalcula el promedio
        function actualizarResumen() {
            const items = listaResenas.querySelectorAll('.resena');
            let suma = 0;
            items.forEach(function (art) {
                const n = Number(art.dataset.calificacion);
                suma += n;
                const est = art.querySelector('.estrellas-fijas');
                est.textContent = textoEstrellas(n);
                est.setAttribute('aria-label', n + ' de 5 estrellas');
            });
            const promedio = items.length ? suma / items.length : 0;
            document.getElementById('promedioNumero').textContent = promedio.toFixed(1);
            document.getElementById('totalResenas').textContent = items.length;
            document.getElementById('promedioEstrellas').textContent = textoEstrellas(promedio);
        }

        // Marca las estrellas seleccionadas en el formulario
        function pintarSelector(valor) {
            botonesEstrella.forEach(function (b) {
                const v = Number(b.dataset.valor);
                b.classList.toggle('text-cv-orange', v <= valor);
                b.classList.toggle('text-cv-dark/25', v > valor);
                b.setAttribute('aria-pressed', v === valor);
            });
        }
        botonesEstrella.forEach(function (b) {
            b.addEventListener('click', function () {
                inputCalif.value = b.dataset.valor;
                pintarSelector(Number(b.dataset.valor));
            });
        });

        if (inputComentario) {
            inputComentario.addEventListener('input', function () {
                document.getElementById('contador').textContent = inputComentario.value.length;
            });
        }

        // Valida y deja que el formulario se envíe al servlet (no existe si no hay sesión)
        if (formResena) {
            formResena.addEventListener('submit', function (e) {
                let error = '';
                if (Number(inputCalif.value) < 1) error = 'Elige una calificación de 1 a 5 estrellas.';
                else if (inputComentario.value.trim().length < 10) error = 'El comentario debe tener al menos 10 caracteres.';
                if (error) {
                    e.preventDefault();
                    avisoResena.classList.remove('text-cv-green');
                    avisoResena.classList.add('text-red-700');
                    avisoResena.textContent = error;
                }
            });
        }

        actualizarResumen();
    })();
</script>
