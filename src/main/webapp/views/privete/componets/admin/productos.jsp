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
    let productosData = [];

    async function cargarProductos() {
        productosData = await api('productos');
    }

    // Imagen del producto; si no tiene, se muestra el isotipo de Krocia
    function imgProducto(pr) {
        return pr.imagen_url || (RAIZ + '/views/assets/img/Krocia-marca/02-isotipo/krocia-isotipo-64px.png');
    }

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
                        '<img src="' + escapar(imgProducto(pr)) + '" alt="' + escapar(pr.nombre) + '" class="w-16 h-16 rounded-xl object-cover border border-cv-dark/10 shrink-0 bg-cv-cream">' +
                        '<div class="flex-1 min-w-0">' +
                            '<div class="flex items-center justify-between gap-2">' +
                                '<h3 class="text-sm font-bold text-cv-dark truncate">' + escapar(pr.nombre) + '</h3>' +
                                badgeEstadoProducto(pr.estado) +
                            '</div>' +
                            '<p class="text-xs text-cv-dark/65 mt-0.5">' + escapar(pr.categoria) + ' &bull; ' + escapar(pr.presentacion) + '</p>' +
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
                            '<img src="' + escapar(imgProducto(pr)) + '" alt="' + escapar(pr.nombre) + '" class="w-10 h-10 rounded-lg object-cover border border-cv-dark/10 shrink-0">' +
                            '<span class="text-xs text-cv-dark/55 max-w-[140px] truncate">' + escapar(pr.imagen_url) + '</span>' +
                        '</div>' +
                    '</td>' +
                    '<td class="font-bold">' + escapar(pr.nombre) + '</td>' +
                    '<td>' + escapar(pr.categoria) + '</td>' +
                    '<td>' + escapar(pr.presentacion) + '</td>' +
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
            return String(item.id) === String(productoId);
        });
        if (!pr) return;

        const d = pr.desglose;
        detailTitle.textContent = pr.nombre;

        detailBody.innerHTML =
            '<div class="flex items-center gap-3.5 p-3 rounded-2xl bg-cv-cream border border-cv-dark/10">' +
                '<img src="' + escapar(imgProducto(pr)) + '" alt="' + escapar(pr.nombre) + '" class="w-16 h-16 rounded-xl object-cover border border-cv-dark/10 shrink-0">' +
                '<div class="min-w-0">' +
                    '<div class="flex items-center gap-2">' + badgeEstadoProducto(pr.estado) + '</div>' +
                    '<p class="text-xs text-cv-dark/70 mt-1">' + escapar(pr.categoria) + ' &bull; ' + escapar(pr.presentacion) + '</p>' +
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
            '<select id="estadoProducto" aria-label="Estado del producto" class="px-3 py-2.5 rounded-xl border border-cv-dark/20 text-xs font-semibold bg-white">' +
                ['DISPONIBLE', 'AGOTADO', 'PROXIMAMENTE', 'OCULTO'].map(function (e) {
                    return '<option value="' + e + '"' + (e === pr.estado ? ' selected' : '') + '>' + e + '</option>';
                }).join('') +
            '</select>' +
            '<button type="button" onclick="guardarEstadoProducto(\'' + pr.id + '\')" class="px-4 py-2.5 rounded-xl border border-cv-dark/20 text-xs font-bold cursor-pointer">Guardar estado</button>' +
            '<button type="button" onclick="abrirModalMovimiento(\'' + pr.id + '\')" class="w-full sm:w-auto px-4 py-2.5 rounded-xl bg-cv-green hover:bg-cv-dark text-white text-xs font-bold transition cursor-pointer">Registrar movimiento</button>';

        openDetailPanel();
    }

    document.getElementById('productoSearchInput').addEventListener('input', function (e) {
        textoFiltroProducto = e.target.value;
        renderProductos();
    });

    async function guardarEstadoProducto(productoId) {
        try {
            await api('productos', { accion: 'estado', id: productoId, estado: document.getElementById('estadoProducto').value });
            await cargarProductos();
        } catch (e) {
            showToast(e.message);
            return;
        }
        renderProductos();
        renderGraficas();
        abrirDetalleProducto(productoId);
        showToast('Estado actualizado');
    }

    document.getElementById('btnNuevoProducto').addEventListener('click', function () {
        actionModalTitle.textContent = 'Nuevo producto';
        actionModalBody.innerHTML =
            '<form id="formNuevoProducto" class="space-y-3">' +
                '<div><label for="npNombre" class="block text-xs font-semibold mb-1">Nombre</label><input id="npNombre" type="text" required maxlength="100" placeholder="Ej. Remolacha Deshidratada" class="w-full px-3 py-2 rounded-xl border border-cv-dark/20 text-xs sm:text-sm"></div>' +
                '<div class="grid grid-cols-2 gap-2.5">' +
                    '<div><label for="npCategoria" class="block text-xs font-semibold mb-1">Categoría</label><select id="npCategoria" class="w-full px-3 py-2 rounded-xl border border-cv-dark/20 text-xs sm:text-sm"><option>Frutas</option><option>Verduras</option><option>Mix</option></select></div>' +
                    '<div><label for="npPresentacion" class="block text-xs font-semibold mb-1">Presentación</label><input id="npPresentacion" type="text" required maxlength="50" placeholder="Ej. Bolsa 70 g" class="w-full px-3 py-2 rounded-xl border border-cv-dark/20 text-xs sm:text-sm"></div>' +
                '</div>' +
                '<div class="grid grid-cols-2 gap-2.5">' +
                    '<div><label for="npPrecio" class="block text-xs font-semibold mb-1">Precio (L)</label><input id="npPrecio" type="number" min="0" step="0.01" required placeholder="85.00" class="w-full px-3 py-2 rounded-xl border border-cv-dark/20 text-xs sm:text-sm"></div>' +
                    '<div><label for="npCosto" class="block text-xs font-semibold mb-1">Costo por unidad (L)</label><input id="npCosto" type="number" min="0" step="0.01" placeholder="45.00" class="w-full px-3 py-2 rounded-xl border border-cv-dark/20 text-xs sm:text-sm"></div>' +
                '</div>' +
                '<div class="grid grid-cols-2 gap-2.5">' +
                    '<div><label for="npExistencia" class="block text-xs font-semibold mb-1">Existencia inicial</label><input id="npExistencia" type="number" min="0" step="1" placeholder="25" class="w-full px-3 py-2 rounded-xl border border-cv-dark/20 text-xs sm:text-sm"></div>' +
                    '<div><label for="npImagen" class="block text-xs font-semibold mb-1">Imagen (enlace, opcional)</label><input id="npImagen" type="url" maxlength="500" placeholder="https://..." class="w-full px-3 py-2 rounded-xl border border-cv-dark/20 text-xs sm:text-sm"></div>' +
                '</div>' +
                '<div class="pt-2 flex justify-end gap-2">' +
                    '<button type="button" onclick="closeActionModal()" class="px-3.5 py-2 rounded-xl border border-cv-dark/20 text-xs font-semibold cursor-pointer">Cancelar</button>' +
                    '<button type="submit" class="px-4 py-2 rounded-xl bg-cv-green hover:bg-cv-dark text-white text-xs font-bold cursor-pointer">Guardar</button>' +
                '</div>' +
            '</form>';

        actionModal.classList.remove('hidden');
        actionModal.classList.add('flex');

        document.getElementById('formNuevoProducto').addEventListener('submit', async function (e) {
            e.preventDefault();
            const nombre = document.getElementById('npNombre').value.trim();
            try {
                await api('productos', {
                    accion: 'crear',
                    nombre: nombre,
                    categoria: document.getElementById('npCategoria').value,
                    presentacion: document.getElementById('npPresentacion').value.trim(),
                    precio: document.getElementById('npPrecio').value,
                    costo: document.getElementById('npCosto').value,
                    existencia: document.getElementById('npExistencia').value,
                    imagen_url: document.getElementById('npImagen').value.trim()
                });
                await cargarProductos();
            } catch (err) {
                showToast(err.message);
                return;
            }
            renderProductos();
            renderGraficas();
            closeActionModal();
            showToast('Producto "' + nombre + '" agregado al catálogo');
        });
    });

    function abrirModalMovimiento(productoId) {
        const pr = productosData.find(function (item) {
            return String(item.id) === String(productoId);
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

        document.getElementById('formMovimiento').addEventListener('submit', async function (e) {
            e.preventDefault();
            try {
                await api('productos', {
                    accion: 'movimiento',
                    id: pr.id,
                    tipo: document.getElementById('tipoMov').value,
                    cantidad: document.getElementById('cantMov').value
                });
                await cargarProductos();
            } catch (err) {
                showToast(err.message);
                return;
            }
            renderProductos();
            renderGraficas();
            abrirDetalleProducto(pr.id);
            closeActionModal();
            showToast('Movimiento registrado en ' + pr.nombre);
        });
    }
</script>
