<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mix tropical deshidratado | Crispa Verde</title>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
    <style type="text/tailwindcss">
        @theme {
            --color-cv-dark: #14471F;
            --color-cv-green: #4AA64A;
            --color-cv-orange: #F7A51D;
            --color-cv-cream: #FAFBF6;
            --font-sans: "Montserrat", ui-sans-serif, system-ui, sans-serif;
        }
    </style>
</head>
<body class="bg-cv-cream text-cv-dark font-sans antialiased min-h-screen">

    <%-- CABECERA (reemplazar por tu header compartido al modularizar) --%>
    <header class="sticky top-0 z-40 bg-cv-cream/95 backdrop-blur-md border-b border-cv-dark/10">
        <div class="max-w-6xl mx-auto px-3 py-2.5 flex items-center justify-between gap-2">
            <a href="${pageContext.request.contextPath}/" aria-label="Volver al catálogo" class="flex items-center gap-2 min-h-11">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24" aria-hidden="true"><path stroke-linecap="round" stroke-linejoin="round" d="m15 18-6-6 6-6"/></svg>
                <span class="text-sm sm:text-lg font-extrabold tracking-tight">CRISPA <span class="text-cv-green">VERDE</span></span>
            </a>
            <div class="flex items-center gap-1">
                <button type="button" aria-label="Ver carrito" class="relative p-3 rounded-full hover:bg-cv-dark/5 cursor-pointer"><svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24" aria-hidden="true"><path stroke-linecap="round" stroke-linejoin="round" d="M3 3h2l2.4 11h10.8l2-8H6M9 20h.01M17 20h.01"/></svg>
                    <span id="cartBadge" class="absolute top-1 right-1 min-w-[18px] h-[18px] px-1 rounded-full bg-cv-orange text-[11px] font-bold flex items-center justify-center">0</span>
                </button>
                <button type="button" aria-label="Perfil" class="p-3 rounded-full hover:bg-cv-dark/5 cursor-pointer"><svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24" aria-hidden="true"><path stroke-linecap="round" d="M16 6a4 4 0 1 1-8 0 4 4 0 0 1 8 0ZM4.5 20a7.5 7.5 0 0 1 15 0"/></svg></button>
            </div>
        </div>
    </header>

    <main class="max-w-6xl mx-auto px-4 py-5 pb-28 md:pb-10">

        <%-- BLOQUE DEL PRODUCTO --%>
        <div class="grid grid-cols-1 md:grid-cols-2 gap-6 md:gap-10 items-start">

            <%-- GALERÍA (cada vista será una fila de producto_imagen) --%>
            <section aria-label="Fotos del producto" class="min-w-0 md:sticky md:top-20">
                <div class="aspect-square rounded-3xl bg-white border border-dashed border-cv-dark/25 flex flex-col items-center justify-center text-center p-6">
                    <p class="text-sm font-bold">Foto del producto</p>
                    <p id="vistaActual" class="text-xs text-cv-dark/70 mt-1">Frente</p>
                </div>
                <div class="grid grid-cols-4 gap-2 mt-3"><button type="button" data-vista="Frente" aria-pressed="true" class="miniatura min-h-16 rounded-xl border-2 border-cv-green bg-white px-1 text-[11px] font-semibold cursor-pointer">Frente</button><button type="button" data-vista="Reverso" aria-pressed="false" class="miniatura min-h-16 rounded-xl border-2 border-cv-dark/10 bg-white px-1 text-[11px] font-semibold cursor-pointer">Reverso</button><button type="button" data-vista="Contenido" aria-pressed="false" class="miniatura min-h-16 rounded-xl border-2 border-cv-dark/10 bg-white px-1 text-[11px] font-semibold cursor-pointer">Contenido</button><button type="button" data-vista="En uso" aria-pressed="false" class="miniatura min-h-16 rounded-xl border-2 border-cv-dark/10 bg-white px-1 text-[11px] font-semibold cursor-pointer">En uso</button></div>
            </section>

            <div class="min-w-0 space-y-5">
                <section class="space-y-3">
                    <p class="text-xs font-bold uppercase tracking-wider text-cv-dark/70">Fruta tropical deshidratada</p>
                    <h1 class="text-2xl md:text-3xl font-extrabold leading-tight">Mix tropical: mango, piña y banano</h1>
                    <p class="text-sm text-cv-dark/80">Bolsa resellable &bull; 80 g</p>
                    <p class="text-3xl font-extrabold">L --</p>
                    <p class="text-xs text-cv-dark/70">Pagas al recibir tu pedido.</p>
                    <ul class="flex flex-wrap gap-2"><li class="px-3 py-1.5 rounded-full bg-cv-green/10 border border-cv-green/25 text-xs font-semibold">Sin azúcares añadidos</li><li class="px-3 py-1.5 rounded-full bg-cv-green/10 border border-cv-green/25 text-xs font-semibold">Sin conservantes artificiales</li><li class="px-3 py-1.5 rounded-full bg-cv-green/10 border border-cv-green/25 text-xs font-semibold">Lista para comer</li><li class="px-3 py-1.5 rounded-full bg-cv-green/10 border border-cv-green/25 text-xs font-semibold">Bolsa resellable</li></ul>
                </section>

                <%-- COMPRA: fija abajo en celular --%>
                <div class="fixed md:static bottom-0 inset-x-0 z-30 bg-white md:bg-transparent border-t md:border-0 border-cv-dark/10 p-3 md:p-0 flex gap-3">
                    <div class="flex items-center rounded-xl border border-cv-dark/20 bg-white">
                        <button type="button" id="menos" aria-label="Quitar uno" class="w-11 h-12 text-xl font-bold cursor-pointer">&minus;</button>
                        <output id="cantidad" class="w-8 text-center font-bold">1</output>
                        <button type="button" id="mas" aria-label="Agregar uno" class="w-11 h-12 text-xl font-bold cursor-pointer">+</button>
                    </div>
                    <button type="button" id="agregar" class="flex-1 min-h-12 rounded-xl bg-cv-dark hover:bg-cv-green text-white text-sm font-bold cursor-pointer">Agregar al pedido</button>
                </div>
                <p id="aviso" role="status" class="text-sm font-semibold empty:hidden"></p>

                <section class="space-y-2">
                    <h2 class="text-base font-bold">Descripción</h2>
                    <p class="text-sm leading-relaxed text-cv-dark/85">Mango, piña y banano seleccionados, con un proceso de deshidratado controlado que reduce el agua de la fruta y busca conservar su sabor, color y aroma natural. Textura suave y masticable.</p>
                </section>
                <section class="space-y-2">
                    <h2 class="text-base font-bold">Disfrútala con</h2>
                    <ul class="flex flex-wrap gap-2"><li class="px-3 py-1.5 rounded-full bg-cv-orange/20 text-xs font-semibold">Sola</li><li class="px-3 py-1.5 rounded-full bg-cv-orange/20 text-xs font-semibold">Yogurt</li><li class="px-3 py-1.5 rounded-full bg-cv-orange/20 text-xs font-semibold">Granola</li><li class="px-3 py-1.5 rounded-full bg-cv-orange/20 text-xs font-semibold">Avena</li><li class="px-3 py-1.5 rounded-full bg-cv-orange/20 text-xs font-semibold">Ensaladas</li><li class="px-3 py-1.5 rounded-full bg-cv-orange/20 text-xs font-semibold">Repostería</li></ul>
                </section>

                <section aria-label="Información del producto" class="space-y-2">
                <details class="group bg-white rounded-2xl border border-cv-dark/10" open>
                    <summary class="cursor-pointer list-none min-h-12 px-4 py-3 flex items-center justify-between gap-3 font-bold text-sm">Ingredientes<span class="text-lg group-open:rotate-45 transition-transform" aria-hidden="true">+</span></summary>
                    <div class="px-4 pb-4 text-sm leading-relaxed text-cv-dark/85"><p>Mango, piña y banano. Sin azúcares añadidos ni conservantes artificiales.</p></div>
                </details>
                <details class="group bg-white rounded-2xl border border-cv-dark/10" >
                    <summary class="cursor-pointer list-none min-h-12 px-4 py-3 flex items-center justify-between gap-3 font-bold text-sm">Sabor y textura<span class="text-lg group-open:rotate-45 transition-transform" aria-hidden="true">+</span></summary>
                    <div class="px-4 pb-4 text-sm leading-relaxed text-cv-dark/85"><dl class="divide-y divide-cv-dark/10"><div class="py-2 grid grid-cols-[7rem_1fr] gap-3"><dt class="font-semibold">Sabor</dt><dd>Dulce natural, sin acidez excesiva</dd></div><div class="py-2 grid grid-cols-[7rem_1fr] gap-3"><dt class="font-semibold">Textura</dt><dd>Suave, flexible y masticable</dd></div><div class="py-2 grid grid-cols-[7rem_1fr] gap-3"><dt class="font-semibold">Color</dt><dd>Color natural de cada fruta: amarillo, dorado y crema</dd></div><div class="py-2 grid grid-cols-[7rem_1fr] gap-3"><dt class="font-semibold">Olor</dt><dd>Aroma natural a fruta tropical</dd></div></dl></div>
                </details>
                <details class="group bg-white rounded-2xl border border-cv-dark/10" >
                    <summary class="cursor-pointer list-none min-h-12 px-4 py-3 flex items-center justify-between gap-3 font-bold text-sm">Conservación y vida útil<span class="text-lg group-open:rotate-45 transition-transform" aria-hidden="true">+</span></summary>
                    <div class="px-4 pb-4 text-sm leading-relaxed text-cv-dark/85"><p>Conservar en lugar fresco y seco, protegido del sol, la humedad y los olores fuertes. No requiere refrigeración. Después de abrir, cerrar bien la bolsa.</p><p class="mt-2"><strong>Vida útil:</strong> 6 meses desde la fecha de elaboración.</p></div>
                </details>
                <details class="group bg-white rounded-2xl border border-cv-dark/10" >
                    <summary class="cursor-pointer list-none min-h-12 px-4 py-3 flex items-center justify-between gap-3 font-bold text-sm">Elaboración<span class="text-lg group-open:rotate-45 transition-transform" aria-hidden="true">+</span></summary>
                    <div class="px-4 pb-4 text-sm leading-relaxed text-cv-dark/85"><p>Selección, lavado, pelado, cortado, deshidratado y empacado.</p></div>
                </details>
                <details class="group bg-white rounded-2xl border border-cv-dark/10" >
                    <summary class="cursor-pointer list-none min-h-12 px-4 py-3 flex items-center justify-between gap-3 font-bold text-sm">Ficha del producto<span class="text-lg group-open:rotate-45 transition-transform" aria-hidden="true">+</span></summary>
                    <div class="px-4 pb-4 text-sm leading-relaxed text-cv-dark/85"><dl class="divide-y divide-cv-dark/10"><div class="py-2 grid grid-cols-[7rem_1fr] gap-3"><dt class="font-semibold">Código</dt><dd>FD-001</dd></div><div class="py-2 grid grid-cols-[7rem_1fr] gap-3"><dt class="font-semibold">Presentación</dt><dd>Bolsa resellable tipo ziploc, grado alimenticio</dd></div><div class="py-2 grid grid-cols-[7rem_1fr] gap-3"><dt class="font-semibold">Peso neto</dt><dd>80 g</dd></div></dl></div>
                </details>
                </section>
            </div>

        </div> <%-- cierre del bloque del producto --%>

        <%-- RESEÑAS: bloque aparte, al final de la página --%>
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
    </main>

    <script>
        let cantidad = 1;
        let enPedido = 0;
        const salida = document.getElementById('cantidad');
        function cambiar(paso) {
            cantidad = Math.min(20, Math.max(1, cantidad + paso));
            salida.textContent = cantidad;
        }
        document.getElementById('menos').addEventListener('click', function () { cambiar(-1); });
        document.getElementById('mas').addEventListener('click', function () { cambiar(1); });
        document.getElementById('agregar').addEventListener('click', function () {
            enPedido += cantidad;
            document.getElementById('cartBadge').textContent = enPedido;
            document.getElementById('aviso').textContent = 'Agregado a tu pedido: ' + cantidad;
        });
        document.querySelectorAll('.miniatura').forEach(function (boton) {
            boton.addEventListener('click', function () {
                document.querySelectorAll('.miniatura').forEach(function (b) {
                    const activa = b === boton;
                    b.setAttribute('aria-pressed', activa);
                    b.classList.toggle('border-cv-green', activa);
                    b.classList.toggle('border-cv-dark/10', !activa);
                });
                document.getElementById('vistaActual').textContent = boton.dataset.vista;
            });
        });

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
    </script>
</body>
</html>
