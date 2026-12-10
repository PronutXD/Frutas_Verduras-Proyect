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
        <form id="formResena" novalidate class="bg-white rounded-2xl border border-cv-dark/10 p-4 space-y-4">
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

            <p id="avisoResena" role="status" class="text-sm font-semibold empty:hidden"></p>

            <button type="submit" class="w-full min-h-12 rounded-xl bg-cv-dark hover:bg-cv-green text-white text-sm font-bold cursor-pointer">Publicar reseña</button>
        </form>

        <%-- LISTA DE RESEÑAS --%>
        <%--
            CONEXIÓN A LA BD: reemplaza los dos <article> de ejemplo por un bucle, por ejemplo:
            <c:forEach var="r" items="${resenas}">
                <article data-calificacion="${r.calificacion}" ...>
                    <c:out value="${r.usuario.nombre}"/> ... <c:out value="${r.comentario}"/>
                </article>
            </c:forEach>
            Usa siempre c:out (o fn:escapeXml) para evitar XSS.
        --%>
        <div id="listaResenas" class="space-y-3">
            <article data-calificacion="5" class="resena bg-white rounded-2xl border border-cv-dark/10 p-4">
                <div class="flex items-center justify-between gap-3">
                    <p class="text-sm font-bold">María López</p>
                    <p class="text-xs text-cv-dark/70">02/12/2026</p>
                </div>
                <p class="estrellas-fijas text-cv-orange text-base mt-1"></p>
                <p class="text-sm leading-relaxed text-cv-dark/85 mt-2">Muy rica, se nota que es fruta de verdad y no tiene ese dulzor artificial. Me la como con yogurt en el desayuno y a mis hijos les encantó.</p>
            </article>
            <article data-calificacion="4" class="resena bg-white rounded-2xl border border-cv-dark/10 p-4">
                <div class="flex items-center justify-between gap-3">
                    <p class="text-sm font-bold">Carlos Reyes</p>
                    <p class="text-xs text-cv-dark/70">28/11/2026</p>
                </div>
                <p class="estrellas-fijas text-cv-orange text-base mt-1"></p>
                <p class="text-sm leading-relaxed text-cv-dark/85 mt-2">Buen sabor y la bolsa resellable es muy práctica. La textura es suave y masticable. Me gustaría que viniera en presentación más grande.</p>
            </article>
        </div>
    </div>
</section>

<script>
    (function () {
        /* ===== RESEÑAS ===== */
        <%-- TODO (BD): cuando exista el login, imprime aquí el nombre del usuario en sesión (con c:out) en lugar de 'Tú'. --%>
        const NOMBRE_USUARIO = 'Tú';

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

        inputComentario.addEventListener('input', function () {
            document.getElementById('contador').textContent = inputComentario.value.length;
        });

        // Crea el <article> con textContent (evita inyección de HTML)
        function crearResena(nombre, calificacion, comentario) {
            const art = document.createElement('article');
            art.className = 'resena bg-white rounded-2xl border border-cv-green/40 p-4';
            art.dataset.calificacion = calificacion;

            const cab = document.createElement('div');
            cab.className = 'flex items-center justify-between gap-3';
            const pNombre = document.createElement('p');
            pNombre.className = 'text-sm font-bold';
            pNombre.textContent = nombre;
            const pFecha = document.createElement('p');
            pFecha.className = 'text-xs text-cv-dark/70';
            pFecha.textContent = new Date().toLocaleDateString('es-HN');
            cab.appendChild(pNombre);
            cab.appendChild(pFecha);

            const pEst = document.createElement('p');
            pEst.className = 'estrellas-fijas text-cv-orange text-base mt-1';

            const pCom = document.createElement('p');
            pCom.className = 'text-sm leading-relaxed text-cv-dark/85 mt-2';
            pCom.textContent = comentario;

            art.appendChild(cab);
            art.appendChild(pEst);
            art.appendChild(pCom);
            return art;
        }

        formResena.addEventListener('submit', function (e) {
            e.preventDefault();
            const calificacion = Number(inputCalif.value);
            const comentario = inputComentario.value.trim();

            avisoResena.classList.remove('text-red-700', 'text-cv-green');
            if (calificacion < 1) { avisoResena.textContent = 'Elige una calificación de 1 a 5 estrellas.'; avisoResena.classList.add('text-red-700'); return; }
            if (comentario.length < 10) { avisoResena.textContent = 'El comentario debe tener al menos 10 caracteres.'; avisoResena.classList.add('text-red-700'); inputComentario.focus(); return; }

            /*
             * TODO (BD): aquí envía la reseña al servidor, por ejemplo:
             * fetch('<%= request.getContextPath() %>/resenas', {
             *     method: 'POST',
             *     headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
             *     body: new URLSearchParams({ productoId: 'FD-001', calificacion: calificacion, comentario: comentario })
             * }).then(...)
             * El usuario NO se envía desde el navegador: el servlet lo toma de la sesión.
             * Solo agrega la reseña a la lista cuando el servidor responda OK.
             */
            listaResenas.prepend(crearResena(NOMBRE_USUARIO, calificacion, comentario));
            actualizarResumen();

            formResena.reset();
            inputCalif.value = 0;
            pintarSelector(0);
            document.getElementById('contador').textContent = 0;
            avisoResena.textContent = '¡Gracias por tu reseña!';
            avisoResena.classList.add('text-cv-green');
        });

        actualizarResumen();
    })();
</script>
