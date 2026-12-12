<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Administración | Krocia</title>

    <!-- Tipografía Google: Montserrat -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;500;600;700;800&display=swap" rel="stylesheet">

    <!-- Tailwind CSS v4 por CDN -->
    <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>

    <!-- DataTables 2 CSS -->
    <link rel="stylesheet" href="https://cdn.datatables.net/2.1.8/css/dataTables.dataTables.min.css">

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
        /* Ajustes visuales para DataTables 2 alineados con Krocia */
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
    <%@ include file="/views/pwa.jsp" %>
</head>
<body class="bg-cv-cream text-cv-dark font-sans antialiased min-h-screen">

    <%@ include file="componets/navbars/navbar-admin.jsp" %>

    <div class="flex min-h-[calc(100vh-65px)]">

        <%@ include file="componets/sidebars/sidebar-admin.jsp" %>

        <!-- Área principal de trabajo: una sección visible a la vez -->
        <main class="flex-1 px-4 md:px-6 pt-5 pb-24 md:pb-10 max-w-full overflow-x-hidden">
            <%@ include file="componets/admin/dashboard.jsp" %>

            <%@ include file="componets/admin/pedidos.jsp" %>

            <%@ include file="componets/admin/productos.jsp" %>

            <%-- mi-cuenta va antes que administradores porque este usa miCuenta al cargar su script --%>
            <%@ include file="componets/admin/mi-cuenta.jsp" %>

            <%@ include file="componets/admin/administradores.jsp" %>
        </main>
    </div>

    <%@ include file="componets/sidebars/barra-inferior-admin.jsp" %>

    <%@ include file="componets/modales/panel-detalle.jsp" %>

    <%@ include file="componets/modales/modal-accion.jsp" %>

    <%@ include file="componets/admin/toast-admin.jsp" %>

    <!-- jQuery y DataTables 2 JS -->
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
    <script src="https://cdn.datatables.net/2.1.8/js/dataTables.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.1/dist/chart.umd.min.js"></script>

    <%-- SCRIPT DE LA PÁGINA: utilidades de formato, navegación entre secciones e inicio.
         Va aquí porque conecta la sidebar, la barra inferior y todas las secciones. Cada sección trae su propio script. --%>
    <script>
        // Formato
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

        // Navegación entre secciones (sidebar md+ / barra inferior < md)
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

        // Escapa texto para insertarlo como HTML (lo usan las gráficas y la lista de administradores)
        function escapar(texto) {
            return String(texto == null ? '' : texto)
                .replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;')
                .replace(/"/g, '&quot;').replace(/'/g, '&#39;');
        }

        // Botón "ojo" para ver u ocultar lo que se escribe en un campo de contraseña
        function activarVerClave(id) {
            const campo = document.getElementById(id);
            if (!campo) return;
            const ojo = '<svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="1.8" viewBox="0 0 24 24" aria-hidden="true"><path stroke-linecap="round" stroke-linejoin="round" d="M2.04 12.32a1 1 0 0 1 0-.64C3.42 7.51 7.36 4.5 12 4.5c4.64 0 8.57 3.01 9.96 7.18.07.21.07.43 0 .64C20.58 16.49 16.64 19.5 12 19.5c-4.64 0-8.57-3.01-9.96-7.18Z"/><path stroke-linecap="round" stroke-linejoin="round" d="M15 12a3 3 0 1 1-6 0 3 3 0 0 1 6 0Z"/></svg>';
            const ojoTachado = '<svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="1.8" viewBox="0 0 24 24" aria-hidden="true"><path stroke-linecap="round" stroke-linejoin="round" d="M3.98 8.22A10.48 10.48 0 0 0 1.93 12c1.29 4.34 5.31 7.5 10.07 7.5 1.99 0 3.84-.55 5.42-1.51M6.23 6.23A10.45 10.45 0 0 1 12 4.5c4.76 0 8.77 3.16 10.07 7.5a10.52 10.52 0 0 1-4.29 5.77M6.23 6.23 3 3m3.23 3.23 3.65 3.65m7.89 7.89L21 21m-3.23-3.23-3.65-3.65m0 0a3 3 0 1 0-4.24-4.24m4.24 4.24L9.88 9.88"/></svg>';
            const envoltorio = document.createElement('div');
            envoltorio.className = 'relative';
            campo.parentNode.insertBefore(envoltorio, campo);
            envoltorio.appendChild(campo);
            campo.classList.add('pr-12');
            const boton = document.createElement('button');
            boton.type = 'button';
            boton.className = 'absolute right-0 top-0 h-full w-12 flex items-center justify-center text-cv-dark/60 hover:text-cv-dark cursor-pointer';
            boton.setAttribute('aria-label', 'Mostrar contraseña');
            boton.setAttribute('aria-pressed', 'false');
            boton.innerHTML = ojo;
            boton.addEventListener('click', function () {
                const visible = campo.type === 'password';
                campo.type = visible ? 'text' : 'password';
                boton.setAttribute('aria-pressed', String(visible));
                boton.setAttribute('aria-label', visible ? 'Ocultar contraseña' : 'Mostrar contraseña');
                boton.innerHTML = visible ? ojoTachado : ojo;
            });
            envoltorio.appendChild(boton);
        }

        // Llamadas al servidor (servlets Sv*). GET si no hay datos; POST con los datos si los hay.
        const RAIZ = '${pageContext.request.contextPath}';

        async function api(ruta, datos) {
            const opciones = { credentials: 'same-origin', headers: { 'X-Requested-With': 'fetch' } };
            if (datos) {
                opciones.method = 'POST';
                opciones.headers['Content-Type'] = 'application/x-www-form-urlencoded;charset=UTF-8';
                opciones.body = new URLSearchParams(datos).toString();
            }
            let res;
            try {
                res = await fetch(RAIZ + '/admin/' + ruta, opciones);
            } catch (e) {
                throw new Error('No hay conexión con el servidor.');
            }
            if (res.status === 401) {
                location.href = RAIZ + '/login';
                throw new Error('Tu sesión terminó. Inicia sesión de nuevo.');
            }
            let cuerpo = null;
            try { cuerpo = await res.json(); } catch (e) { /* sin cuerpo */ }
            if (!res.ok) {
                throw new Error((cuerpo && cuerpo.error) || 'No se pudo completar la operación.');
            }
            return cuerpo;
        }

        // Inicialización: cada sección pide sus datos al servidor y luego se dibuja
        async function iniciar() {
            ['passActual', 'passNueva', 'admPass'].forEach(activarVerClave);
            const cargas = await Promise.allSettled([
                cargarPedidos(), cargarProductos(), cargarResumen(), cargarCuenta(), cargarAdmins()
            ]);
            const fallo = cargas.find(function (c) { return c.status === 'rejected'; });
            if (fallo) {
                showToast(fallo.reason && fallo.reason.message ? fallo.reason.message : 'No se pudieron cargar los datos.');
            }
            renderPedidos();
            renderProductos();
            renderResumen();
            renderCuenta();
            renderAdmins();
            renderGraficas();
        }
        document.addEventListener('DOMContentLoaded', iniciar);

        // Si el navegador restaura la página desde su memoria (botón "atrás"), se vuelve a pedir al
        // servidor: sin sesión de administrador lo manda al inicio de sesión.
        window.addEventListener('pageshow', function (e) {
            if (e.persisted) {
                document.body.style.visibility = 'hidden';
                window.location.reload();
            }
        });
    </script>

    <%@include file="componets/chatbot-admin.jsp" %>
</body>
</html>
