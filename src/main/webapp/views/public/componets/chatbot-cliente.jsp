<%@ page pageEncoding="UTF-8" %>

<%-- Chatbot del cliente (preguntas frecuentes). Se incluye antes de </body>:
     <%@ include file="/views/assets/components/shared/chatbot-cliente.jsp" %>
     Requiere Tailwind y los colores cv-* de la página. Para subir el icono en una página con barra
     inferior (carrito), define en esa página: :root { --chat-bottom: 5.5rem; } --%>
<style>
    #cbCliente [hidden], #cbClientePanel[hidden] { display: none !important; }
    @keyframes cbPunto { 0%, 80%, 100% { opacity: .25 } 40% { opacity: 1 } }
    .cb-punto { animation: cbPunto 1.2s infinite; }
    .cb-punto:nth-child(2) { animation-delay: .2s; } .cb-punto:nth-child(3) { animation-delay: .4s; }
</style>
<div id="cbCliente">
    <button type="button" id="cbClienteAbrir" aria-label="Abrir asistente" style="bottom: var(--chat-bottom, 1rem)"
            class="fixed right-4 z-50 w-14 h-14 rounded-full bg-cv-dark hover:bg-cv-green text-white shadow-lg flex items-center justify-center cursor-pointer">
        <svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M21 12a8 8 0 0 1-11.6 7.1L4 20l1.1-4.6A8 8 0 1 1 21 12z"/></svg>
        <span class="absolute -top-0.5 -right-0.5 w-3.5 h-3.5 rounded-full bg-cv-orange border-2 border-white"></span>
    </button>

    <section id="cbClientePanel" hidden role="dialog" aria-label="Asistente Krocia"
             class="fixed z-50 inset-0 md:inset-auto md:right-4 md:bottom-4 md:w-[380px] md:h-[560px] md:max-h-[calc(100vh-2rem)] md:rounded-2xl bg-cv-cream md:border md:border-cv-dark/15 md:shadow-2xl flex flex-col overflow-hidden">
        <header class="bg-cv-dark text-white px-4 py-3 flex items-center gap-3 shrink-0">
            <div class="w-10 h-10 rounded-full bg-white flex items-center justify-center shrink-0"><img src="${pageContext.request.contextPath}/views/assets/img/Krocia-marca/02-isotipo/krocia-isotipo-64px.png" alt="Krocia" width="26" height="24" class="h-6 w-auto"></div>
            <div class="flex-1 min-w-0"><p class="font-bold leading-tight">Asistente Krocia</p><p class="text-xs text-white/75">Respondo tus dudas al instante</p></div>
            <button type="button" id="cbClienteCerrar" aria-label="Cerrar" class="w-11 h-11 -mr-2 text-2xl cursor-pointer">&times;</button>
        </header>

        <div id="cbClienteMsgs" class="flex-1 overflow-y-auto p-4 space-y-3 text-sm"></div>

        <div id="cbClienteChips" class="px-4 pb-2 flex gap-2 overflow-x-auto shrink-0"></div>

        <form id="cbClienteForm" class="p-3 border-t border-cv-dark/10 bg-white flex gap-2 shrink-0">
            <input id="cbClienteTexto" type="text" maxlength="200" autocomplete="off" placeholder="Escribe tu pregunta..." aria-label="Tu pregunta"
                   class="flex-1 min-w-0 px-4 py-3 rounded-xl border border-cv-dark/20 text-base">
            <button type="submit" class="min-h-12 px-4 rounded-xl bg-cv-dark hover:bg-cv-green text-white text-sm font-bold cursor-pointer">Enviar</button>
        </form>
    </section>
</div>

<script>
(function () {
    // PREGUNTAS FRECUENTES. Luego se cargan desde la tabla crispa.pregunta_frecuente (fetch a un servlet).
    const faq = [
        { p: '¿Cómo hago un pedido?', k: ['pedid', 'pedir', 'comprar', 'ordenar'], r: 'Elige tus productos, agrégalos al carrito, inicia sesión e indica tu teléfono y lugar de entrega. Nosotros te contactamos para coordinar.' },
        { p: '¿Cómo se paga?', k: ['pag', 'tarjeta', 'efectivo', 'precio', 'cuesta', 'costo'], r: 'El pago es contra entrega: pagas al recibir tu pedido. No hay pagos en línea.' },
        { p: '¿Hacen entregas?', k: ['entreg', 'envio', 'domicilio', 'llevan'], r: 'Sí, coordinamos la entrega contigo por teléfono o WhatsApp una vez recibido tu pedido.' },
        { p: '¿Cuánto dura el producto?', k: ['dura', 'vence', 'vida', 'caducidad', 'conserv'], r: 'Bien cerrado y en lugar fresco y seco, dura hasta 6 meses. Una vez abierto, ciérralo bien y consúmelo pronto.' },
        { p: '¿Necesito una cuenta?', k: ['cuenta', 'registr', 'sesion'], r: 'Sí, para hacer un pedido necesitas una cuenta, así podemos contactarte y guardar tu historial.' },
        { p: '¿Dónde descargo mi comprobante?', k: ['comprobante', 'factura', 'pdf', 'recibo'], r: 'En tu perfil, en "Mis pedidos". Es un comprobante de pedido, no una factura fiscal.' }
    ];
    const msgs = document.getElementById('cbClienteMsgs'), panel = document.getElementById('cbClientePanel');
    const abrir = document.getElementById('cbClienteAbrir'), texto = document.getElementById('cbClienteTexto');

    function norm(t) { return t.toLowerCase().normalize('NFD').replace(/[?-?]/g, ''); }
    function burbuja(quien, contenido) {
        const d = document.createElement('div');
        d.className = quien === 'yo' ? 'flex justify-end' : 'flex';
        const b = document.createElement('div');
        b.className = quien === 'yo' ? 'max-w-[85%] rounded-2xl rounded-br-sm bg-cv-dark text-white px-4 py-2.5' : 'max-w-[85%] rounded-2xl rounded-bl-sm bg-white border border-cv-dark/10 px-4 py-2.5';
        if (typeof contenido === 'string') b.textContent = contenido; else b.appendChild(contenido);
        d.appendChild(b); msgs.appendChild(d); msgs.scrollTop = msgs.scrollHeight; return d;
    }
    function responder(q) {
        const n = norm(q);
        const hit = faq.find(function (f) { return f.k.some(function (k) { return n.indexOf(k) !== -1; }); });
        return hit ? hit.r : 'No tengo esa respuesta todavía. Escríbenos por WhatsApp y te ayudamos personalmente.';
    }
    function preguntar(q) {
        q = q.trim(); if (!q) return;
        burbuja('yo', q);
        const pensando = document.createElement('span');
        pensando.className = 'inline-flex gap-1 py-1';
        pensando.innerHTML = '<i class="cb-punto w-2 h-2 rounded-full bg-cv-dark"></i><i class="cb-punto w-2 h-2 rounded-full bg-cv-dark"></i><i class="cb-punto w-2 h-2 rounded-full bg-cv-dark"></i>';
        const fila = burbuja('bot', pensando);
        // AQUÍ: fetch(contexto + '/api/chat/cliente?q=' + encodeURIComponent(q)) y mostrar la respuesta del servidor.
        setTimeout(function () { fila.remove(); burbuja('bot', responder(q)); }, 600);
    }
    function abrirPanel(v) {
        panel.hidden = !v; abrir.hidden = v;
        document.body.style.overflow = v && window.innerWidth < 768 ? 'hidden' : '';
        if (v) texto.focus();
    }

    const chips = document.getElementById('cbClienteChips');
    faq.slice(0, 4).forEach(function (f) {
        const b = document.createElement('button');
        b.type = 'button'; b.textContent = f.p;
        b.className = 'shrink-0 min-h-10 px-3 rounded-full bg-white border border-cv-dark/20 text-xs font-semibold cursor-pointer whitespace-nowrap';
        b.addEventListener('click', function () { preguntar(f.p); });
        chips.appendChild(b);
    });
    burbuja('bot', '¡Hola! Soy el asistente de Krocia. Pregúntame sobre pedidos, pagos, entregas o nuestros productos.');

    abrir.addEventListener('click', function () { abrirPanel(true); });
    document.getElementById('cbClienteCerrar').addEventListener('click', function () { abrirPanel(false); });
    document.getElementById('cbClienteForm').addEventListener('submit', function (e) {
        e.preventDefault(); preguntar(texto.value); texto.value = '';
    });
})();
</script>
