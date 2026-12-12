<%-- Asistente de negocio (solo administración). Se incluye al final de views/privete/admin.jsp con:
     <%@ include file="componets/chatbot-admin.jsp" %>
     La burbuja sube en celular (bottom-[4.5rem]) para no tapar la barra inferior; en escritorio va a 1rem. --%>
<style>
    #cbAdmin [hidden], #cbAdminPanel[hidden] { display: none !important; }
    @keyframes cbaPunto { 0%, 80%, 100% { opacity: .25 } 40% { opacity: 1 } }
    .cba-punto { animation: cbaPunto 1.2s infinite; }
    .cba-punto:nth-child(2) { animation-delay: .2s; } .cba-punto:nth-child(3) { animation-delay: .4s; }
</style>
<div id="cbAdmin">
    <button type="button" id="cbAdminAbrir" aria-label="Abrir asistente de negocio"
            class="fixed right-4 bottom-[4.5rem] md:bottom-4 z-50 w-12 h-12 md:w-auto md:h-14 md:pl-4 md:pr-5 justify-center rounded-full bg-cv-dark hover:bg-cv-green text-white shadow-lg flex items-center gap-2 cursor-pointer">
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
    // Cada chip es una consulta que responde el servidor (/admin/chatbot) con datos reales de la base:
    // { texto, cifra, detalle, progreso? }. Lo escrito se interpreta allá por palabras clave.
    const RAIZ_CB = '${pageContext.request.contextPath}';
    const consultas = [
        { chip: 'Ventas de hoy', q: 'ventas de hoy' },
        { chip: 'Ganancia del mes', q: 'ganancia del mes' },
        { chip: 'Pedidos pendientes', q: 'pedidos pendientes' },
        { chip: 'Stock bajo', q: 'stock bajo' },
        { chip: 'Más vendido', q: 'producto más vendido' },
        { chip: 'Pérdidas del mes', q: 'pérdidas del mes' },
        { chip: 'Recuperar inventario', q: 'cuánto falta para recuperar el inventario' },
        { chip: 'Ventas del mes', q: 'ventas del mes' }
    ];
    const msgs = document.getElementById('cbAdminMsgs'), panel = document.getElementById('cbAdminPanel');
    const abrir = document.getElementById('cbAdminAbrir'), texto = document.getElementById('cbAdminTexto');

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
        if (d.cifra) { c.appendChild(el('p', 'text-3xl font-extrabold text-cv-dark', d.cifra)); }
        if (d.progreso !== undefined) {
            const barra = el('div', 'h-2.5 rounded-full bg-cv-dark/10 overflow-hidden');
            const r = el('div', 'h-full rounded-full bg-cv-green'); r.style.width = d.progreso + '%';
            barra.appendChild(r); c.appendChild(barra);
            c.appendChild(el('p', 'text-xs font-semibold', d.progreso + '% del inventario recuperado'));
        }
        if (d.detalle) { c.appendChild(el('p', 'text-xs text-cv-dark/70', d.detalle)); }
        return c;
    }
    function consultar(q) {
        q = q.trim(); if (!q) return;
        fila('yo', el('div', '', q));
        const pensando = el('div', 'inline-flex gap-1 py-1');
        pensando.innerHTML = '<i class="cba-punto w-2 h-2 rounded-full bg-cv-dark"></i><i class="cba-punto w-2 h-2 rounded-full bg-cv-dark"></i><i class="cba-punto w-2 h-2 rounded-full bg-cv-dark"></i>';
        const f = fila('bot', pensando);
        fetch(RAIZ_CB + '/admin/chatbot?q=' + encodeURIComponent(q), { headers: { 'X-Requested-With': 'fetch' }, credentials: 'same-origin' })
            .then(function (res) {
                if (res.status === 401) { window.location.href = RAIZ_CB + '/login'; throw new Error('Tu sesión terminó.'); }
                return res.json().then(function (d) {
                    if (!res.ok) { throw new Error(d.error || 'No se pudo consultar.'); }
                    return d;
                });
            })
            .then(function (d) { f.remove(); fila('bot', tarjeta(d)); })
            .catch(function (err) { f.remove(); fila('bot', el('div', '', err.message || 'No se pudo consultar. Intenta de nuevo.')); });
    }
    function abrirPanel(v) {
        panel.hidden = !v; abrir.hidden = v;
        document.body.style.overflow = v && window.innerWidth < 768 ? 'hidden' : '';
        if (v) texto.focus();
    }

    const chips = document.getElementById('cbAdminChips');
    consultas.slice(0, 6).forEach(function (c) {
        const b = el('button', 'min-h-10 px-2 rounded-xl bg-cv-cream border border-cv-dark/20 text-xs font-semibold cursor-pointer', c.chip);
        b.type = 'button';
        b.addEventListener('click', function () { consultar(c.q); });
        chips.appendChild(b);
    });
    fila('bot', el('div', '', 'Hola, pregúntame por tus ventas, ganancias, pérdidas, stock o pedidos pendientes. Respondo con los datos reales de tu negocio.'));

    abrir.addEventListener('click', function () { abrirPanel(true); });
    document.getElementById('cbAdminCerrar').addEventListener('click', function () { abrirPanel(false); });
    document.getElementById('cbAdminForm').addEventListener('submit', function (e) {
        e.preventDefault(); consultar(texto.value); texto.value = '';
    });
})();
</script>
