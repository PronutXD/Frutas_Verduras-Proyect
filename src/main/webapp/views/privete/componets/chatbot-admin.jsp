
<%-- Asistente de negocio (SOLO administración). Se incluye dentro de views/private/admin:
     <%@ include file="/views/assets/components/private/chatbot-admin.jsp" %>
     En administración con barra inferior en celular, define :root { --chat-bottom: 4.5rem; } --%>
<style>
    #cbAdmin [hidden], #cbAdminPanel[hidden] { display: none !important; }
    @keyframes cbaPunto { 0%, 80%, 100% { opacity: .25 } 40% { opacity: 1 } }
    /* Celular: la burbuja queda por encima de la barra inferior (4.5rem) y es solo un icono; en escritorio vuelve a 1rem con texto. */
    #cbAdmin { --chat-bottom: 4.5rem; }
    @media (min-width: 768px) { #cbAdmin { --chat-bottom: 1rem; } }
    .cba-punto { animation: cbaPunto 1.2s infinite; }
    .cba-punto:nth-child(2) { animation-delay: .2s; } .cba-punto:nth-child(3) { animation-delay: .4s; }
</style>
<div id="cbAdmin">
    <button type="button" id="cbAdminAbrir" aria-label="Abrir asistente de negocio" style="bottom: var(--chat-bottom, 1rem)"
            class="fixed right-4 z-50 w-12 h-12 md:w-auto md:h-14 md:pl-4 md:pr-5 justify-center rounded-full bg-cv-dark hover:bg-cv-green text-white shadow-lg flex items-center gap-2 cursor-pointer">
        <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="#F7A51D" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M3 3v18h18"/><path d="M7 15l4-4 3 3 5-6"/></svg>
        <span class="hidden md:inline text-sm font-bold">Preguntar</span>
    </button>

    <section id="cbAdminPanel" hidden role="dialog" aria-label="Asistente de negocio"
             class="fixed z-50 inset-0 md:inset-auto md:right-4 md:bottom-4 md:w-[420px] md:h-[600px] md:max-h-[calc(100vh-2rem)] md:rounded-2xl bg-white md:border md:border-cv-dark/15 md:shadow-2xl flex flex-col overflow-hidden">
        <header class="bg-cv-dark text-white px-4 py-3 shrink-0">
            <div class="flex items-center gap-3">
                <div class="flex-1 min-w-0"><p class="font-bold leading-tight">Asistente de negocio</p>
                    <p class="text-xs text-white/75">Consulta tus ventas, gastos e inventario</p></div>
                <span class="px-2 py-1 rounded-full bg-white/15 text-[10px] font-bold">SOLO LECTURA</span>
                <button type="button" id="cbAdminCerrar" aria-label="Cerrar" class="w-11 h-11 -mr-2 text-2xl cursor-pointer">&times;</button>
            </div>
        </header>

        <div id="cbAdminMsgs" class="flex-1 overflow-y-auto p-4 space-y-3 text-sm bg-cv-cream"></div>

        <div id="cbAdminChips" class="px-4 py-2 grid grid-cols-2 gap-2 shrink-0 border-t border-cv-dark/10 bg-white"></div>

        <form id="cbAdminForm" class="p-3 border-t border-cv-dark/10 bg-white flex gap-2 shrink-0">
            <input id="cbAdminTexto" type="text" maxlength="300" autocomplete="off" placeholder="Ej: ¿cuántas ventas hubo hoy?" aria-label="Tu consulta"
                   class="flex-1 min-w-0 px-4 py-3 rounded-xl border border-cv-dark/20 text-base">
            <button type="submit" class="min-h-12 px-4 rounded-xl bg-cv-orange hover:brightness-95 text-cv-dark text-sm font-bold cursor-pointer">Consultar</button>
        </form>
    </section>
</div>

<script>
(function () {
    // CONSULTAS DE EJEMPLO con datos ficticios. En el servidor, cada "intención" ejecuta una consulta
    // SQL fija (sobre las vistas) y devuelve este mismo formato: { texto, cifra, detalle, progreso }.
    const L = function (n) { return 'L ' + n.toLocaleString('es-HN', { minimumFractionDigits: 2, maximumFractionDigits: 2 }); };
    const consultas = [
        { chip: 'Ventas de hoy', k: ['hoy', 'ventas de hoy', 'vendi'],
          datos: function () { return { texto: 'Hoy llevas 6 pedidos entregados.', cifra: L(1240), detalle: '2 pedidos pendientes por L 480.00' }; } },
        { chip: 'Pérdida del mes', k: ['perdida', 'merma', 'desperdicio', 'mercancia'],
          datos: function () { return { texto: 'Este mes se registraron mermas por:', cifra: L(310), detalle: '12 unidades ? 3.1% del inventario del mes' }; } },
        { chip: 'Recuperar inventario', k: ['falta', 'cubrir', 'recuperar', 'inventario', 'invers'],
          datos: function () { return { texto: 'El inventario costó L 8,500.00 y llevas L 5,120.00 vendidos.', cifra: L(3380), detalle: 'Faltan ~ 28 ventas al promedio de L 120 por pedido', progreso: 60 }; } },
        { chip: 'Más vendido', k: ['mas vendido', 'popular', 'top'],
          datos: function () { return { texto: 'El producto más vendido del mes es Mix tropical.', cifra: '42 uds', detalle: 'Generó L 3,360.00 en ventas' }; } },
        { chip: 'Ganancia del mes', k: ['ganancia', 'utilidad', 'beneficio'],
          datos: function () { return { texto: 'Ganancia del mes (ventas ? costos ? gastos):', cifra: L(2150), detalle: 'Ventas L 7,900 ? Costos L 4,300 ? Gastos L 1,450' }; } },
        { chip: 'Stock bajo', k: ['stock', 'agot', 'queda'],
          datos: function () { return { texto: '2 productos con stock bajo.', cifra: '2', detalle: 'Mango deshidratado (4 uds) ? Chips de verduras (6 uds)' }; } }
    ];
    const msgs = document.getElementById('cbAdminMsgs'), panel = document.getElementById('cbAdminPanel');
    const abrir = document.getElementById('cbAdminAbrir'), texto = document.getElementById('cbAdminTexto');

    function norm(t) { return t.toLowerCase().normalize('NFD').replace(/[?-?]/g, ''); }
    function el(tag, cls, txt) { const e = document.createElement(tag); if (cls) e.className = cls; if (txt !== undefined) e.textContent = txt; return e; }
    function fila(quien, nodo) {
        const f = el('div', quien === 'yo' ? 'flex justify-end' : 'flex');
        nodo.className += quien === 'yo' ? ' max-w-[85%] rounded-2xl rounded-br-sm bg-cv-dark text-white px-4 py-2.5'
                                         : ' w-full max-w-[92%] rounded-2xl rounded-bl-sm bg-white border border-cv-dark/10 px-4 py-3';
        f.appendChild(nodo); msgs.appendChild(f); msgs.scrollTop = msgs.scrollHeight; return f;
    }
    function tarjeta(d) {
        const c = el('div', 'space-y-2');
        c.appendChild(el('p', 'text-cv-dark/80', d.texto));
        c.appendChild(el('p', 'text-3xl font-extrabold text-cv-dark', d.cifra));
        if (d.progreso !== undefined) {
            const barra = el('div', 'h-2.5 rounded-full bg-cv-dark/10 overflow-hidden');
            const r = el('div', 'h-full rounded-full bg-cv-green'); r.style.width = d.progreso + '%';
            barra.appendChild(r); c.appendChild(barra);
            c.appendChild(el('p', 'text-xs font-semibold', d.progreso + '% del inventario recuperado'));
        }
        c.appendChild(el('p', 'text-xs text-cv-dark/70', d.detalle));
        c.appendChild(el('p', 'text-[10px] text-cv-dark/50 pt-1', 'Datos de ejemplo'));
        return c;
    }
    function consultar(q) {
        q = q.trim(); if (!q) return;
        fila('yo', el('div', '', q));
        const pensando = el('div', 'inline-flex gap-1 py-1');
        pensando.innerHTML = '<i class="cba-punto w-2 h-2 rounded-full bg-cv-dark"></i><i class="cba-punto w-2 h-2 rounded-full bg-cv-dark"></i><i class="cba-punto w-2 h-2 rounded-full bg-cv-dark"></i>';
        const f = fila('bot', pensando);
        // AQUÍ: fetch(contexto + '/api/chat/admin?q=' + encodeURIComponent(q)) -> { texto, cifra, detalle, progreso }
        const n = norm(q);
        const c = consultas.find(function (x) { return x.k.some(function (k) { return n.indexOf(k) !== -1; }); });
        setTimeout(function () {
            f.remove();
            if (c) fila('bot', tarjeta(c.datos()));
            else fila('bot', el('div', '', 'No entendí esa consulta. Prueba con ventas, pérdidas, ganancias, stock o recuperación del inventario.'));
        }, 700);
    }
    function abrirPanel(v) {
        panel.hidden = !v; abrir.hidden = v;
        document.body.style.overflow = v && window.innerWidth < 768 ? 'hidden' : '';
        if (v) texto.focus();
    }

    const chips = document.getElementById('cbAdminChips');
    consultas.slice(0, 4).forEach(function (c) {
        const b = el('button', 'min-h-10 px-2 rounded-xl bg-cv-cream border border-cv-dark/20 text-xs font-semibold cursor-pointer', c.chip);
        b.type = 'button';
        b.addEventListener('click', function () { consultar(c.k[0]); });
        chips.appendChild(b);
    });
    fila('bot', el('div', '', 'Hola, pregúntame por tus ventas, gastos, mermas o inventario. Por ejemplo: "¿cuánto falta para cubrir el inventario?"'));

    abrir.addEventListener('click', function () { abrirPanel(true); });
    document.getElementById('cbAdminCerrar').addEventListener('click', function () { abrirPanel(false); });
    document.getElementById('cbAdminForm').addEventListener('submit', function (e) {
        e.preventDefault(); consultar(texto.value); texto.value = '';
    });
})();
</script>
