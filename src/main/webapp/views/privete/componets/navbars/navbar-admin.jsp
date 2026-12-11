<%-- NAVBAR DEL ADMIN (logo, "Operación activa" y acceso a Mi cuenta). El botón data-nav="cuenta" lo atiende el script de admin.jsp. --%>
<header class="sticky top-0 z-30 bg-cv-cream/95 backdrop-blur-md border-b border-cv-dark/10">
    <div class="px-4 md:px-6 py-3 flex items-center justify-between gap-4">
        <div class="flex items-center gap-3">
            <img src="${pageContext.request.contextPath}/views/assets/img/Krocia-marca/02-isotipo/krocia-isotipo-64px.png" srcset="${pageContext.request.contextPath}/views/assets/img/Krocia-marca/02-isotipo/krocia-isotipo-128px.png 2x" alt="Krocia" width="43" height="40" class="h-10 w-auto">
            <div class="leading-tight">
                <span class="text-base font-extrabold tracking-tight text-cv-dark">KROCIA</span>
                <p class="text-[11px] font-medium text-cv-dark/65">Panel de Administración</p>
            </div>
        </div>

        <div class="flex items-center gap-2">
            <span class="hidden sm:inline-flex items-center gap-1.5 px-3 py-1 rounded-full text-xs font-semibold bg-cv-green/10 text-cv-dark border border-cv-green/20">
                <span class="w-2 h-2 rounded-full bg-cv-green"></span>
                Operación Activa
            </span>
            <button type="button" data-nav="cuenta" aria-label="Mi cuenta" class="p-2.5 rounded-full text-cv-dark hover:bg-cv-dark/5 cursor-pointer">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M15.75 6a3.75 3.75 0 1 1-7.5 0 3.75 3.75 0 0 1 7.5 0ZM4.5 20.1a7.5 7.5 0 0 1 15 0 17.9 17.9 0 0 1-15 0Z"/></svg>
            </button>
        </div>
    </div>
</header>
