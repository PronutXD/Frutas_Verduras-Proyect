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

        <div class="shrink-0 border-t border-cv-dark/10 bg-white p-3 max-h-[45%] overflow-y-auto">
            <p class="text-xs font-bold text-cv-dark/70 mb-2">Elige tu pregunta</p>
            <div id="cbClienteChips" class="flex flex-col gap-2"></div>
        </div>
    </section>
</div>

<script>
(function () {
    // El cliente solo elige entre preguntas predefinidas (tabla crispa.pregunta_frecuente): /chat/preguntas trae
    // la lista y /chat/cliente?id=N la respuesta. La última opción lo manda al soporte de las redes sociales.
    const RAIZ_CB = '${pageContext.request.contextPath}';
    const SIN_CONEXION = 'No pude consultar la información ahora. Intenta de nuevo en unos minutos o escríbenos por nuestras redes sociales.';
    const REDES = [
        { nombre: 'Facebook', url: 'https://www.facebook.com/share/1LrR8QXyQy/?mibextid=wwXIfr' },
        { nombre: 'Instagram', url: 'https://www.instagram.com/krocia1' }
    ];
    const msgs = document.getElementById('cbClienteMsgs'), panel = document.getElementById('cbClientePanel');
    const abrir = document.getElementById('cbClienteAbrir'), chips = document.getElementById('cbClienteChips');

    function burbuja(quien, contenido) {
        const d = document.createElement('div');
        d.className = quien === 'yo' ? 'flex justify-end' : 'flex';
        const b = document.createElement('div');
        b.className = quien === 'yo' ? 'max-w-[85%] rounded-2xl rounded-br-sm bg-cv-dark text-white px-4 py-2.5' : 'max-w-[85%] rounded-2xl rounded-bl-sm bg-white border border-cv-dark/10 px-4 py-2.5';
        if (typeof contenido === 'string') b.textContent = contenido; else b.appendChild(contenido);
        d.appendChild(b); msgs.appendChild(d); msgs.scrollTop = msgs.scrollHeight; return d;
    }
    function puntos() {
        const s = document.createElement('span');
        s.className = 'inline-flex gap-1 py-1';
        s.innerHTML = '<i class="cb-punto w-2 h-2 rounded-full bg-cv-dark"></i><i class="cb-punto w-2 h-2 rounded-full bg-cv-dark"></i><i class="cb-punto w-2 h-2 rounded-full bg-cv-dark"></i>';
        return s;
    }
    function preguntar(texto, id) {
        burbuja('yo', texto);
        const fila = burbuja('bot', puntos());
        fetch(RAIZ_CB + '/chat/cliente?id=' + encodeURIComponent(id), { credentials: 'same-origin' })
            .then(function (res) { return res.json().then(function (d) { if (!res.ok) { throw new Error(d.error || SIN_CONEXION); } return d; }); })
            .then(function (d) { fila.remove(); burbuja('bot', d.texto); })
            .catch(function (err) { fila.remove(); burbuja('bot', err.message || SIN_CONEXION); });
    }
    // "Mi duda no está": no hay chatbot de redes, así que se le indica dónde escribirnos.
    function otraDuda(texto) {
        burbuja('yo', texto);
        const c = document.createElement('div');
        c.className = 'space-y-2';
        const p = document.createElement('p');
        p.textContent = 'Para esa duda, escríbenos directamente a nuestro soporte en redes sociales y te atendemos personalmente:';
        c.appendChild(p);
        REDES.forEach(function (r) {
            const a = document.createElement('a');
            a.href = r.url; a.target = '_blank'; a.rel = 'noopener noreferrer';
            a.className = 'block min-h-11 px-4 py-2.5 rounded-xl bg-cv-dark hover:bg-cv-green text-white text-center font-bold';
            a.textContent = 'Ir a ' + r.nombre;
            c.appendChild(a);
        });
        burbuja('bot', c);
    }
    function boton(texto, clase, accion) {
        const b = document.createElement('button');
        b.type = 'button'; b.textContent = texto;
        b.className = 'w-full min-h-11 px-4 py-2 rounded-xl text-left text-sm font-semibold cursor-pointer ' + clase;
        b.addEventListener('click', accion);
        chips.appendChild(b);
    }
    function abrirPanel(v) {
        panel.hidden = !v; abrir.hidden = v;
        document.body.style.overflow = v && window.innerWidth < 768 ? 'hidden' : '';
    }

    const OTRA = 'Mi duda no corresponde a ninguna de estas preguntas';
    function dibujarOpciones(lista) {
        chips.innerHTML = '';
        lista.forEach(function (f) {
            boton(f.pregunta, 'bg-cv-cream border border-cv-dark/20 hover:border-cv-green', function () { preguntar(f.pregunta, f.id); });
        });
        boton(OTRA, 'bg-cv-green/10 border border-cv-green text-cv-dark', function () { otraDuda(OTRA); });
    }
    dibujarOpciones([]);   // la opción de redes siempre está, aunque no carguen las preguntas
    fetch(RAIZ_CB + '/chat/preguntas', { credentials: 'same-origin' })
        .then(function (res) { return res.ok ? res.json() : []; })
        .then(dibujarOpciones)
        .catch(function () { /* queda solo la opción de redes sociales */ });
    burbuja('bot', '¡Hola! Soy el asistente de Krocia. Elige abajo la pregunta que quieres resolver.');

    abrir.addEventListener('click', function () { abrirPanel(true); });
    document.getElementById('cbClienteCerrar').addEventListener('click', function () { abrirPanel(false); });
})();
</script>
