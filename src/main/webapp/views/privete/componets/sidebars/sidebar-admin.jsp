<%-- SIDEBAR DEL ADMIN, fija en pantalla (sticky): solo se desplaza el contenido. Menú lateral de escritorio: Dashboard, Pedidos, Productos, Administradores y Mi cuenta.
     Cada botón lleva data-nav="..." y el script de admin.jsp cambia la sección. --%>
<aside class="hidden md:flex md:w-64 md:shrink-0 md:sticky md:top-[65px] md:h-[calc(100vh-65px)] md:self-start md:overflow-y-auto flex-col justify-between bg-white border-r border-cv-dark/10 p-4">
    <nav aria-label="Secciones de administración" class="space-y-1.5">
        <button
            type="button"
            data-nav="resumen"
            class="nav-item w-full flex items-center gap-3 px-4 py-3 rounded-xl text-sm font-bold bg-cv-dark text-white transition cursor-pointer">
            <svg class="w-4 h-4 shrink-0" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" d="M3 13.125C3 12.504 3.504 12 4.125 12h2.25c.621 0 1.125.504 1.125 1.125v6.75C7.5 20.496 6.996 21 6.375 21h-2.25A1.125 1.125 0 0 1 3 19.875v-6.75ZM9.75 8.625c0-.621.504-1.125 1.125-1.125h2.25c.621 0 1.125.504 1.125 1.125v11.25c0 .621-.504 1.125-1.125 1.125h-2.25a1.125 1.125 0 0 1-1.125-1.125V8.625ZM16.5 4.125c0-.621.504-1.125 1.125-1.125h2.25C20.496 3 21 3.504 21 4.125v15.75c0 .621-.504 1.125-1.125 1.125h-2.25a1.125 1.125 0 0 1-1.125-1.125V4.125Z"/>
            </svg>
            <span>Dashboard</span>
        </button>

        <button
            type="button"
            data-nav="pedidos"
            class="nav-item w-full flex items-center gap-3 px-4 py-3 rounded-xl text-sm font-semibold text-cv-dark hover:bg-cv-cream transition cursor-pointer">
            <svg class="w-4 h-4 shrink-0" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" d="M9 12h6m-6 4h6m2 5H7a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h5.586a1 1 0 0 1 .707.293l5.414 5.414a1 1 0 0 1 .293.707V19a2 2 0 0 1-2 2Z"/>
            </svg>
            <span>Pedidos</span>
        </button>

        <button
            type="button"
            data-nav="productos"
            class="nav-item w-full flex items-center gap-3 px-4 py-3 rounded-xl text-sm font-semibold text-cv-dark hover:bg-cv-cream transition cursor-pointer">
            <svg class="w-4 h-4 shrink-0" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" d="M20 7l-8-4-8 4m16 0l-8 4m8-4v10l-8 4m0-10L4 7m8 4v10M4 7v10l8 4"/>
            </svg>
            <span>Productos</span>
        </button>


        <button type="button" data-nav="admins" class="nav-item w-full flex items-center gap-3 px-4 py-3 rounded-xl text-sm font-semibold text-cv-dark hover:bg-cv-cream transition cursor-pointer">
            <svg class="w-4 h-4 shrink-0" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 3 4.5 6v6c0 4.5 3.2 7.7 7.5 9 4.3-1.3 7.5-4.5 7.5-9V6L12 3Z"/></svg>
            <span>Administradores</span>
        </button>

        <button type="button" data-nav="cuenta" class="nav-item w-full flex items-center gap-3 px-4 py-3 rounded-xl text-sm font-semibold text-cv-dark hover:bg-cv-cream transition cursor-pointer">
            <svg class="w-4 h-4 shrink-0" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M15.75 6a3.75 3.75 0 1 1-7.5 0 3.75 3.75 0 0 1 7.5 0ZM4.5 20.1a7.5 7.5 0 0 1 15 0 17.9 17.9 0 0 1-15 0Z"/></svg>
            <span>Mi cuenta</span>
        </button>
    </nav>

    <div class="p-3 rounded-xl bg-cv-cream border border-cv-dark/10 text-xs text-cv-dark/70">
        <p class="font-bold text-cv-dark">Moneda: Lempiras (L)</p>
        <p class="mt-0.5">Selecciona una fila o tarjeta para ver su detalle.</p>
    </div>
</aside>
