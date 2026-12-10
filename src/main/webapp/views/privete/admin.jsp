<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Administración | Crispa Verde</title>

    <!-- Tipografía Google: Montserrat -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;500;600;700;800&display=swap" rel="stylesheet">

    <!-- Tailwind CSS v4 por CDN -->
    <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>

    <!-- DataTables 2 CSS -->
    <link rel="stylesheet" href="https://cdn.datatables.net/2.1.8/css/dataTables.dataTables.min.css">

    <!-- include para el funcionamiento de la pwa -->
    <%@ include file="/views/pwa.jsp" %>
    
    <!-- Configuración de tema en Tailwind CSS v4 -->
    <style type="text/tailwindcss">
        @theme {
            --color-cv-dark: #14471F;
            --color-cv-green: #4AA64A;
            --color-cv-orange: #F7A51D;
            --color-cv-cream: #FAFBF6;
            --font-sans: "Montserrat", ui-sans-serif, system-ui, sans-serif;
        }
    </style>

    <style>
        /* Ajustes visuales para DataTables 2 alineados con Crispa Verde */
        table.dataTable {
            width: 100% !important;
            border-collapse: separate !important;
            border-spacing: 0;
        }
        table.dataTable thead th {
            background-color: #FAFBF6;
            color: #14471F;
            font-weight: 700;
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 0.04em;
            border-bottom: 1px solid rgba(20, 71, 31, 0.14) !important;
            padding: 0.85rem 1rem !important;
        }
        table.dataTable tbody td {
            padding: 0.85rem 1rem !important;
            border-bottom: 1px solid rgba(20, 71, 31, 0.08) !important;
            vertical-align: middle;
            font-size: 0.875rem;
            color: #14471F;
        }
        table.dataTable tbody tr:hover {
            background-color: rgba(74, 166, 74, 0.06);
            cursor: pointer;
        }
        .dt-container .dt-search,
        .dt-container .dt-length,
        .dt-container .dt-info,
        .dt-container .dt-paging {
            font-size: 0.8rem;
            color: #14471F;
            margin-top: 0.65rem;
            margin-bottom: 0.65rem;
        }
        .dt-container .dt-search input,
        .dt-container .dt-length select {
            background-color: #ffffff;
            border: 1px solid rgba(20, 71, 31, 0.2);
            border-radius: 0.65rem;
            padding: 0.35rem 0.65rem;
            color: #14471F;
        }
        .dt-container .dt-paging .dt-paging-button.current {
            background: #14471F !important;
            color: #ffffff !important;
            border-color: #14471F !important;
            border-radius: 0.5rem;
        }
    </style>
</head>
<body class="bg-cv-cream text-cv-dark font-sans antialiased min-h-screen">

    <%-- ===================================================================== --%>
    <%-- COMPONENTE: CABECERA SUPERIOR ADMIN (Extraer a adminHeader.jspf)      --%>
    <%-- ===================================================================== --%>
    <header class="sticky top-0 z-30 bg-cv-cream/95 backdrop-blur-md border-b border-cv-dark/10">
        <div class="px-4 md:px-6 py-3 flex items-center justify-between gap-4">
            <div class="flex items-center gap-3">
                <img
                    src="${pageContext.request.contextPath}/assets/img/logo-crispa-verde.jpg"
                    alt="Logo Crispa Verde"
                    class="w-10 h-10 rounded-xl object-cover border border-cv-dark/10 bg-white shadow-xs"
                    onerror="this.style.display='none'; this.nextElementSibling.classList.remove('hidden');"
                >
                <div class="hidden w-10 h-10 rounded-xl bg-white border border-cv-dark/10 flex items-center justify-center shadow-xs">
                    <span class="font-extrabold text-sm text-cv-dark">CV</span>
                </div>
                <div class="leading-tight">
                    <div class="flex items-center gap-1">
                        <span class="text-base font-extrabold tracking-tight text-cv-dark">CRISPA</span>
                        <span class="w-1.5 h-1.5 rounded-full bg-cv-green inline-block"></span>
                        <span class="text-base font-extrabold tracking-tight text-cv-green">VERDE</span>
                    </div>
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
    <%-- ===================================================================== --%>
    <%-- FIN COMPONENTE: CABECERA SUPERIOR ADMIN                               --%>
    <%-- ===================================================================== --%>

    <div class="flex min-h-[calc(100vh-65px)]">

        <%-- ================================================================= --%>
        <%-- COMPONENTE: MENÚ LATERAL ESCRITORIO (Extraer a adminSidebar.jspf) --%>
        <%-- ================================================================= --%>
        <aside class="hidden md:flex md:w-64 md:shrink-0 flex-col justify-between bg-white border-r border-cv-dark/10 p-4">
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
        <%-- ================================================================= --%>
        <%-- FIN COMPONENTE: MENÚ LATERAL ESCRITORIO                            --%>
        <%-- ================================================================= --%>

        <!-- Área principal de trabajo -->
        <main class="flex-1 px-4 md:px-6 pt-5 pb-24 md:pb-10 max-w-full overflow-x-hidden">

            <%-- ============================================================= --%>
            <%-- SECCIÓN 1: PEDIDOS (Extraer a secPedidos.jspf)                  --%>
            <%-- ============================================================= --%>
            <section id="sec-pedidos" class="admin-section hidden space-y-5">
                <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-2">
                    <div>
                        <h1 class="text-xl md:text-2xl font-bold text-cv-dark tracking-tight">Pedidos</h1>
                        <p class="text-xs sm:text-sm text-cv-dark/65">Gestión de órdenes digitales, encargos y ventas en feria.</p>
                    </div>
                </div>

                <!-- Controles compartidos de filtro por estado y búsqueda (escritorio y celular) -->
                <div class="bg-white rounded-2xl border border-cv-dark/10 p-3.5 sm:p-4 shadow-xs flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3">
                    <div class="flex items-center gap-2 overflow-x-auto pb-1 sm:pb-0" id="pedidosEstadoFilters">
                        <button type="button" data-estado="TODOS" class="pedido-estado-btn shrink-0 px-3.5 py-1.5 rounded-full text-xs font-bold bg-cv-dark text-white cursor-pointer">
                            Todos
                        </button>
                        <button type="button" data-estado="PENDIENTE" class="pedido-estado-btn shrink-0 px-3.5 py-1.5 rounded-full text-xs font-semibold bg-cv-cream text-cv-dark border border-cv-dark/15 hover:border-cv-orange cursor-pointer">
                            PENDIENTE
                        </button>
                        <button type="button" data-estado="ENTREGADO" class="pedido-estado-btn shrink-0 px-3.5 py-1.5 rounded-full text-xs font-semibold bg-cv-cream text-cv-dark border border-cv-dark/15 hover:border-cv-green cursor-pointer">
                            ENTREGADO
                        </button>
                        <button type="button" data-estado="CANCELADO" class="pedido-estado-btn shrink-0 px-3.5 py-1.5 rounded-full text-xs font-semibold bg-cv-cream text-cv-dark border border-cv-dark/15 hover:border-cv-dark cursor-pointer">
                            CANCELADO
                        </button>
                    </div>

                    <div class="relative w-full sm:w-72">
                        <input
                            type="search"
                            id="pedidoSearchInput"
                            placeholder="Buscar por ID, cliente o canal..."
                            class="w-full pl-9 pr-3.5 py-2 text-xs sm:text-sm bg-cv-cream border border-cv-dark/15 rounded-xl text-cv-dark placeholder:text-cv-dark/45 focus:outline-none focus:border-cv-green"
                        >
                        <svg class="w-4 h-4 text-cv-dark/50 absolute left-3 top-1/2 -translate-y-1/2" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24">
                            <circle cx="11" cy="11" r="8"></circle>
                            <path stroke-linecap="round" d="m21 21-4.3-4.3"></path>
                        </svg>
                    </div>
                </div>

                <%-- ========================================================= --%>
                <%-- COMPONENTE: TABLA DE PEDIDOS ESCRITORIO (DataTables 2)    --%>
                <%-- ========================================================= --%>
                <div class="hidden md:block bg-white rounded-2xl border border-cv-dark/10 p-4 shadow-xs">
                    <table id="tablaPedidos" class="display stripe hover">
                        <thead>
                            <tr>
                                <th>pedido_id</th>
                                <th>creado_en</th>
                                <th>cliente</th>
                                <th>canal</th>
                                <th>estado</th>
                                <th>articulos</th>
                                <th>total</th>
                            </tr>
                        </thead>
                        <tbody id="pedidosTableBody"></tbody>
                    </table>
                </div>

                <%-- ========================================================= --%>
                <%-- COMPONENTE: TARJETAS DE PEDIDOS CELULAR (< md)            --%>
                <%-- ========================================================= --%>
                <div id="pedidosCardsContainer" class="grid grid-cols-1 gap-3 md:hidden"></div>
            </section>
            <%-- ============================================================= --%>
            <%-- FIN SECCIÓN 1: PEDIDOS                                        --%>
            <%-- ============================================================= --%>


            <%-- ============================================================= --%>
            <%-- SECCIÓN 2: PRODUCTOS (Extraer a secProductos.jspf)              --%>
            <%-- ============================================================= --%>
            <section id="sec-productos" class="admin-section hidden space-y-5">
                <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3">
                    <div>
                        <h2 class="text-xl md:text-2xl font-bold text-cv-dark tracking-tight">Productos</h2>
                        <p class="text-xs sm:text-sm text-cv-dark/65">Catálogo, existencias y movimientos de inventario.</p>
                    </div>
                    <button
                        type="button"
                        id="btnNuevoProducto"
                        class="inline-flex items-center justify-center gap-2 px-4 py-2.5 rounded-xl bg-cv-green hover:bg-cv-dark text-white text-xs sm:text-sm font-bold shadow-xs transition cursor-pointer">
                        <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2.4" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M12 4.5v15m7.5-7.5h-15"/>
                        </svg>
                        <span>Nuevo producto</span>
                    </button>
                </div>

                <!-- Buscador de productos para escritorio y celular -->
                <div class="bg-white rounded-2xl border border-cv-dark/10 p-3.5 sm:p-4 shadow-xs">
                    <div class="relative w-full sm:max-w-sm">
                        <input
                            type="search"
                            id="productoSearchInput"
                            placeholder="Buscar producto, categoría o presentación..."
                            class="w-full pl-9 pr-3.5 py-2 text-xs sm:text-sm bg-cv-cream border border-cv-dark/15 rounded-xl text-cv-dark placeholder:text-cv-dark/45 focus:outline-none focus:border-cv-green"
                        >
                        <svg class="w-4 h-4 text-cv-dark/50 absolute left-3 top-1/2 -translate-y-1/2" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24">
                            <circle cx="11" cy="11" r="8"></circle>
                            <path stroke-linecap="round" d="m21 21-4.3-4.3"></path>
                        </svg>
                    </div>
                </div>

                <%-- ========================================================= --%>
                <%-- COMPONENTE: TABLA DE PRODUCTOS ESCRITORIO (DataTables 2)  --%>
                <%-- ========================================================= --%>
                <div class="hidden md:block bg-white rounded-2xl border border-cv-dark/10 p-4 shadow-xs">
                    <table id="tablaProductos" class="display stripe hover">
                        <thead>
                            <tr>
                                <th>imagen_url</th>
                                <th>nombre</th>
                                <th>categoria</th>
                                <th>presentacion</th>
                                <th>precio</th>
                                <th>estado</th>
                                <th>existencia</th>
                            </tr>
                        </thead>
                        <tbody id="productosTableBody"></tbody>
                    </table>
                </div>

                <%-- ========================================================= --%>
                <%-- COMPONENTE: TARJETAS DE PRODUCTOS CELULAR (< md)          --%>
                <%-- ========================================================= --%>
                <div id="productosCardsContainer" class="grid grid-cols-1 gap-3 md:hidden"></div>
            </section>
            <%-- ============================================================= --%>
            <%-- FIN SECCIÓN 2: PRODUCTOS                                      --%>
            <%-- ============================================================= --%>


            <%-- ============================================================= --%>
            <%-- SECCIÓN 3: RESUMEN (Extraer a secResumen.jspf)                  --%>
            <%-- ============================================================= --%>
            <section id="sec-resumen" class="admin-section space-y-5">
                <div>
                    <h2 class="text-xl md:text-2xl font-bold text-cv-dark tracking-tight">Dashboard</h2>
                    <p class="text-xs sm:text-sm text-cv-dark/65">Indicadores financieros y operativos en lempiras (L).</p>
                </div>

                <%-- ========================================================= --%>
                <%-- COMPONENTE: TARJETAS DE RESUMEN FINANCIERO               --%>
                <%-- ========================================================= --%>
                <div id="resumenCardsContainer" class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4"></div>

                <%-- COMPONENTE: GRÁFICAS Y ALERTAS --%>
                <div class="grid grid-cols-1 lg:grid-cols-2 gap-4">
                    <div class="bg-white rounded-2xl border border-cv-dark/10 p-4 shadow-xs min-w-0 lg:col-span-2">
                        <h3 class="text-sm font-bold mb-3">Ventas entregadas por día (L)</h3>
                        <div class="relative h-60"><canvas id="chartVentas" role="img" aria-label="Ventas entregadas por día (L)"></canvas></div>
                    </div>
                    <div class="bg-white rounded-2xl border border-cv-dark/10 p-4 shadow-xs min-w-0 ">
                        <h3 class="text-sm font-bold mb-3">Unidades vendidas por producto</h3>
                        <div class="relative h-60"><canvas id="chartProductos" role="img" aria-label="Unidades vendidas por producto"></canvas></div>
                    </div>
                    <div class="bg-white rounded-2xl border border-cv-dark/10 p-4 shadow-xs min-w-0 ">
                        <h3 class="text-sm font-bold mb-3">Pedidos por estado</h3>
                        <div class="relative h-60"><canvas id="chartEstados" role="img" aria-label="Pedidos por estado"></canvas></div>
                    </div>
                    <div class="bg-white rounded-2xl border border-cv-dark/10 p-4 shadow-xs lg:col-span-2">
                        <h3 class="text-sm font-bold mb-3">Existencias bajas (20 o menos)</h3>
                        <ul id="stockBajo" class="space-y-2 text-sm"></ul>
                    </div>
                </div>
            </section>
            <%-- ============================================================= --%>
            <%-- FIN SECCIÓN 3: RESUMEN                                        --%>
            <%-- ============================================================= --%>

            <%-- SECCIÓN 4: MI CUENTA (Extraer a secCuenta.jspf) --%>
            <section id="sec-cuenta" class="admin-section hidden space-y-5 max-w-xl">
                <h2 class="text-xl md:text-2xl font-bold tracking-tight">Mi cuenta</h2>
                <div class="bg-white rounded-2xl border border-cv-dark/10 p-4 shadow-xs space-y-3">
                    <p id="cuentaNombre" class="font-bold"></p>
                    <p id="cuentaCorreo" class="text-sm text-cv-dark/70 break-all"></p>
                    <p id="cuentaTelefono" class="text-sm text-cv-dark/70"></p>
                    <span class="inline-flex px-2.5 py-0.5 rounded-full text-xs font-bold bg-cv-green/15">ADMIN</span>
                </div>
                <form id="formPassword" class="bg-white rounded-2xl border border-cv-dark/10 p-4 shadow-xs space-y-3">
                    <h3 class="text-sm font-bold">Cambiar contraseña</h3>
                    <div><label for="passActual" class="block text-xs font-semibold mb-1">Contraseña actual</label><input id="passActual" type="password" required autocomplete="current-password" class="w-full px-3 py-2.5 rounded-xl border border-cv-dark/20 text-base md:text-sm bg-white"></div>
<div><label for="passNueva" class="block text-xs font-semibold mb-1">Contraseña nueva</label><input id="passNueva" type="password" required minlength="8" maxlength="72" autocomplete="new-password" class="w-full px-3 py-2.5 rounded-xl border border-cv-dark/20 text-base md:text-sm bg-white"></div>
<button type="submit" class="w-full sm:w-auto px-4 py-2.5 rounded-xl bg-cv-dark hover:bg-cv-green text-white text-sm font-bold cursor-pointer">Guardar contraseña</button>
                </form>
                <button type="button" data-nav="admins" class="md:hidden w-full px-4 py-3 rounded-xl border border-cv-dark/20 bg-white text-sm font-bold cursor-pointer">Gestionar administradores</button>
                <button type="button" id="btnCerrarSesion" class="w-full px-4 py-3 rounded-xl bg-cv-orange/25 text-sm font-bold cursor-pointer">Cerrar sesión</button>
            </section>

            <%-- SECCIÓN 5: ADMINISTRADORES (Extraer a secAdmins.jspf) --%>
            <section id="sec-admins" class="admin-section hidden space-y-5">
                <h2 class="text-xl md:text-2xl font-bold tracking-tight">Administradores</h2>
                <div class="grid grid-cols-1 lg:grid-cols-2 gap-4 items-start">
                    <ul id="listaAdmins" class="space-y-3"></ul>
                    <form id="formAdmin" class="bg-white rounded-2xl border border-cv-dark/10 p-4 shadow-xs space-y-3">
                        <h3 class="text-sm font-bold">Nuevo administrador</h3>
                        <div><label for="admNombre" class="block text-xs font-semibold mb-1">Nombre</label><input id="admNombre" type="text" required maxlength="100" class="w-full px-3 py-2.5 rounded-xl border border-cv-dark/20 text-base md:text-sm bg-white"></div>
<div><label for="admCorreo" class="block text-xs font-semibold mb-1">Correo</label><input id="admCorreo" type="email" required maxlength="150" class="w-full px-3 py-2.5 rounded-xl border border-cv-dark/20 text-base md:text-sm bg-white"></div>
<div><label for="admTelefono" class="block text-xs font-semibold mb-1">Teléfono</label><input id="admTelefono" type="tel" required maxlength="20" class="w-full px-3 py-2.5 rounded-xl border border-cv-dark/20 text-base md:text-sm bg-white"></div>
<div><label for="admPass" class="block text-xs font-semibold mb-1">Contraseña temporal</label><input id="admPass" type="password" required minlength="8" maxlength="72" autocomplete="new-password" class="w-full px-3 py-2.5 rounded-xl border border-cv-dark/20 text-base md:text-sm bg-white"></div>
<button type="submit" class="w-full sm:w-auto px-4 py-2.5 rounded-xl bg-cv-dark hover:bg-cv-green text-white text-sm font-bold cursor-pointer">Crear administrador</button>
                    </form>
                </div>
            </section>

        </main>
    </div>

    <%-- ===================================================================== --%>
    <%-- COMPONENTE: BARRA INFERIOR CELULAR (Extraer a adminBottomNav.jspf)    --%>
    <%-- ===================================================================== --%>
    <nav aria-label="Navegación inferior" class="md:hidden fixed bottom-0 inset-x-0 z-30 bg-white border-t border-cv-dark/12 px-2 py-1.5 shadow-lg">
        <div class="grid grid-cols-4 gap-1">
            <button
                type="button"
                data-nav="resumen"
                class="nav-item-mobile flex flex-col items-center justify-center py-1.5 rounded-xl text-xs font-bold bg-cv-dark text-white transition cursor-pointer">
                <svg class="w-4 h-4 mb-0.5" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M3 13.125C3 12.504 3.504 12 4.125 12h2.25c.621 0 1.125.504 1.125 1.125v6.75C7.5 20.496 6.996 21 6.375 21h-2.25A1.125 1.125 0 0 1 3 19.875v-6.75ZM9.75 8.625c0-.621.504-1.125 1.125-1.125h2.25c.621 0 1.125.504 1.125 1.125v11.25c0 .621-.504 1.125-1.125 1.125h-2.25a1.125 1.125 0 0 1-1.125-1.125V8.625ZM16.5 4.125c0-.621.504-1.125 1.125-1.125h2.25C20.496 3 21 3.504 21 4.125v15.75c0 .621-.504 1.125-1.125 1.125h-2.25a1.125 1.125 0 0 1-1.125-1.125V4.125Z"/>
                </svg>
                <span>Dashboard</span>
            </button>

            <button
                type="button"
                data-nav="pedidos"
                class="nav-item-mobile flex flex-col items-center justify-center py-1.5 rounded-xl text-xs font-semibold text-cv-dark transition cursor-pointer">
                <svg class="w-4 h-4 mb-0.5" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M9 12h6m-6 4h6m2 5H7a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h5.586a1 1 0 0 1 .707.293l5.414 5.414a1 1 0 0 1 .293.707V19a2 2 0 0 1-2 2Z"/>
                </svg>
                <span>Pedidos</span>
            </button>

            <button
                type="button"
                data-nav="productos"
                class="nav-item-mobile flex flex-col items-center justify-center py-1.5 rounded-xl text-xs font-semibold text-cv-dark transition cursor-pointer">
                <svg class="w-4 h-4 mb-0.5" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M20 7l-8-4-8 4m16 0l-8 4m8-4v10l-8 4m0-10L4 7m8 4v10M4 7v10l8 4"/>
                </svg>
                <span>Productos</span>
            </button>


            <button type="button" data-nav="cuenta" class="nav-item-mobile flex flex-col items-center justify-center py-1.5 rounded-xl text-xs font-semibold text-cv-dark transition cursor-pointer">
                <svg class="w-4 h-4 mb-0.5" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M15.75 6a3.75 3.75 0 1 1-7.5 0 3.75 3.75 0 0 1 7.5 0ZM4.5 20.1a7.5 7.5 0 0 1 15 0 17.9 17.9 0 0 1-15 0Z"/></svg>
                <span>Cuenta</span>
            </button>
        </div>
    </nav>
    <%-- ===================================================================== --%>
    <%-- FIN COMPONENTE: BARRA INFERIOR CELULAR                                --%>
    <%-- ===================================================================== --%>


    <%-- ===================================================================== --%>
    <%-- COMPONENTE: PANEL DE DETALLE ADAPTABLE (Lateral md+ / Inferior < md) --%>
    <%-- ===================================================================== --%>
    <div id="detailOverlay" class="fixed inset-0 z-40 bg-cv-dark/40 backdrop-blur-[1px] hidden transition-opacity"></div>

    <aside
        id="detailPanel"
        aria-label="Panel de detalle"
        class="fixed z-50 bg-white border-cv-dark/15 shadow-2xl transition-transform duration-200
               inset-x-0 bottom-0 max-h-[88vh] rounded-t-3xl border-t translate-y-full
               md:inset-y-0 md:right-0 md:left-auto md:bottom-auto md:max-h-none md:w-[440px] md:rounded-none md:rounded-l-2xl md:border-t-0 md:border-l md:translate-y-0 md:translate-x-full flex flex-col">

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
        <div id="detailBody" class="p-5 overflow-y-auto flex-1 space-y-4 text-sm"></div>

        <!-- Pie de acciones dinámicas -->
        <div id="detailFooter" class="px-5 py-3.5 border-t border-cv-dark/10 bg-cv-cream/60 flex flex-wrap items-center justify-end gap-2 shrink-0"></div>
    </aside>
    <%-- ===================================================================== --%>
    <%-- FIN COMPONENTE: PANEL DE DETALLE ADAPTABLE                            --%>
    <%-- ===================================================================== --%>


    <%-- ===================================================================== --%>
    <%-- COMPONENTE: MODAL / FORMULARIO RÁPIDO NUEVO PRODUCTO / MOVIMIENTO     --%>
    <%-- ===================================================================== --%>
    <div id="actionModal" class="fixed inset-0 z-50 bg-cv-dark/45 hidden items-center justify-center p-4">
        <div class="bg-white rounded-2xl border border-cv-dark/15 shadow-xl w-full max-w-md p-5 space-y-4">
            <div class="flex items-center justify-between">
                <h3 id="actionModalTitle" class="text-base font-bold text-cv-dark">Acción</h3>
                <button type="button" id="btnCloseActionModal" class="p-1.5 rounded-lg text-cv-dark/60 hover:bg-cv-cream cursor-pointer">
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M6 18 18 6M6 6l12 12"/>
                    </svg>
                </button>
            </div>
            <div id="actionModalBody" class="space-y-3 text-sm"></div>
        </div>
    </div>
    <%-- ===================================================================== --%>
    <%-- FIN COMPONENTE: MODAL / FORMULARIO RÁPIDO                             --%>
    <%-- ===================================================================== --%>

    <!-- Toast de confirmación -->
    <div id="adminToast" class="fixed bottom-20 md:bottom-6 left-1/2 -translate-x-1/2 z-50 pointer-events-none opacity-0 transition-opacity duration-200">
        <div class="bg-cv-dark text-white text-xs sm:text-sm font-medium px-4 py-2.5 rounded-full shadow-lg flex items-center gap-2">
            <span class="w-2 h-2 rounded-full bg-cv-orange"></span>
            <span id="adminToastText">Listo</span>
        </div>
    </div>

    <!-- jQuery y DataTables 2 JS -->
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
    <script src="https://cdn.datatables.net/2.1.8/js/dataTables.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.1/dist/chart.umd.min.js"></script>

    <%-- ===================================================================== --%>
    <%-- COMPONENTE: DATOS DE EJEMPLO Y LÓGICA JS (Extraer a adminApp.js)     --%>
    <%-- ===================================================================== --%>
    <script>
        // -------------------------------------------------------------------
        // 1. ARREGLOS DE EJEMPLO (Nombres de campo exactos)
        // -------------------------------------------------------------------
        let pedidosData = [
            {
                pedido_id: 'PED-1042',
                creado_en: '2026-12-05 10:15',
                cliente: 'Valeria Mendoza',
                canal: 'WEB',
                estado: 'PENDIENTE',
                articulos: 3,
                total: 255,
                telefono: '+504 9981-4420',
                lugar_entrega: 'Barrio El Centro, Juticalpa',
                detalle_items: [
                    { producto: 'Mango Deshidratado', presentacion: 'Bolsa 80 g', cantidad: 2, precio_unitario: 95, importe: 190, descuento: 10 },
                    { producto: 'Banano Deshidratado', presentacion: 'Bolsa 75 g', cantidad: 1, precio_unitario: 75, importe: 75, descuento: 0 }
                ]
            },
            {
                pedido_id: 'PED-1041',
                creado_en: '2026-12-05 09:05',
                cliente: '',
                canal: 'FERIA',
                estado: 'ENTREGADO',
                articulos: 2,
                total: 185,
                telefono: '',
                lugar_entrega: 'Stand Crispa Verde - Feria',
                detalle_items: [
                    { producto: 'Piña Deshidratada', presentacion: 'Bolsa 80 g', cantidad: 1, precio_unitario: 90, importe: 90, descuento: 0 },
                    { producto: 'Mix de Frutas', presentacion: 'Bolsa 120 g', cantidad: 1, precio_unitario: 105, importe: 105, descuento: 10 }
                ]
            },
            {
                pedido_id: 'PED-1040',
                creado_en: '2026-12-04 16:40',
                cliente: 'Carlos Rivera',
                canal: 'WEB',
                estado: 'PENDIENTE',
                articulos: 2,
                total: 200,
                telefono: '+504 9740-1182',
                lugar_entrega: 'Coloniaavista / Mercado Juticalpa',
                detalle_items: [
                    { producto: 'Mix de Frutas', presentacion: 'Bolsa 120 g', cantidad: 2, precio_unitario: 105, importe: 210, descuento: 10 }
                ]
            },
            {
                pedido_id: 'PED-1039',
                creado_en: '2026-12-04 11:20',
                cliente: '',
                canal: 'FERIA',
                estado: 'ENTREGADO',
                articulos: 4,
                total: 340,
                telefono: '',
                lugar_entrega: 'Stand Crispa Verde - Feria',
                detalle_items: [
                    { producto: 'Mango Deshidratado', presentacion: 'Bolsa 80 g', cantidad: 2, precio_unitario: 95, importe: 190, descuento: 0 },
                    { producto: 'Piña Deshidratada', presentacion: 'Bolsa 80 g', cantidad: 2, precio_unitario: 90, importe: 180, descuento: 30 }
                ]
            },
            {
                pedido_id: 'PED-1038',
                creado_en: '2026-12-03 15:10',
                cliente: 'Sofía Castellanos',
                canal: 'WEB',
                estado: 'CANCELADO',
                articulos: 1,
                total: 95,
                telefono: '+504 8812-9034',
                lugar_entrega: 'Residencial Las Flores, Juticalpa',
                detalle_items: [
                    { producto: 'Mango Deshidratado', presentacion: 'Bolsa 80 g', cantidad: 1, precio_unitario: 95, importe: 95, descuento: 0 }
                ]
            }
        ];

        let productosData = [
            {
                id: 'PRD-01',
                imagen_url: 'https://images.unsplash.com/photo-1553279768-865429fa0078?auto=format&fit=crop&w=300&q=80',
                nombre: 'Mango Deshidratado',
                categoria: 'Frutas',
                presentacion: 'Bolsa 80 g',
                precio: 95,
                estado: 'DISPONIBLE',
                existencia: 42,
                desglose: {
                    inicial: 60,
                    entradas: 20,
                    vendidas: 31,
                    muestras: 5,
                    devoluciones: 1,
                    ajustes: -3,
                    existencia: 42
                }
            },
            {
                id: 'PRD-02',
                imagen_url: 'https://images.unsplash.com/photo-1589820296156-2454bb8a6ad1?auto=format&fit=crop&w=300&q=80',
                nombre: 'Piña Deshidratada',
                categoria: 'Frutas',
                presentacion: 'Bolsa 80 g',
                precio: 90,
                estado: 'DISPONIBLE',
                existencia: 28,
                desglose: {
                    inicial: 40,
                    entradas: 15,
                    vendidas: 22,
                    muestras: 4,
                    devoluciones: 0,
                    ajustes: -1,
                    existencia: 28
                }
            },
            {
                id: 'PRD-03',
                imagen_url: 'https://images.unsplash.com/photo-1571771894821-ce9b6c11b08e?auto=format&fit=crop&w=300&q=80',
                nombre: 'Banano Deshidratado',
                categoria: 'Frutas',
                presentacion: 'Bolsa 75 g',
                precio: 75,
                estado: 'DISPONIBLE',
                existencia: 35,
                desglose: {
                    inicial: 50,
                    entradas: 10,
                    vendidas: 20,
                    muestras: 5,
                    devoluciones: 0,
                    ajustes: 0,
                    existencia: 35
                }
            },
            {
                id: 'PRD-04',
                imagen_url: 'https://images.unsplash.com/photo-1610832958506-aa56368176cf?auto=format&fit=crop&w=300&q=80',
                nombre: 'Mix de Frutas',
                categoria: 'Mix',
                presentacion: 'Bolsa 120 g',
                precio: 105,
                estado: 'DISPONIBLE',
                existencia: 19,
                desglose: {
                    inicial: 30,
                    entradas: 12,
                    vendidas: 18,
                    muestras: 4,
                    devoluciones: 0,
                    ajustes: -1,
                    existencia: 19
                }
            }
        ];

        let resumenData = {
            ingreso_neto: 1020,
            costo_vendido: 580,
            margen_bruto: 440,
            gastos: 165,
            resultado: 275
        };

        // -------------------------------------------------------------------
        // 2. UTILIDADES DE FORMATO (Sin dentro de template literals)
        // -------------------------------------------------------------------
        function formatLempiras(monto) {
            const num = Number(monto || 0);
            return 'L ' + num.toLocaleString('es-HN', { minimumFractionDigits: 2, maximumFractionDigits: 2 });
        }

        function nombreClienteVisible(cliente) {
            return (cliente && cliente.trim() !== '') ? cliente.trim() : 'Venta en feria';
        }

        function badgeEstadoPedido(estado) {
            if (estado === 'ENTREGADO') {
                return '<span class="inline-flex px-2.5 py-0.5 rounded-full text-xs font-bold bg-cv-green/15 text-cv-dark">ENTREGADO</span>';
            }
            if (estado === 'CANCELADO') {
                return '<span class="inline-flex px-2.5 py-0.5 rounded-full text-xs font-bold bg-cv-dark/10 text-cv-dark/70">CANCELADO</span>';
            }
            return '<span class="inline-flex px-2.5 py-0.5 rounded-full text-xs font-bold bg-cv-orange/25 text-cv-dark">PENDIENTE</span>';
        }

        function badgeEstadoProducto(estado) {
            if (estado === 'DISPONIBLE') {
                return '<span class="inline-flex px-2.5 py-0.5 rounded-full text-xs font-bold bg-cv-green/15 text-cv-dark">DISPONIBLE</span>';
            }
            return '<span class="inline-flex px-2.5 py-0.5 rounded-full text-xs font-bold bg-cv-orange/20 text-cv-dark">' + estado + '</span>';
        }

        let toastTimeout;
        function showToast(mensaje) {
            const toast = document.getElementById('adminToast');
            const toastText = document.getElementById('adminToastText');
            toastText.textContent = mensaje;
            toast.classList.remove('opacity-0');
            clearTimeout(toastTimeout);
            toastTimeout = setTimeout(function () {
                toast.classList.add('opacity-0');
            }, 2200);
        }

        // -------------------------------------------------------------------
        // 3. NAVEGACIÓN ENTRE SECCIONES (Lateral md+ / Inferior < md)
        // -------------------------------------------------------------------
        function switchSection(sectionName) {
            document.querySelectorAll('.admin-section').forEach(function (sec) {
                sec.classList.add('hidden');
            });
            const target = document.getElementById('sec-' + sectionName);
            if (target) {
                target.classList.remove('hidden');
            }

            // Actualizar menú lateral
            document.querySelectorAll('.nav-item').forEach(function (btn) {
                const isActive = btn.dataset.nav === sectionName;
                btn.classList.toggle('bg-cv-dark', isActive);
                btn.classList.toggle('text-white', isActive);
                btn.classList.toggle('font-bold', isActive);
                btn.classList.toggle('text-cv-dark', !isActive);
                btn.classList.toggle('font-semibold', !isActive);
            });

            // Actualizar barra inferior móvil
            document.querySelectorAll('.nav-item-mobile').forEach(function (btn) {
                const isActive = btn.dataset.nav === sectionName;
                btn.classList.toggle('bg-cv-dark', isActive);
                btn.classList.toggle('text-white', isActive);
                btn.classList.toggle('font-bold', isActive);
                btn.classList.toggle('text-cv-dark', !isActive);
                btn.classList.toggle('font-semibold', !isActive);
            });

            closeDetailPanel();

            if (sectionName === 'resumen') {
                renderGraficas();
            }
            if (sectionName === 'pedidos' && dtPedidos) {
                dtPedidos.columns.adjust();
            }
            if (sectionName === 'productos' && dtProductos) {
                dtProductos.columns.adjust();
            }
        }

        document.querySelectorAll('[data-nav]').forEach(function (btn) {
            btn.addEventListener('click', function () {
                switchSection(btn.dataset.nav);
            });
        });

        // -------------------------------------------------------------------
        // 4. PANEL DE DETALLE ADAPTABLE (Lateral md+ / Inferior < md)
        // -------------------------------------------------------------------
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

        // -------------------------------------------------------------------
        // 5. SECCIÓN PEDIDOS (DataTable 2 + Tarjetas móviles + Detalle)
        // -------------------------------------------------------------------
        let dtPedidos = null;
        let estadoFiltroPedido = 'TODOS';
        let textoFiltroPedido = '';

        function getFilteredPedidos() {
            const query = textoFiltroPedido.trim().toLowerCase();
            return pedidosData.filter(function (p) {
                const cumpleEstado = (estadoFiltroPedido === 'TODOS') || (p.estado === estadoFiltroPedido);
                const clienteTexto = nombreClienteVisible(p.cliente).toLowerCase();
                const cumpleTexto =
                    !query ||
                    p.pedido_id.toLowerCase().includes(query) ||
                    clienteTexto.includes(query) ||
                    p.canal.toLowerCase().includes(query) ||
                    p.estado.toLowerCase().includes(query);
                return cumpleEstado && cumpleTexto;
            });
        }

        function renderPedidos() {
            const filtrados = getFilteredPedidos();

            // Render tarjetas para celular
            const cardsContainer = document.getElementById('pedidosCardsContainer');
            if (filtrados.length === 0) {
                cardsContainer.innerHTML = '<div class="bg-white rounded-2xl border border-cv-dark/10 p-6 text-center text-sm text-cv-dark/65">No hay pedidos que coincidan con el filtro.</div>';
            } else {
                cardsContainer.innerHTML = filtrados.map(function (p) {
                    return (
                        '<article onclick="abrirDetallePedido(\'' + p.pedido_id + '\')" class="bg-white rounded-2xl border border-cv-dark/10 p-4 shadow-xs active:scale-[0.99] transition cursor-pointer space-y-2.5">' +
                            '<div class="flex items-center justify-between gap-2">' +
                                '<span class="text-sm font-extrabold text-cv-dark">' + p.pedido_id + '</span>' +
                                badgeEstadoPedido(p.estado) +
                            '</div>' +
                            '<div class="text-sm font-semibold text-cv-dark">' + nombreClienteVisible(p.cliente) + '</div>' +
                            '<div class="flex items-center justify-between text-xs text-cv-dark/65">' +
                                '<span>' + p.canal + ' &bull; ' + p.creado_en + '</span>' +
                                '<span>' + p.articulos + ' art.</span>' +
                            '</div>' +
                            '<div class="pt-2 border-t border-cv-dark/8 flex items-center justify-between">' +
                                '<span class="text-xs font-medium text-cv-dark/60">Total</span>' +
                                '<span class="text-base font-extrabold text-cv-dark">' + formatLempiras(p.total) + '</span>' +
                            '</div>' +
                        '</article>'
                    );
                }).join('');
            }

            // Render tabla DataTables 2 para escritorio
            if (dtPedidos) {
                dtPedidos.destroy();
            }
            const tbody = document.getElementById('pedidosTableBody');
            tbody.innerHTML = filtrados.map(function (p) {
                return (
                    '<tr data-pedido-id="' + p.pedido_id + '">' +
                        '<td class="font-bold">' + p.pedido_id + '</td>' +
                        '<td class="text-cv-dark/75">' + p.creado_en + '</td>' +
                        '<td class="font-semibold">' + nombreClienteVisible(p.cliente) + '</td>' +
                        '<td>' + p.canal + '</td>' +
                        '<td>' + badgeEstadoPedido(p.estado) + '</td>' +
                        '<td>' + p.articulos + '</td>' +
                        '<td class="font-bold">' + formatLempiras(p.total) + '</td>' +
                    '</tr>'
                );
            }).join('');

            dtPedidos = new DataTable('#tablaPedidos', {
                pageLength: 5,
                lengthMenu: [5, 10, 25],
                searching: false,
                language: {
                    info: 'Mostrando _START_ a _END_ de _TOTAL_ pedidos',
                    infoEmpty: 'Sin pedidos para mostrar',
                    lengthMenu: 'Mostrar _MENU_',
                    paginate: {
                        first: 'Primero',
                        last: 'Último',
                        next: 'Siguiente',
                        previous: 'Anterior'
                    }
                }
            });

            $('#tablaPedidos tbody').off('click', 'tr').on('click', 'tr', function () {
                const id = $(this).data('pedido-id');
                if (id) {
                    abrirDetallePedido(id);
                }
            });
        }

        function abrirDetallePedido(pedidoId) {
            const pedido = pedidosData.find(function (item) {
                return item.pedido_id === pedidoId;
            });
            if (!pedido) return;

            detailTitle.textContent = 'Pedido ' + pedido.pedido_id;

            const itemsHtml = pedido.detalle_items.map(function (it) {
                return (
                    '<div class="p-3 rounded-xl bg-cv-cream border border-cv-dark/10 space-y-1">' +
                        '<div class="flex items-center justify-between font-bold text-cv-dark text-xs sm:text-sm">' +
                            '<span>' + it.producto + '</span>' +
                            '<span>' + formatLempiras(it.importe) + '</span>' +
                        '</div>' +
                        '<div class="text-xs text-cv-dark/70">' +
                            'Presentación: <strong>' + it.presentacion + '</strong> &bull; Cantidad: <strong>' + it.cantidad + '</strong>' +
                        '</div>' +
                        '<div class="text-xs text-cv-dark/70 flex items-center justify-between">' +
                            '<span>Precio unitario: ' + formatLempiras(it.precio_unitario) + '</span>' +
                            '<span>Descuento: ' + formatLempiras(it.descuento) + '</span>' +
                        '</div>' +
                    '</div>'
                );
            }).join('');

            const telefonoTexto = (pedido.telefono && pedido.telefono.trim() !== '') ? pedido.telefono : 'No registrado';
            const entregaTexto = (pedido.lugar_entrega && pedido.lugar_entrega.trim() !== '') ? pedido.lugar_entrega : 'No especificado';

            detailBody.innerHTML =
                '<div class="flex items-center justify-between">' +
                    '<span class="text-xs text-cv-dark/65">' + pedido.creado_en + ' &bull; ' + pedido.canal + '</span>' +
                    badgeEstadoPedido(pedido.estado) +
                '</div>' +
                '<div class="p-3.5 rounded-2xl bg-white border border-cv-dark/10 space-y-2">' +
                    '<div class="flex justify-between gap-2"><span class="text-cv-dark/65">Cliente:</span><span class="font-bold text-right">' + nombreClienteVisible(pedido.cliente) + '</span></div>' +
                    '<div class="flex justify-between gap-2"><span class="text-cv-dark/65">Teléfono:</span><span class="font-semibold text-right">' + telefonoTexto + '</span></div>' +
                    '<div class="flex justify-between gap-2"><span class="text-cv-dark/65">Lugar de entrega:</span><span class="font-semibold text-right">' + entregaTexto + '</span></div>' +
                '</div>' +
                '<div class="space-y-2">' +
                    '<p class="text-xs font-bold uppercase tracking-wider text-cv-dark/65">Artículos del pedido</p>' +
                    itemsHtml +
                '</div>' +
                '<div class="p-3.5 rounded-2xl bg-cv-cream border border-cv-dark/12 flex items-center justify-between">' +
                    '<span class="font-bold text-cv-dark">Total del pedido</span>' +
                    '<span class="text-lg font-extrabold text-cv-dark">' + formatLempiras(pedido.total) + '</span>' +
                '</div>';

            // Botones: Entregado, Cancelar (solo si está pendiente) y Contactar (si hay teléfono)
            let footerHtml = '';
            if (pedido.estado === 'PENDIENTE') {
                footerHtml +=
                '<button type="button" onclick="cambiarEstadoPedido(\'' + pedido.pedido_id + '\', \'ENTREGADO\')" class="px-3.5 py-2 rounded-xl bg-cv-green hover:bg-cv-dark text-white text-xs font-bold transition cursor-pointer">Entregado</button>';
                footerHtml +=
                    '<button type="button" onclick="cambiarEstadoPedido(\'' + pedido.pedido_id + '\', \'CANCELADO\')" class="px-3.5 py-2 rounded-xl bg-cv-orange/25 hover:bg-cv-orange/40 text-cv-dark text-xs font-bold transition cursor-pointer">Cancelar</button>';
            }

            if (pedido.telefono && pedido.telefono.trim() !== '') {
                const telLimpio = pedido.telefono.replace(/[^0-9]/g, '');
                footerHtml +=
                    '<a href="tel:' + telLimpio + '" class="px-3.5 py-2 rounded-xl bg-cv-dark hover:bg-cv-green text-white text-xs font-bold transition inline-flex items-center">Contactar</a>';
            }

            detailFooter.innerHTML = footerHtml;
            openDetailPanel();
        }

        function cambiarEstadoPedido(pedidoId, nuevoEstado) {
            pedidosData = pedidosData.map(function (p) {
                if (p.pedido_id === pedidoId) {
                    p.estado = nuevoEstado;
                }
                return p;
            });
            renderPedidos();
            abrirDetallePedido(pedidoId);
            showToast('Pedido ' + pedidoId + ' marcado como ' + nuevoEstado);
        }

        // Eventos de filtros de estado y búsqueda de pedidos
        document.querySelectorAll('.pedido-estado-btn').forEach(function (btn) {
            btn.addEventListener('click', function () {
                estadoFiltroPedido = btn.dataset.estado;
                document.querySelectorAll('.pedido-estado-btn').forEach(function (b) {
                    const active = b.dataset.estado === estadoFiltroPedido;
                    b.classList.toggle('bg-cv-dark', active);
                    b.classList.toggle('text-white', active);
                    b.classList.toggle('font-bold', active);
                    b.classList.toggle('bg-cv-cream', !active);
                    b.classList.toggle('text-cv-dark', !active);
                    b.classList.toggle('font-semibold', !active);
                });
                renderPedidos();
            });
        });

        document.getElementById('pedidoSearchInput').addEventListener('input', function (e) {
            textoFiltroPedido = e.target.value;
            renderPedidos();
        });


        // -------------------------------------------------------------------
        // 6. SECCIÓN PRODUCTOS (DataTable 2 + Tarjetas móviles + Detalle)
        // -------------------------------------------------------------------
        let dtProductos = null;
        let textoFiltroProducto = '';

        function getFilteredProductos() {
            const query = textoFiltroProducto.trim().toLowerCase();
            return productosData.filter(function (pr) {
                return (
                    !query ||
                    pr.nombre.toLowerCase().includes(query) ||
                    pr.categoria.toLowerCase().includes(query) ||
                    pr.presentacion.toLowerCase().includes(query) ||
                    pr.estado.toLowerCase().includes(query)
                );
            });
        }

        function renderProductos() {
            const filtrados = getFilteredProductos();

            // Tarjetas para celular
            const cardsContainer = document.getElementById('productosCardsContainer');
            if (filtrados.length === 0) {
                cardsContainer.innerHTML = '<div class="bg-white rounded-2xl border border-cv-dark/10 p-6 text-center text-sm text-cv-dark/65">No hay productos que coincidan.</div>';
            } else {
                cardsContainer.innerHTML = filtrados.map(function (pr) {
                    return (
                        '<article onclick="abrirDetalleProducto(\'' + pr.id + '\')" class="bg-white rounded-2xl border border-cv-dark/10 p-3.5 shadow-xs flex items-center gap-3.5 active:scale-[0.99] transition cursor-pointer">' +
                            '<img src="' + pr.imagen_url + '" alt="' + pr.nombre + '" class="w-16 h-16 rounded-xl object-cover border border-cv-dark/10 shrink-0 bg-cv-cream">' +
                            '<div class="flex-1 min-w-0">' +
                                '<div class="flex items-center justify-between gap-2">' +
                                    '<h3 class="text-sm font-bold text-cv-dark truncate">' + pr.nombre + '</h3>' +
                                    badgeEstadoProducto(pr.estado) +
                                '</div>' +
                                '<p class="text-xs text-cv-dark/65 mt-0.5">' + pr.categoria + ' &bull; ' + pr.presentacion + '</p>' +
                                '<div class="mt-2 flex items-center justify-between">' +
                                    '<span class="text-sm font-extrabold text-cv-dark">' + formatLempiras(pr.precio) + '</span>' +
                                    '<span class="text-xs font-bold text-cv-green">Existencia: ' + pr.existencia + '</span>' +
                                '</div>' +
                            '</div>' +
                        '</article>'
                    );
                }).join('');
            }

            // Tabla DataTables 2 para escritorio
            if (dtProductos) {
                dtProductos.destroy();
            }
            const tbody = document.getElementById('productosTableBody');
            tbody.innerHTML = filtrados.map(function (pr) {
                return (
                    '<tr data-producto-id="' + pr.id + '">' +
                        '<td>' +
                            '<div class="flex items-center gap-2">' +
                                '<img src="' + pr.imagen_url + '" alt="' + pr.nombre + '" class="w-10 h-10 rounded-lg object-cover border border-cv-dark/10 shrink-0">' +
                                '<span class="text-xs text-cv-dark/55 max-w-[140px] truncate">' + pr.imagen_url + '</span>' +
                            '</div>' +
                        '</td>' +
                        '<td class="font-bold">' + pr.nombre + '</td>' +
                        '<td>' + pr.categoria + '</td>' +
                        '<td>' + pr.presentacion + '</td>' +
                        '<td class="font-bold">' + formatLempiras(pr.precio) + '</td>' +
                        '<td>' + badgeEstadoProducto(pr.estado) + '</td>' +
                        '<td class="font-extrabold">' + pr.existencia + '</td>' +
                    '</tr>'
                );
            }).join('');

            dtProductos = new DataTable('#tablaProductos', {
                pageLength: 5,
                lengthMenu: [5, 10, 25],
                searching: false,
                language: {
                    info: 'Mostrando _START_ a _END_ de _TOTAL_ productos',
                    infoEmpty: 'Sin productos para mostrar',
                    lengthMenu: 'Mostrar _MENU_',
                    paginate: {
                        first: 'Primero',
                        last: 'Último',
                        next: 'Siguiente',
                        previous: 'Anterior'
                    }
                }
            });

            $('#tablaProductos tbody').off('click', 'tr').on('click', 'tr', function () {
                const id = $(this).data('producto-id');
                if (id) {
                    abrirDetalleProducto(id);
                }
            });
        }

        function abrirDetalleProducto(productoId) {
            const pr = productosData.find(function (item) {
                return item.id === productoId;
            });
            if (!pr) return;

            const d = pr.desglose;
            detailTitle.textContent = pr.nombre;

            detailBody.innerHTML =
                '<div class="flex items-center gap-3.5 p-3 rounded-2xl bg-cv-cream border border-cv-dark/10">' +
                    '<img src="' + pr.imagen_url + '" alt="' + pr.nombre + '" class="w-16 h-16 rounded-xl object-cover border border-cv-dark/10 shrink-0">' +
                    '<div class="min-w-0">' +
                        '<div class="flex items-center gap-2">' + badgeEstadoProducto(pr.estado) + '</div>' +
                        '<p class="text-xs text-cv-dark/70 mt-1">' + pr.categoria + ' &bull; ' + pr.presentacion + '</p>' +
                        '<p class="text-base font-extrabold text-cv-dark mt-0.5">' + formatLempiras(pr.precio) + '</p>' +
                    '</div>' +
                '</div>' +
                '<div class="space-y-2">' +
                    '<p class="text-xs font-bold uppercase tracking-wider text-cv-dark/65">Desglose de inventario</p>' +
                    '<div class="grid grid-cols-2 gap-2.5 text-xs">' +
                        '<div class="p-3 rounded-xl bg-white border border-cv-dark/10 flex justify-between"><span class="text-cv-dark/65">inicial</span><strong class="text-cv-dark">' + d.inicial + '</strong></div>' +
                        '<div class="p-3 rounded-xl bg-white border border-cv-dark/10 flex justify-between"><span class="text-cv-dark/65">entradas</span><strong class="text-cv-dark">' + d.entradas + '</strong></div>' +
                        '<div class="p-3 rounded-xl bg-white border border-cv-dark/10 flex justify-between"><span class="text-cv-dark/65">vendidas</span><strong class="text-cv-dark">' + d.vendidas + '</strong></div>' +
                        '<div class="p-3 rounded-xl bg-white border border-cv-dark/10 flex justify-between"><span class="text-cv-dark/65">muestras</span><strong class="text-cv-dark">' + d.muestras + '</strong></div>' +
                        '<div class="p-3 rounded-xl bg-white border border-cv-dark/10 flex justify-between"><span class="text-cv-dark/65">devoluciones</span><strong class="text-cv-dark">' + d.devoluciones + '</strong></div>' +
                        '<div class="p-3 rounded-xl bg-white border border-cv-dark/10 flex justify-between"><span class="text-cv-dark/65">ajustes</span><strong class="text-cv-dark">' + d.ajustes + '</strong></div>' +
                    '</div>' +
                    '<div class="p-3.5 rounded-xl bg-cv-green/12 border border-cv-green/30 flex items-center justify-between">' +
                        '<span class="text-xs font-bold uppercase text-cv-dark">existencia</span>' +
                        '<span class="text-lg font-extrabold text-cv-dark">' + d.existencia + '</span>' +
                    '</div>' +
                '</div>';

            detailFooter.innerHTML =
                '<button type="button" onclick="abrirModalMovimiento(\'' + pr.id + '\')" class="w-full sm:w-auto px-4 py-2.5 rounded-xl bg-cv-green hover:bg-cv-dark text-white text-xs font-bold transition cursor-pointer">Registrar movimiento</button>';

            openDetailPanel();
        }

        document.getElementById('productoSearchInput').addEventListener('input', function (e) {
            textoFiltroProducto = e.target.value;
            renderProductos();
        });

        // Modal de Nuevo Producto y Registrar Movimiento (diseño y simulación local)
        const actionModal = document.getElementById('actionModal');
        const actionModalTitle = document.getElementById('actionModalTitle');
        const actionModalBody = document.getElementById('actionModalBody');

        function closeActionModal() {
            actionModal.classList.add('hidden');
            actionModal.classList.remove('flex');
        }

        document.getElementById('btnCloseActionModal').addEventListener('click', closeActionModal);

        document.getElementById('btnNuevoProducto').addEventListener('click', function () {
            actionModalTitle.textContent = 'Nuevo producto';
            actionModalBody.innerHTML =
                '<form id="formNuevoProducto" class="space-y-3">' +
                    '<div><label class="block text-xs font-semibold mb-1">Nombre</label><input type="text" required placeholder="Ej. Remolacha Deshidratada" class="w-full px-3 py-2 rounded-xl border border-cv-dark/20 text-xs sm:text-sm"></div>' +
                    '<div class="grid grid-cols-2 gap-2.5">' +
                        '<div><label class="block text-xs font-semibold mb-1">Categoría</label><select class="w-full px-3 py-2 rounded-xl border border-cv-dark/20 text-xs sm:text-sm"><option>Frutas</option><option>Verduras</option><option>Mix</option></select></div>' +
                        '<div><label class="block text-xs font-semibold mb-1">Presentación</label><input type="text" required placeholder="Ej. Bolsa 70 g" class="w-full px-3 py-2 rounded-xl border border-cv-dark/20 text-xs sm:text-sm"></div>' +
                    '</div>' +
                    '<div class="grid grid-cols-2 gap-2.5">' +
                        '<div><label class="block text-xs font-semibold mb-1">Precio (L)</label><input type="number" step="0.01" required placeholder="85.00" class="w-full px-3 py-2 rounded-xl border border-cv-dark/20 text-xs sm:text-sm"></div>' +
                        '<div><label class="block text-xs font-semibold mb-1">Existencia inicial</label><input type="number" required placeholder="25" class="w-full px-3 py-2 rounded-xl border border-cv-dark/20 text-xs sm:text-sm"></div>' +
                    '</div>' +
                    '<div class="pt-2 flex justify-end gap-2">' +
                        '<button type="button" onclick="closeActionModal()" class="px-3.5 py-2 rounded-xl border border-cv-dark/20 text-xs font-semibold cursor-pointer">Cancelar</button>' +
                        '<button type="submit" class="px-4 py-2 rounded-xl bg-cv-green hover:bg-cv-dark text-white text-xs font-bold cursor-pointer">Guardar</button>' +
                    '</div>' +
                '</form>';

            actionModal.classList.remove('hidden');
            actionModal.classList.add('flex');

            document.getElementById('formNuevoProducto').addEventListener('submit', function (e) {
                e.preventDefault();
                const inputs = e.target.querySelectorAll('input, select');
                const nombre = inputs[0].value.trim();
                const categoria = inputs[1].value;
                const presentacion = inputs[2].value.trim();
                const precio = Number(inputs[3].value || 0);
                const inicial = Number(inputs[4].value || 0);

                const nuevo = {
                    id: 'PRD-0' + (productosData.length + 1),
                    imagen_url: 'https://images.unsplash.com/photo-1540420773420-3366772f4999?auto=format&fit=crop&w=300&q=80',
                    nombre: nombre,
                    categoria: categoria,
                    presentacion: presentacion,
                    precio: precio,
                    estado: 'DISPONIBLE',
                    existencia: inicial,
                    desglose: {
                        inicial: inicial,
                        entradas: 0,
                        vendidas: 0,
                        muestras: 0,
                        devoluciones: 0,
                        ajustes: 0,
                        existencia: inicial
                    }
                };

                productosData.push(nuevo);
                renderProductos();
                closeActionModal();
                showToast('Producto "' + nombre + '" agregado al catálogo');
            });
        });

        function abrirModalMovimiento(productoId) {
            const pr = productosData.find(function (item) {
                return item.id === productoId;
            });
            if (!pr) return;

            actionModalTitle.textContent = 'Registrar movimiento — ' + pr.nombre;
            actionModalBody.innerHTML =
                '<form id="formMovimiento" class="space-y-3">' +
                    '<div>' +
                        '<label class="block text-xs font-semibold mb-1">Tipo de movimiento</label>' +
                        '<select id="tipoMov" class="w-full px-3 py-2 rounded-xl border border-cv-dark/20 text-xs sm:text-sm">' +
                            '<option value="entradas">entradas (+)</option>' +
                            '<option value="vendidas">vendidas (-)</option>' +
                            '<option value="muestras">muestras (-)</option>' +
                            '<option value="devoluciones">devoluciones (+)</option>' +
                            '<option value="ajustes">ajustes (+/-)</option>' +
                        '</select>' +
                    '</div>' +
                    '<div>' +
                        '<label class="block text-xs font-semibold mb-1">Cantidad</label>' +
                        '<input type="number" id="cantMov" required value="1" class="w-full px-3 py-2 rounded-xl border border-cv-dark/20 text-xs sm:text-sm">' +
                    '</div>' +
                    '<div class="pt-2 flex justify-end gap-2">' +
                        '<button type="button" onclick="closeActionModal()" class="px-3.5 py-2 rounded-xl border border-cv-dark/20 text-xs font-semibold cursor-pointer">Cancelar</button>' +
                        '<button type="submit" class="px-4 py-2 rounded-xl bg-cv-green hover:bg-cv-dark text-white text-xs font-bold cursor-pointer">Aplicar</button>' +
                    '</div>' +
                '</form>';

            actionModal.classList.remove('hidden');
            actionModal.classList.add('flex');

            document.getElementById('formMovimiento').addEventListener('submit', function (e) {
                e.preventDefault();
                const tipo = document.getElementById('tipoMov').value;
                const cant = Number(document.getElementById('cantMov').value || 0);

                if (tipo === 'entradas' || tipo === 'devoluciones') {
                    pr.desglose[tipo] += Math.abs(cant);
                    pr.existencia += Math.abs(cant);
                } else if (tipo === 'vendidas' || tipo === 'muestras') {
                    pr.desglose[tipo] += Math.abs(cant);
                    pr.existencia -= Math.abs(cant);
                } else if (tipo === 'ajustes') {
                    pr.desglose.ajustes += cant;
                    pr.existencia += cant;
                }

                pr.desglose.existencia = pr.existencia;
                renderProductos();
                abrirDetalleProducto(pr.id);
                closeActionModal();
                showToast('Movimiento registrado en ' + pr.nombre);
            });
        }


        // -------------------------------------------------------------------
        // 7. SECCIÓN RESUMEN (Tarjetas con nombres exactos, sin gráficas)
        // -------------------------------------------------------------------
        function renderResumen() {
            const tarjetas = [
                { campo: 'ingreso_neto', etiqueta: 'Ingreso neto', acento: 'border-cv-green/40 bg-white' },
                { campo: 'costo_vendido', etiqueta: 'Costo vendido', acento: 'border-cv-dark/12 bg-white' },
                { campo: 'margen_bruto', etiqueta: 'Margen bruto', acento: 'border-cv-green/40 bg-white' },
                { campo: 'gastos', etiqueta: 'Gastos', acento: 'border-cv-orange/45 bg-white' },
                { campo: 'resultado', etiqueta: 'Resultado', acento: 'border-cv-dark/25 bg-cv-cream' }
            ];

            const container = document.getElementById('resumenCardsContainer');
            container.innerHTML = tarjetas.map(function (t) {
                const valor = resumenData[t.campo];
                return (
                    '<div class="rounded-2xl border ' + t.acento + ' p-5 shadow-xs flex flex-col justify-between gap-3">' +
                        '<div class="flex items-center justify-between">' +
                            '<span class="text-xs font-bold uppercase tracking-wider text-cv-dark/65">' + t.campo + '</span>' +
                            '<span class="w-2.5 h-2.5 rounded-full bg-cv-green"></span>' +
                        '</div>' +
                        '<div>' +
                            '<p class="text-xs font-medium text-cv-dark/70">' + t.etiqueta + '</p>' +
                            '<p class="text-2xl font-extrabold text-cv-dark mt-1">' + formatLempiras(valor) + '</p>' +
                        '</div>' +
                    '</div>'
                );
            }).join('');
        }

        // -------------------------------------------------------------------
        // 8. GRÁFICAS DEL DASHBOARD
        // -------------------------------------------------------------------
        const graficas = {};

        function dibujar(id, tipo, etiquetas, valores, colores, opciones) {
            if (typeof Chart === 'undefined') return;
            if (graficas[id]) graficas[id].destroy();
            graficas[id] = new Chart(document.getElementById(id), {
                type: tipo,
                data: { labels: etiquetas, datasets: [{ data: valores, backgroundColor: colores }] },
                options: Object.assign({ responsive: true, maintainAspectRatio: false }, opciones)
            });
        }

        function renderGraficas() {
            const porDia = {};
            const porProducto = {};
            const porEstado = { PENDIENTE: 0, ENTREGADO: 0, CANCELADO: 0 };

            pedidosData.forEach(function (p) {
                porEstado[p.estado] += 1;
                if (p.estado !== 'ENTREGADO') return;
                const dia = p.creado_en.slice(0, 10);
                porDia[dia] = (porDia[dia] || 0) + p.total;
                p.detalle_items.forEach(function (it) {
                    porProducto[it.producto] = (porProducto[it.producto] || 0) + it.cantidad;
                });
            });

            const sinLeyenda = { plugins: { legend: { display: false } } };
            const dias = Object.keys(porDia).sort();
            dibujar('chartVentas', 'bar', dias, dias.map(function (d) { return porDia[d]; }), '#4AA64A', sinLeyenda);

            const nombres = Object.keys(porProducto).sort(function (a, b) { return porProducto[b] - porProducto[a]; });
            dibujar('chartProductos', 'bar', nombres, nombres.map(function (n) { return porProducto[n]; }), '#F7A51D',
                Object.assign({ indexAxis: 'y' }, sinLeyenda));

            dibujar('chartEstados', 'doughnut', Object.keys(porEstado), Object.values(porEstado),
                ['#F7A51D', '#4AA64A', '#9AA89D'], { plugins: { legend: { position: 'bottom' } } });

            const bajos = productosData.filter(function (pr) { return pr.existencia <= 20; });
            document.getElementById('stockBajo').innerHTML = bajos.length === 0
                ? '<li class="text-cv-dark/65">Ningún producto por reponer.</li>'
                : bajos.map(function (pr) {
                    return '<li class="flex justify-between gap-3"><span>' + escapar(pr.nombre) + '</span><strong>' + pr.existencia + '</strong></li>';
                }).join('');
        }

        // -------------------------------------------------------------------
        // 9. CUENTA Y ADMINISTRADORES (datos de ejemplo)
        // -------------------------------------------------------------------
        const miCuenta = { id: 1, nombre: 'Administrador de ejemplo', correo: 'admin@ejemplo.com', telefono: '+504 0000-0000' };
        let adminsData = [{ id: 1, nombre: miCuenta.nombre, correo: miCuenta.correo, activo: true }];

        function escapar(texto) {
            const div = document.createElement('div');
            div.textContent = texto;
            return div.innerHTML;
        }

        function renderCuenta() {
            document.getElementById('cuentaNombre').textContent = miCuenta.nombre;
            document.getElementById('cuentaCorreo').textContent = miCuenta.correo;
            document.getElementById('cuentaTelefono').textContent = miCuenta.telefono;
        }

        function renderAdmins() {
            document.getElementById('listaAdmins').innerHTML = adminsData.map(function (a) {
                const accion = a.id === miCuenta.id
                    ? '<span class="text-xs font-bold text-cv-dark/60">Tú</span>'
                    : '<button type="button" onclick="alternarAdmin(' + a.id + ')" class="px-3 py-2 rounded-xl border border-cv-dark/20 text-xs font-bold cursor-pointer">' + (a.activo ? 'Desactivar' : 'Activar') + '</button>';
                return '<li class="bg-white rounded-2xl border border-cv-dark/10 p-4 flex items-center justify-between gap-3">' +
                    '<div class="min-w-0"><p class="text-sm font-bold truncate">' + escapar(a.nombre) + '</p>' +
                    '<p class="text-xs text-cv-dark/65 truncate">' + escapar(a.correo) + ' &bull; ' + (a.activo ? 'Activo' : 'Inactivo') + '</p></div>' +
                    accion + '</li>';
            }).join('');
        }

        function alternarAdmin(id) {
            adminsData.forEach(function (a) { if (a.id === id) a.activo = !a.activo; });
            renderAdmins();
        }

        document.getElementById('formAdmin').addEventListener('submit', function (e) {
            e.preventDefault();
            const correo = document.getElementById('admCorreo').value.trim().toLowerCase();
            if (adminsData.some(function (a) { return a.correo === correo; })) {
                showToast('Ese correo ya está registrado');
                return;
            }
            adminsData.push({ id: adminsData.length + 1, nombre: document.getElementById('admNombre').value.trim(), correo: correo, activo: true });
            e.target.reset();
            renderAdmins();
            showToast('Administrador creado (simulación)');
        });

        document.getElementById('formPassword').addEventListener('submit', function (e) {
            e.preventDefault();
            e.target.reset();
            showToast('Contraseña actualizada (simulación)');
        });

        document.getElementById('btnCerrarSesion').addEventListener('click', function () {
            showToast('Sesión cerrada (simulación)');
        });

        // Inicialización al cargar la página
        document.addEventListener('DOMContentLoaded', function () {
            renderPedidos();
            renderProductos();
            renderResumen();
            renderCuenta();
            renderAdmins();
            renderGraficas();
        });
    </script>
    <%-- ===================================================================== --%>
    <%-- FIN COMPONENTE: DATOS DE EJEMPLO Y LÓGICA JS                          --%>
    <%-- ===================================================================== --%>
        <%@include file="componets/chatbot-admin.jsp" %>
</body>
</html>