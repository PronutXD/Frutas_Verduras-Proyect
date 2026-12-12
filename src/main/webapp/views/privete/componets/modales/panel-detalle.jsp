<%-- PANEL DE DETALLE (lateral en escritorio / inferior en celular). Lo llenan pedidos.jsp y productos.jsp. --%>
<div id="detailOverlay" class="fixed inset-0 z-40 bg-cv-dark/40 backdrop-blur-[1px] hidden transition-opacity"></div>

<aside
    id="detailPanel"
    aria-label="Panel de detalle"
    class="fixed z-50 bg-white border-cv-dark/15 shadow-2xl transition-transform duration-200
           inset-x-0 bottom-0 max-h-[88vh] rounded-t-3xl border-t translate-y-full
           md:top-0 md:bottom-0 md:h-dvh md:right-0 md:left-auto md:max-h-none md:w-[440px] md:rounded-none md:rounded-l-2xl md:border-t-0 md:border-l md:translate-y-0 md:translate-x-full flex flex-col">

    <!-- Cabecera del panel -->
    <div class="px-5 py-4 border-b border-cv-dark/10 flex items-center justify-between gap-3 shrink-0">
        <!-- Tirador visual en celular -->
        <div class="w-10 h-1 rounded-full bg-cv-dark/20 mx-auto absolute top-2 left-1/2 -translate-x-1/2 md:hidden"></div>
        <h3 id="detailTitle" class="text-base sm:text-lg font-bold text-cv-dark">Detalle</h3>
        <button
            type="button"
            id="btnCloseDetail"
            aria-label="Cerrar detalle"
            class="p-2 rounded-xl text-cv-dark/70 hover:text-cv-dark hover:bg-cv-cream cursor-pointer">
            <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" d="M6 18 18 6M6 6l12 12"/>
            </svg>
        </button>
    </div>

    <!-- Contenido dinámico del detalle -->
    <div id="detailBody" class="p-5 overflow-y-auto overscroll-contain flex-1 min-h-0 space-y-4 text-sm"></div>

    <!-- Pie de acciones dinámicas -->
    <div id="detailFooter" class="px-5 py-3.5 border-t border-cv-dark/10 bg-cv-cream/60 flex flex-wrap items-center justify-end gap-2 shrink-0"></div>
</aside>

<script>
    const detailPanel = document.getElementById('detailPanel');
    const detailOverlay = document.getElementById('detailOverlay');
    const detailTitle = document.getElementById('detailTitle');
    const detailBody = document.getElementById('detailBody');
    const detailFooter = document.getElementById('detailFooter');

    function isDesktop() {
        return window.innerWidth >= 768;
    }

    function openDetailPanel() {
        detailOverlay.classList.remove('hidden');
        requestAnimationFrame(function () {
            if (isDesktop()) {
                detailPanel.classList.remove('md:translate-x-full');
            } else {
                detailPanel.classList.remove('translate-y-full');
            }
        });
    }

    function closeDetailPanel() {
        if (isDesktop()) {
            detailPanel.classList.add('md:translate-x-full');
        } else {
            detailPanel.classList.add('translate-y-full');
        }
        detailOverlay.classList.add('hidden');
    }

    document.getElementById('btnCloseDetail').addEventListener('click', closeDetailPanel);
    detailOverlay.addEventListener('click', closeDetailPanel);
</script>
