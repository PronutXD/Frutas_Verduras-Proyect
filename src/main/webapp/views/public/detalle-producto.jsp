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

    <main class="max-w-6xl mx-auto px-4 py-6 pb-12 space-y-6">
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
                <h2 class="font-bold">Resumen del pedido</h2>
                <ul id="lineas" class="space-y-2 text-sm"></ul>
                <dl class="border-t border-cv-dark/10 pt-3 space-y-2 text-sm">
                    <div class="flex justify-between"><dt>Subtotal</dt><dd id="subtotal">L --</dd></div>
                    <div class="flex justify-between"><dt>Forma de pago</dt><dd class="font-semibold">Contra entrega</dd></div>
                    <div class="flex justify-between text-lg font-extrabold pt-1"><dt>Total a pagar</dt><dd id="total">L --</dd></div>
                </dl>
                <button type="button" id="continuar" class="w-full min-h-12 rounded-xl bg-cv-dark hover:bg-cv-green text-white text-sm font-bold cursor-pointer">Continuar</button>
                <button type="submit" form="pasoEntrega" id="confirmar" class="hidden w-full min-h-12 rounded-xl bg-cv-dark hover:bg-cv-green text-white text-sm font-bold cursor-pointer">Confirmar pedido</button>
                <ul class="text-xs text-cv-dark/75 space-y-1.5 border-t border-cv-dark/10 pt-3">
                    <li>&bull; Pagas al recibir tu pedido.</li>
                    <li>&bull; Te contactamos para coordinar la entrega.</li>
                    <li>&bull; Podrás descargar tu comprobante.</li>
                </ul>
            </aside>
        </div>
    </main>

    <script>
        // Datos de ejemplo. precio: null se muestra como "L --"
        let carrito = [
            { id: 1, nombre: 'Mix tropical deshidratado', presentacion: 'Bolsa 80 g', precio: null, cantidad: 1 }
        ];
        let paso = 1;

        function lempiras(n) { return n === null ? 'L --' : 'L ' + n.toFixed(2); }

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
            document.getElementById('resumen').classList.toggle('hidden', id === 'vacio' || id === 'pasoListo');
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
                return '<li class="flex justify-between gap-3"><span class="min-w-0">' + p.nombre + ' &times; ' + p.cantidad + '</span><span>' +
                    lempiras(p.precio === null ? null : p.precio * p.cantidad) + '</span></li>';
            }).join('');
            const sinPrecio = carrito.some(function (p) { return p.precio === null; });
            const total = sinPrecio ? null : carrito.reduce(function (s, p) { return s + p.precio * p.cantidad; }, 0);
            document.getElementById('subtotal').textContent = lempiras(total);
            document.getElementById('total').textContent = lempiras(total);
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
        document.getElementById('continuar').addEventListener('click', function () { ver('pasoEntrega'); });
        document.getElementById('volver').addEventListener('click', pintar);
        document.getElementById('pasoEntrega').addEventListener('submit', function (e) {
            e.preventDefault();
            carrito = [];
            ver('pasoListo');
        });
        pintar();
    </script>
</body>
</html>
