<%-- SECCIÓN: PRODUCTOS (buscador, tabla de escritorio con DataTables y tarjetas de celular). Su script maneja los datos, el detalle, "Nuevo producto" y "Registrar movimiento". --%>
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

<script>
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
</script>
