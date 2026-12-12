<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:if test="${items == null}"><c:redirect url="/carrito"/></c:if>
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
    <%-- El botón del chatbot sube para no tapar la barra inferior (Continuar); sin barra o en escritorio vuelve abajo. --%>
    <style>
        :root { --chat-bottom: 5.5rem; }
        :root.sin-barra { --chat-bottom: 1rem; }
        @media (min-width: 1024px) { :root { --chat-bottom: 1rem; } }
    </style>
</head>
<body class="bg-cv-cream text-cv-dark font-sans antialiased min-h-screen">

    <%@ include file="componets/navbars/navbar-carrito.jsp" %>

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
                <%@ include file="componets/carrito/producto.jsp" %>

                <%@ include file="componets/carrito/entrega.jsp" %>

                <%@ include file="componets/carrito/listo.jsp" %>
            </div>

            <%-- COLUMNA DERECHA: resumen fijo --%>
            <%@ include file="componets/carrito/resumen-pedido.jsp" %>
        </div>
    </main>

    <%@ include file="componets/carrito/barra-flotante.jsp" %>

    <%-- SCRIPT DE LA PÁGINA: controla el flujo (pasos, carrito, resumen y botones) de todos los componentes.
         Va aquí porque toca elementos de varios componentes a la vez. Los sugeridos tienen su propio script. --%>
    <script>
        // Lo llena CarritoServlet (abrir siempre con /carrito)
        let carrito = ${empty carritoJson ? '[]' : carritoJson};
        const base = '${pageContext.request.contextPath}';

        function sincronizar(accion, p) {
            return fetch(base + '/carrito', {
                method: 'POST',
                body: new URLSearchParams({ accion: accion, productoId: p.id, cantidad: p.cantidad })
            });
        }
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
            document.documentElement.classList.toggle('sin-barra', sinResumen);
            document.getElementById('barraBtn').textContent = paso === 1 ? 'Continuar' : 'Confirmar pedido';
            cerrarResumen();
            window.scrollTo(0, 0);
        }

        function esc(t) {
            const d = document.createElement('div');
            d.textContent = t;
            return d.innerHTML.replace(/"/g, '&quot;');
        }

        function pintar() {
            if (carrito.length === 0) { ver('vacio'); return; }
            const boton = 'class="w-11 h-11 text-xl font-bold cursor-pointer"';
            document.getElementById('lista').innerHTML = carrito.map(function (p, i) {
                return '<li class="bg-white rounded-2xl border border-cv-dark/10 p-3 md:p-4 flex gap-4">' +
                    (p.imagen ? '<img referrerpolicy="no-referrer" src="' + esc(p.imagen) + '" alt="" class="w-20 h-20 md:w-28 md:h-28 shrink-0 rounded-xl object-cover">'
                              : '<div class="w-20 h-20 md:w-28 md:h-28 shrink-0 rounded-xl bg-cv-cream border border-dashed border-cv-dark/25 flex items-center justify-center text-xs">Foto</div>') +
                    '<div class="flex-1 min-w-0 flex flex-col justify-between gap-2">' +
                        '<div class="flex justify-between gap-3"><div><p class="text-sm md:text-base font-bold">' + esc(p.nombre) + '</p><p class="text-xs text-cv-dark/70">' + esc(p.presentacion) + ' &bull; ' + lempiras(p.precio) + ' c/u</p></div>' +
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
                return '<li class="flex items-center gap-3">' +
                    (p.imagen ? '<img referrerpolicy="no-referrer" src="' + esc(p.imagen) + '" alt="" class="w-12 h-12 shrink-0 rounded-lg object-cover border border-cv-dark/10">'
                              : '<div class="w-12 h-12 shrink-0 rounded-lg bg-cv-cream border border-dashed border-cv-dark/25"></div>') +
                    '<div class="min-w-0 flex-1"><p class="font-semibold leading-tight">' + esc(p.nombre) + '</p><p class="text-xs text-cv-dark/70">' + esc(p.presentacion) + ' &times; ' + p.cantidad + '</p></div><span class="font-semibold">' +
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
                const quitado = carrito.splice(Number(b.dataset.eliminar), 1)[0];
                sincronizar('eliminar', quitado);
            } else {
                const p = carrito[Number(b.dataset.i)];
                p.cantidad = Math.min(20, Math.max(1, p.cantidad + Number(b.dataset.paso)));
                sincronizar('cantidad', p);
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
        let enviando = false;
        document.getElementById('pasoEntrega').addEventListener('submit', async function (e) {
            e.preventDefault();
            if (enviando) return;
            enviando = true;
            try {
                const r = await fetch(base + '/pedido', { method: 'POST', body: new URLSearchParams(new FormData(this)) });
                if (r.status === 201) {
                    const pedidoId = (await r.text()).trim();
                    document.getElementById('btnComprobante').href = base + '/comprobante?pedido=' + pedidoId;
                    carrito = [];
                    ver('pasoListo');
                } else if (r.status === 401) {
                    location.href = base + '/views/public/auth.jsp?modo=login&volver=/carrito';
                } else if (r.status === 409) {
                    alert('Un producto ya no está disponible. Revisa tu pedido.');
                    location.href = base + '/carrito';
                } else {
                    alert('No se pudo enviar el pedido. Revisa los datos e intenta de nuevo.');
                }
            } catch (err) {
                alert('Sin conexión. Intenta de nuevo.');
            } finally {
                enviando = false;
            }
        });
        pintar();
    </script>
     <%@ include file="componets/chatbot-cliente.jsp" %>
</body>
</html>
