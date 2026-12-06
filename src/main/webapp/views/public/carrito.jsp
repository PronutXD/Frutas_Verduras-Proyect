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

    <main class="max-w-3xl mx-auto px-4 py-5 pb-12 space-y-4">
        <h1 id="titulo" class="text-2xl font-extrabold">Mi pedido</h1>

        <%-- PASO 1: PRODUCTOS --%>
        <section id="pasoCarrito" class="space-y-4">
            <ul id="lista" class="space-y-3"></ul>
            <div class="bg-white rounded-2xl border border-cv-dark/10 p-4 space-y-2">
                <div class="flex justify-between text-lg font-extrabold"><span>Total a pagar</span><span id="total">L --</span></div>
                <p class="text-xs text-cv-dark/70">Forma de pago: contra entrega.</p>
            </div>
            <button type="button" id="continuar" class="w-full min-h-12 rounded-xl bg-cv-dark hover:bg-cv-green text-white text-sm font-bold cursor-pointer">Continuar</button>
        </section>

        <div id="vacio" class="hidden bg-white rounded-2xl border border-cv-dark/10 p-4 text-center space-y-3 py-10">
            <p class="font-bold">Tu pedido está vacío</p>
            <a href="${pageContext.request.contextPath}/" class="inline-block px-5 py-3 rounded-xl bg-cv-dark text-white text-sm font-bold">Ver productos</a>
        </div>

        <%-- PASO 2: ENTREGA (aquí se exigirá la sesión iniciada) --%>
        <form id="pasoEntrega" class="hidden bg-white rounded-2xl border border-cv-dark/10 p-4 space-y-3">
            <p class="text-xs text-cv-dark/70">Usaremos estos datos solo para gestionar tu pedido.</p>
            <div><label for="telefono" class="block text-xs font-semibold mb-1">Teléfono o WhatsApp</label>
                <input id="telefono" type="tel" required maxlength="20" autocomplete="tel" class="w-full px-3 py-3 rounded-xl border border-cv-dark/20 bg-white text-base"></div>
            <div><label for="lugar" class="block text-xs font-semibold mb-1">Lugar de entrega</label>
                <input id="lugar" type="text" required maxlength="255" class="w-full px-3 py-3 rounded-xl border border-cv-dark/20 bg-white text-base"></div>
            <p class="text-sm font-semibold">Pagas al recibir tu pedido.</p>
            <button type="submit" class="w-full min-h-12 rounded-xl bg-cv-dark hover:bg-cv-green text-white text-sm font-bold cursor-pointer">Confirmar pedido</button>
            <button type="button" id="volver" class="w-full min-h-11 text-sm font-semibold underline cursor-pointer">Volver a mi pedido</button>
        </form>

        <%-- PASO 3: CONFIRMACIÓN --%>
        <section id="pasoListo" class="hidden bg-white rounded-2xl border border-cv-dark/10 p-4 text-center space-y-3 py-8">
            <p class="text-lg font-extrabold">Recibimos tu pedido</p>
            <span class="inline-block px-3 py-1 rounded-full bg-cv-orange/25 text-xs font-bold">PENDIENTE</span>
            <p class="text-sm text-cv-dark/75">Te contactaremos para coordinar la entrega. Pagas al recibirlo.</p>
            <button type="button" disabled class="w-full min-h-12 rounded-xl border border-cv-dark/20 text-sm font-bold opacity-60">Descargar comprobante (pendiente de conectar)</button>
        </section>
    </main>

    <script>
        // Datos de ejemplo. precio: null se muestra como "L --"
        let carrito = [
            { id: 1, nombre: 'Mix tropical deshidratado', presentacion: 'Bolsa 80 g', precio: null, cantidad: 1 }
        ];

        function lempiras(n) { return n === null ? 'L --' : 'L ' + n.toFixed(2); }

        function ver(id) {
            ['pasoCarrito', 'vacio', 'pasoEntrega', 'pasoListo'].forEach(function (s) {
                document.getElementById(s).classList.toggle('hidden', s !== id);
            });
            document.getElementById('titulo').textContent =
                id === 'pasoEntrega' ? 'Datos de entrega' : id === 'pasoListo' ? 'Pedido enviado' : 'Mi pedido';
            window.scrollTo(0, 0);
        }

        function pintar() {
            if (carrito.length === 0) { ver('vacio'); return; }
            const boton = 'class="w-11 h-11 text-xl font-bold cursor-pointer"';
            document.getElementById('lista').innerHTML = carrito.map(function (p, i) {
                return '<li class="bg-white rounded-2xl border border-cv-dark/10 p-3 flex gap-3">' +
                    '<div class="w-16 h-16 shrink-0 rounded-xl bg-cv-cream border border-dashed border-cv-dark/25 flex items-center justify-center text-[11px]">Foto</div>' +
                    '<div class="flex-1 min-w-0 space-y-2">' +
                        '<div><p class="text-sm font-bold">' + p.nombre + '</p><p class="text-xs text-cv-dark/70">' + p.presentacion + ' &bull; ' + lempiras(p.precio) + '</p></div>' +
                        '<div class="flex flex-wrap items-center justify-between gap-2">' +
                            '<div class="flex items-center rounded-xl border border-cv-dark/20">' +
                                '<button type="button" data-i="' + i + '" data-paso="-1" aria-label="Quitar uno" ' + boton + '>&minus;</button>' +
                                '<span class="w-8 text-center font-bold">' + p.cantidad + '</span>' +
                                '<button type="button" data-i="' + i + '" data-paso="1" aria-label="Agregar uno" ' + boton + '>+</button>' +
                            '</div>' +
                            '<strong class="text-sm">' + lempiras(p.precio === null ? null : p.precio * p.cantidad) + '</strong>' +
                        '</div>' +
                        '<button type="button" data-eliminar="' + i + '" class="min-h-9 text-xs font-semibold underline cursor-pointer">Eliminar</button>' +
                    '</div></li>';
            }).join('');
            const sinPrecio = carrito.some(function (p) { return p.precio === null; });
            document.getElementById('total').textContent = lempiras(sinPrecio ? null :
                carrito.reduce(function (s, p) { return s + p.precio * p.cantidad; }, 0));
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
