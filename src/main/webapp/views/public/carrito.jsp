<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mi pedido | Crispa Verde</title>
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
        @media (max-width: 1023px) {
            #resumen:not(.abierto) { display: none; }
            #resumen.abierto { position: fixed; left: 0; right: 0; bottom: 0; z-index: 50; max-height: 85vh; overflow-y: auto; border-radius: 1rem 1rem 0 0; }
        }
        #resumen[hidden], #barra[hidden], #fondo[hidden] { display: none !important; }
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
                <button type="button" aria-label="Perfil" class="p-3 rounded-full hover:bg-cv-dark/5 cursor-pointer"><svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24" aria-hidden="true"><path stroke-linecap="round" d="M16 6a4 4 0 1 1-8 0 4 4 0 0 1 8 0ZM4.5 20a7.5 7.5 0 0 1 15 0"/></svg></button>
            </div>
        </div>
    </header>

    <main class="max-w-6xl mx-auto px-4 py-6 pb-28 lg:pb-12 space-y-6">
        <div class="flex flex-col sm:flex-row sm:items-end sm:justify-between gap-4">
            <h1 id="titulo" class="text-2xl md:text-3xl font-extrabold">Mi pedido</h1>
            <ol id="pasos" class="flex items-center gap-2 text-xs font-bold" aria-label="Pasos del pedido">
                <li data-p="1" class="px-3 py-1.5 rounded-full">1 Productos</li>
                <li aria-hidden="true" class="text-cv-dark/40">&rsaquo;</li>
                <li data-p="2" class="px-3 py-1.5 rounded-full">2 Entrega</li>
                <li aria-hidden="true" class="text-cv-dark/40">&rsaquo;</li>
                <li data-p="3" class="px-3 py-1.5 rounded-full">3 Listo</li>
            </ol>
        </div>

        <div class="grid grid-cols-1 lg:grid-cols-[minmax(0,1fr)_380px] gap-6 items-start">

            <%-- COLUMNA IZQUIERDA: cambia según el paso --%>
            <div class="min-w-0 space-y-4">
                <section id="pasoCarrito" class="space-y-4">
                    <ul id="lista" class="space-y-3"></ul>
                    <a href="${pageContext.request.contextPath}/" class="inline-flex items-center min-h-11 text-sm font-semibold underline">&larr; Seguir comprando</a>

                    <%-- Cómo funciona --%>
                    <div class="grid grid-cols-1 sm:grid-cols-3 gap-3">
                        <div class="rounded-2xl bg-cv-dark text-white p-4 space-y-1"><p class="text-xs font-bold text-cv-orange">1. Pides</p><p class="text-sm">Eliges tus productos y envías el pedido.</p></div>
                        <div class="rounded-2xl bg-cv-dark text-white p-4 space-y-1"><p class="text-xs font-bold text-cv-orange">2. Coordinamos</p><p class="text-sm">Te contactamos por teléfono o WhatsApp.</p></div>
                        <div class="rounded-2xl bg-cv-dark text-white p-4 space-y-1"><p class="text-xs font-bold text-cv-orange">3. Pagas al recibir</p><p class="text-sm">Sin pagos en línea, pagas al entregarte.</p></div>
                    </div>

                    <%-- Sugerencias (luego se llenan desde la BD) --%>
                    <div class="space-y-3 pt-2">
                        <h2 class="font-bold">Quizá también te guste</h2>
                        <ul id="sugeridos" class="grid grid-cols-2 md:grid-cols-3 gap-3"></ul>
                    </div>
                </section>

                <div id="vacio" class="hidden bg-white rounded-2xl border border-cv-dark/10 p-4 md:p-5 text-center space-y-3 py-12">
                    <p class="font-bold">Tu pedido está vacío</p>
                    <a href="${pageContext.request.contextPath}/" class="inline-block px-5 py-3 rounded-xl bg-cv-dark text-white text-sm font-bold">Ver productos</a>
                </div>

                <%-- PASO 2: ENTREGA (aquí se exigirá la sesión iniciada) --%>
                <form id="pasoEntrega" class="hidden bg-white rounded-2xl border border-cv-dark/10 p-4 md:p-5 space-y-4">
                    <h2 class="font-bold">¿Dónde te lo entregamos?</h2>
                    <p class="text-xs text-cv-dark/70">Usaremos estos datos solo para gestionar tu pedido.</p>
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                        <div><label for="telefono" class="block text-xs font-semibold mb-1">Teléfono o WhatsApp</label>
                            <input id="telefono" type="tel" required maxlength="20" autocomplete="tel" class="w-full px-3 py-3 rounded-xl border border-cv-dark/20 bg-white text-base"></div>
                        <div><label for="lugar" class="block text-xs font-semibold mb-1">Lugar de entrega</label>
                            <input id="lugar" type="text" required maxlength="255" class="w-full px-3 py-3 rounded-xl border border-cv-dark/20 bg-white text-base"></div>
                    </div>
                    <button type="button" id="volver" class="min-h-11 text-sm font-semibold underline cursor-pointer">&larr; Volver a mi pedido</button>
                </form>

                <%-- PASO 3: CONFIRMACIÓN --%>
                <section id="pasoListo" class="hidden bg-white rounded-2xl border border-cv-dark/10 p-4 md:p-5 text-center space-y-3 py-12">
                    <p class="text-xl font-extrabold">Recibimos tu pedido</p>
                    <span class="inline-block px-3 py-1 rounded-full bg-cv-orange/25 text-xs font-bold">PENDIENTE</span>
                    <p class="text-sm text-cv-dark/75 max-w-md mx-auto">Te contactaremos para coordinar la entrega. Pagas al recibirlo.</p>
                    <button type="button" disabled class="min-h-12 px-5 rounded-xl border border-cv-dark/20 text-sm font-bold opacity-60">Descargar comprobante (pendiente de conectar)</button>
                </section>
            </div>

            <%-- COLUMNA DERECHA: resumen fijo --%>
            <aside id="resumen" aria-label="Resumen del pedido" class="lg:sticky lg:top-20 bg-white rounded-2xl border border-cv-dark/10 p-4 md:p-5 space-y-4">
                <div class="flex items-center justify-between"><h2 class="font-bold">Resumen del pedido</h2>
                    <button type="button" id="cerrarResumen" class="lg:hidden w-11 h-11 -mr-2 text-xl cursor-pointer" aria-label="Cerrar resumen">&times;</button></div>
                <ul id="lineas" class="space-y-3 text-sm"></ul>
                <dl class="border-t border-cv-dark/10 pt-3 space-y-2 text-sm">
                    <div class="flex justify-between"><dt>Subtotal</dt><dd id="subtotal">L --</dd></div>
                    <div class="flex justify-between"><dt>Forma de pago</dt><dd class="font-semibold">Contra entrega</dd></div>
                    <div class="flex justify-between text-lg font-extrabold pt-1"><dt>Total a pagar</dt><dd id="total">L --</dd></div>
                </dl>
                <button type="button" id="continuar" class="w-full min-h-12 rounded-xl bg-cv-dark hover:bg-cv-green text-white text-sm font-bold cursor-pointer">Continuar</button>
                <button type="submit" form="pasoEntrega" id="confirmar" class="hidden w-full min-h-12 rounded-xl bg-cv-dark hover:bg-cv-green text-white text-sm font-bold cursor-pointer">Confirmar pedido</button>
                <div class="rounded-xl bg-cv-green/10 p-3 text-xs space-y-1"><p class="font-bold">¿Dudas con tu pedido?</p><p>Escríbenos y te ayudamos antes de confirmar.</p></div>
                <ul class="text-xs text-cv-dark/75 space-y-1.5 border-t border-cv-dark/10 pt-3">
                    <li>&bull; Pagas al recibir tu pedido.</li>
                    <li>&bull; Te contactamos para coordinar la entrega.</li>
                    <li>&bull; Podrás descargar tu comprobante.</li>
                </ul>
            </aside>
        </div>
    </main>

    <%-- Barra flotante (solo celular / tablet) --%>
    <div id="fondo" hidden class="fixed inset-0 z-40 bg-black/40 lg:hidden"></div>
    <div id="barra" class="fixed bottom-0 inset-x-0 z-30 lg:hidden bg-white border-t border-cv-dark/10 shadow-[0_-4px_16px_rgba(0,0,0,0.08)] px-4 py-3 flex items-center gap-3">
        <div class="min-w-0 flex-1"><p class="text-xs text-cv-dark/70 whitespace-nowrap">Total a pagar (<span id="barraItems">0</span>)</p><p id="barraTotal" class="text-lg font-extrabold leading-tight">L --</p></div>
        <button type="button" id="barraBtn" class="min-h-12 px-5 rounded-xl bg-cv-dark hover:bg-cv-green text-white text-sm font-bold cursor-pointer">Continuar</button>
    </div>

    <script>
        // Datos de ejemplo. precio: null se muestra como "L --"
        let carrito = [
            { id: 1, nombre: 'Mix tropical deshidratado', presentacion: 'Bolsa 80 g', precio: null, cantidad: 1 }
        ];
        let paso = 1;

        function lempiras(n) { return n === null ? 'L --' : 'L ' + n.toFixed(2); }

        function abrirResumen() {
            document.getElementById('resumen').classList.add('abierto');
            document.getElementById('fondo').hidden = false;
        }
        function cerrarResumen() {
            document.getElementById('resumen').classList.remove('abierto');
            document.getElementById('fondo').hidden = true;
        }

        function ver(id) {
            ['pasoCarrito', 'vacio', 'pasoEntrega', 'pasoListo'].forEach(function (s) {
                document.getElementById(s).classList.toggle('hidden', s !== id);
            });
            paso = id === 'pasoEntrega' ? 2 : id === 'pasoListo' ? 3 : 1;
            document.getElementById('titulo').textContent = ['Mi pedido', 'Datos de entrega', 'Pedido enviado'][paso - 1];
            document.querySelectorAll('#pasos [data-p]').forEach(function (li) {
                const activo = Number(li.dataset.p) === paso;
                li.classList.toggle('bg-cv-dark', activo);
                li.classList.toggle('text-white', activo);
                li.classList.toggle('bg-white', !activo);
            });
            document.getElementById('continuar').classList.toggle('hidden', paso !== 1);
            document.getElementById('confirmar').classList.toggle('hidden', paso !== 2);
            const sinResumen = id === 'vacio' || id === 'pasoListo';
            document.getElementById('resumen').hidden = sinResumen;
            document.getElementById('barra').hidden = sinResumen;
            document.getElementById('barraBtn').textContent = paso === 1 ? 'Continuar' : 'Confirmar pedido';
            cerrarResumen();
            window.scrollTo(0, 0);
        }

        function pintar() {
            if (carrito.length === 0) { ver('vacio'); return; }
            const boton = 'class="w-11 h-11 text-xl font-bold cursor-pointer"';
            document.getElementById('lista').innerHTML = carrito.map(function (p, i) {
                return '<li class="bg-white rounded-2xl border border-cv-dark/10 p-3 md:p-4 flex gap-4">' +
                    '<div class="w-20 h-20 md:w-28 md:h-28 shrink-0 rounded-xl bg-cv-cream border border-dashed border-cv-dark/25 flex items-center justify-center text-xs">Foto</div>' +
                    '<div class="flex-1 min-w-0 flex flex-col justify-between gap-2">' +
                        '<div class="flex justify-between gap-3"><div><p class="text-sm md:text-base font-bold">' + p.nombre + '</p><p class="text-xs text-cv-dark/70">' + p.presentacion + ' &bull; ' + lempiras(p.precio) + ' c/u</p></div>' +
                        '<strong class="text-sm md:text-base">' + lempiras(p.precio === null ? null : p.precio * p.cantidad) + '</strong></div>' +
                        '<div class="flex flex-wrap items-center justify-between gap-2">' +
                            '<div class="flex items-center rounded-xl border border-cv-dark/20">' +
                                '<button type="button" data-i="' + i + '" data-paso="-1" aria-label="Quitar uno" ' + boton + '>&minus;</button>' +
                                '<span class="w-8 text-center font-bold">' + p.cantidad + '</span>' +
                                '<button type="button" data-i="' + i + '" data-paso="1" aria-label="Agregar uno" ' + boton + '>+</button>' +
                            '</div>' +
                            '<button type="button" data-eliminar="' + i + '" class="min-h-11 px-2 text-xs font-semibold underline cursor-pointer">Eliminar</button>' +
                        '</div>' +
                    '</div></li>';
            }).join('');
            document.getElementById('lineas').innerHTML = carrito.map(function (p) {
                return '<li class="flex items-center gap-3"><div class="w-12 h-12 shrink-0 rounded-lg bg-cv-cream border border-dashed border-cv-dark/25"></div>' +
                    '<div class="min-w-0 flex-1"><p class="font-semibold leading-tight">' + p.nombre + '</p><p class="text-xs text-cv-dark/70">' + p.presentacion + ' &times; ' + p.cantidad + '</p></div><span class="font-semibold">' +
                    lempiras(p.precio === null ? null : p.precio * p.cantidad) + '</span></li>';
            }).join('');
            const sinPrecio = carrito.some(function (p) { return p.precio === null; });
            const total = sinPrecio ? null : carrito.reduce(function (s, p) { return s + p.precio * p.cantidad; }, 0);
            document.getElementById('subtotal').textContent = lempiras(total);
            document.getElementById('total').textContent = lempiras(total);
            document.getElementById('barraTotal').textContent = lempiras(total);
            document.getElementById('barraItems').textContent = carrito.reduce(function (s, p) { return s + p.cantidad; }, 0);
            ver('pasoCarrito');
        }

        document.getElementById('lista').addEventListener('click', function (e) {
            const b = e.target.closest('button');
            if (!b) return;
            if (b.dataset.eliminar !== undefined) {
                carrito.splice(Number(b.dataset.eliminar), 1);
            } else {
                const p = carrito[Number(b.dataset.i)];
                p.cantidad = Math.min(20, Math.max(1, p.cantidad + Number(b.dataset.paso)));
            }
            pintar();
        });
        document.getElementById('barraBtn').addEventListener('click', function () {
            if (paso === 1) abrirResumen(); else document.getElementById('pasoEntrega').requestSubmit();
        });
        document.getElementById('cerrarResumen').addEventListener('click', cerrarResumen);
        document.getElementById('fondo').addEventListener('click', cerrarResumen);
        document.getElementById('continuar').addEventListener('click', function () { ver('pasoEntrega'); });
        document.getElementById('volver').addEventListener('click', pintar);
        document.getElementById('pasoEntrega').addEventListener('submit', function (e) {
            e.preventDefault();
            carrito = [];
            ver('pasoListo');
        });
        const sugeridos = [
            { nombre: 'Mango deshidratado', det: 'Bolsa 80 g' },
            { nombre: 'Mix de frutas', det: 'Frasco' },
            { nombre: 'Chips de verduras', det: 'Bolsa 50 g' }
        ];
        document.getElementById('sugeridos').innerHTML = sugeridos.map(function (p) {
            return '<li class="bg-white rounded-2xl border border-cv-dark/10 p-3 space-y-2 last:hidden md:last:block">' +
                '<div class="aspect-square rounded-xl bg-cv-cream border border-dashed border-cv-dark/25 flex items-center justify-center text-xs">Foto</div>' +
                '<p class="text-sm font-bold leading-tight">' + p.nombre + '</p>' +
                '<div class="flex items-center justify-between gap-2"><span class="text-xs text-cv-dark/70">' + p.det + '</span>' +
                '<a href="${pageContext.request.contextPath}/" class="min-h-9 inline-flex items-center px-3 rounded-lg bg-cv-green/15 text-xs font-bold">Ver</a></div></li>';
        }).join('');
        pintar();
    </script>
</body>
</html>
