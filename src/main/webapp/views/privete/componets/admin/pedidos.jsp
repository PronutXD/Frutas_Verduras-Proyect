<%-- SECCIÓN: PEDIDOS (filtros, tabla de escritorio con DataTables y tarjetas de celular). Su script maneja los datos, filtros, render y el detalle del pedido. --%>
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

<script>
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
            lugar_entrega: 'Stand Krocia - Feria',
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
            lugar_entrega: 'Stand Krocia - Feria',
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
</script>
