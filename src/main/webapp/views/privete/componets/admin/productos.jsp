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
            vistasProducto(pr) +
            (pr.descripcion ? '<p class="text-xs text-cv-dark/75 leading-relaxed">' + escapar(pr.descripcion) + '</p>' : '') +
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
            '<button type="button" onclick="abrirFormularioProducto(\'' + pr.id + '\')" class="px-4 py-2.5 rounded-xl border border-cv-dark/20 text-xs font-bold cursor-pointer">Editar producto</button>' +
            '<button type="button" onclick="abrirModalMovimiento(\'' + pr.id + '\')" class="px-4 py-2.5 rounded-xl bg-cv-green hover:bg-cv-dark text-white text-xs font-bold transition cursor-pointer">Registrar movimiento</button>';

        openDetailPanel();
    }

    document.getElementById('productoSearchInput').addEventListener('input', function (e) {
        textoFiltroProducto = e.target.value;
        renderProductos();
    });

    // Las 4 vistas que muestra la ficha del producto, en este orden
    const VISTAS_PRODUCTO = ['Frontal', 'Trasera', 'En perspectiva', 'En uso'];

    function vistasProducto(pr) {
        const hay = (pr.imagenes || []).some(function (u) { return u; });
        if (!hay) return '';
        return '<div class="grid grid-cols-4 gap-2">' + VISTAS_PRODUCTO.map(function (nombre, i) {
            const url = (pr.imagenes || [])[i];
            return '<figure class="text-center">' +
                (url
                    ? '<img src="' + escapar(url) + '" alt="' + escapar(pr.nombre) + ' - ' + nombre.toLowerCase() + '" class="w-full aspect-square rounded-lg object-cover border border-cv-dark/10 bg-cv-cream">'
                    : '<div class="w-full aspect-square rounded-lg border border-dashed border-cv-dark/25 bg-white"></div>') +
                '<figcaption class="mt-1 text-[10px] text-cv-dark/65 leading-tight">' + nombre + '</figcaption></figure>';
        }).join('') + '</div>';
    }

    // Formulario de "Nuevo producto" (pr = null) y de "Editar producto" (pr = el producto)
    function abrirFormularioProducto(productoId) {
        try {
            construirFormularioProducto(productoId);
        } catch (e) {
            console.error(e);
            showToast('No se pudo abrir el formulario: ' + e.message);
        }
    }

    function construirFormularioProducto(productoId) {
        const pr = productoId == null ? null : productosData.find(function (item) { return String(item.id) === String(productoId); });
        if (productoId != null && !pr) return;
        const vistas = (pr && pr.imagenes) || [];
        const v = function (valor) { return escapar(valor == null ? '' : valor); };
        const categorias = ['Frutas', 'Verduras', 'Mix'].map(function (c) {
            return '<option' + (pr && pr.categoria === c ? ' selected' : '') + '>' + c + '</option>';
        }).join('');
        const estados = ['DISPONIBLE', 'AGOTADO', 'PROXIMAMENTE', 'OCULTO'].map(function (e) {
            return '<option value="' + e + '"' + (pr && pr.estado === e ? ' selected' : '') + '>' + e + '</option>';
        }).join('');
        const imagenes = VISTAS_PRODUCTO.map(function (nombre, i) {
            return '<div><label for="fpImagen' + (i + 1) + '" class="block text-xs font-semibold mb-1">Imagen ' + nombre.toLowerCase() + '</label>' +
                '<input id="fpImagen' + (i + 1) + '" type="url" maxlength="500" placeholder="https://..." value="' + v(vistas[i]) + '" class="w-full px-3 py-2 rounded-xl border border-cv-dark/20 text-xs sm:text-sm bg-white"></div>';
        }).join('');

        actionModalTitle.textContent = pr ? 'Editar producto' : 'Nuevo producto';
        actionModalBody.innerHTML =
            '<form id="formProducto" class="space-y-3">' +
                '<div><label for="fpNombre" class="block text-xs font-semibold mb-1">Nombre</label><input id="fpNombre" type="text" required maxlength="100" placeholder="Ej. Remolacha Deshidratada" value="' + v(pr && pr.nombre) + '" class="w-full px-3 py-2 rounded-xl border border-cv-dark/20 text-xs sm:text-sm bg-white"></div>' +
                '<div class="grid grid-cols-2 gap-2.5">' +
                    '<div><label for="fpCategoria" class="block text-xs font-semibold mb-1">Categoría</label><select id="fpCategoria" class="w-full px-3 py-2 rounded-xl border border-cv-dark/20 text-xs sm:text-sm bg-white">' + categorias + '</select></div>' +
                    '<div><label for="fpPresentacion" class="block text-xs font-semibold mb-1">Presentación</label><input id="fpPresentacion" type="text" required maxlength="50" placeholder="Ej. Bolsa 70 g" value="' + v(pr && pr.presentacion) + '" class="w-full px-3 py-2 rounded-xl border border-cv-dark/20 text-xs sm:text-sm bg-white"></div>' +
                '</div>' +
                '<div class="grid grid-cols-2 gap-2.5">' +
                    '<div><label for="fpPrecio" class="block text-xs font-semibold mb-1">Precio (L)</label><input id="fpPrecio" type="number" min="0" step="0.01" required placeholder="85.00" value="' + v(pr && pr.precio) + '" class="w-full px-3 py-2 rounded-xl border border-cv-dark/20 text-xs sm:text-sm bg-white"></div>' +
                    '<div><label for="fpCosto" class="block text-xs font-semibold mb-1">Costo por unidad (L)</label><input id="fpCosto" type="number" min="0" step="0.01" placeholder="45.00" value="' + v(pr && pr.costo) + '" class="w-full px-3 py-2 rounded-xl border border-cv-dark/20 text-xs sm:text-sm bg-white"></div>' +
                '</div>' +
                '<div><label for="fpDescripcion" class="block text-xs font-semibold mb-1">Descripción</label><textarea id="fpDescripcion" rows="2" maxlength="255" placeholder="Texto corto que ve el cliente" class="w-full px-3 py-2 rounded-xl border border-cv-dark/20 text-xs sm:text-sm bg-white">' + v(pr && pr.descripcion) + '</textarea></div>' +
                '<div><label for="fpIngredientes" class="block text-xs font-semibold mb-1">Ingredientes</label><input id="fpIngredientes" type="text" maxlength="255" placeholder="Ej. Mango 100 %" value="' + v(pr && pr.ingredientes) + '" class="w-full px-3 py-2 rounded-xl border border-cv-dark/20 text-xs sm:text-sm bg-white"></div>' +
                '<fieldset class="space-y-2.5 pt-1"><legend class="text-xs font-bold uppercase tracking-wider text-cv-dark/65 mb-1">Ficha del producto (opcional)</legend>' +
                '<div><label for="fpDescLarga" class="block text-xs font-semibold mb-1">Descripción larga</label><textarea id="fpDescLarga" rows="3" maxlength="2000" placeholder="Detalle completo para la página del producto" class="w-full px-3 py-2 rounded-xl border border-cv-dark/20 text-xs sm:text-sm bg-white">' + v(pr && pr.ficha && pr.ficha.descripcion_larga) + '</textarea></div>' +
                '<div><label for="fpSabor" class="block text-xs font-semibold mb-1">Sabor y textura</label><textarea id="fpSabor" rows="2" maxlength="2000" placeholder="Ej. Dulce y crujiente" class="w-full px-3 py-2 rounded-xl border border-cv-dark/20 text-xs sm:text-sm bg-white">' + v(pr && pr.ficha && pr.ficha.sabor_textura) + '</textarea></div>' +
                '<div><label for="fpUsos" class="block text-xs font-semibold mb-1">Usos sugeridos</label><input id="fpUsos" type="text" maxlength="255" placeholder="Ej. Snack, cereales, repostería" value="' + v(pr && pr.ficha && pr.ficha.usos) + '" class="w-full px-3 py-2 rounded-xl border border-cv-dark/20 text-xs sm:text-sm bg-white"></div>' +
                '<div><label for="fpConservacion" class="block text-xs font-semibold mb-1">Conservación</label><textarea id="fpConservacion" rows="2" maxlength="2000" placeholder="Ej. Lugar fresco y seco, bien cerrado" class="w-full px-3 py-2 rounded-xl border border-cv-dark/20 text-xs sm:text-sm bg-white">' + v(pr && pr.ficha && pr.ficha.conservacion) + '</textarea></div>' +
                '<div><label for="fpVidaUtil" class="block text-xs font-semibold mb-1">Vida útil</label><input id="fpVidaUtil" type="text" maxlength="100" placeholder="Ej. 12 meses" value="' + v(pr && pr.ficha && pr.ficha.vida_util) + '" class="w-full px-3 py-2 rounded-xl border border-cv-dark/20 text-xs sm:text-sm bg-white"></div>' +
                '<div><label for="fpElaboracion" class="block text-xs font-semibold mb-1">Elaboración</label><input id="fpElaboracion" type="text" maxlength="255" placeholder="Ej. Deshidratado a baja temperatura" value="' + v(pr && pr.ficha && pr.ficha.elaboracion) + '" class="w-full px-3 py-2 rounded-xl border border-cv-dark/20 text-xs sm:text-sm bg-white"></div>' +
                '</fieldset>' +
                (pr
                    ? '<div><label for="fpEstado" class="block text-xs font-semibold mb-1">Estado</label><select id="fpEstado" class="w-full px-3 py-2 rounded-xl border border-cv-dark/20 text-xs sm:text-sm bg-white">' + estados + '</select></div>'
                    : '<div><label for="fpExistencia" class="block text-xs font-semibold mb-1">Existencia inicial</label><input id="fpExistencia" type="number" min="0" step="1" placeholder="25" class="w-full px-3 py-2 rounded-xl border border-cv-dark/20 text-xs sm:text-sm bg-white"></div>') +
                '<fieldset class="space-y-2.5 pt-1"><legend class="text-xs font-bold uppercase tracking-wider text-cv-dark/65 mb-1">Imágenes (enlaces, opcionales)</legend>' + imagenes + '</fieldset>' +
                '<div class="pt-2 flex justify-end gap-2">' +
                    '<button type="button" onclick="closeActionModal()" class="px-3.5 py-2 rounded-xl border border-cv-dark/20 text-xs font-semibold cursor-pointer">Cancelar</button>' +
                    '<button type="submit" class="px-4 py-2 rounded-xl bg-cv-green hover:bg-cv-dark text-white text-xs font-bold cursor-pointer">Guardar</button>' +
                '</div>' +
            '</form>';

        actionModal.classList.remove('hidden');
        actionModal.classList.add('flex');

        document.getElementById('formProducto').addEventListener('submit', async function (e) {
            e.preventDefault();
            const campo = function (id) { return document.getElementById(id).value.trim(); };
            const datos = {
                accion: pr ? 'editar' : 'crear',
                nombre: campo('fpNombre'),
                categoria: campo('fpCategoria'),
                presentacion: campo('fpPresentacion'),
                precio: campo('fpPrecio'),
                costo: campo('fpCosto'),
                descripcion: campo('fpDescripcion'),
                ingredientes: campo('fpIngredientes'),
                descripcion_larga: campo('fpDescLarga'),
                sabor_textura: campo('fpSabor'),
                usos: campo('fpUsos'),
                conservacion: campo('fpConservacion'),
                vida_util: campo('fpVidaUtil'),
                elaboracion: campo('fpElaboracion'),
                imagen1: campo('fpImagen1'),
                imagen2: campo('fpImagen2'),
                imagen3: campo('fpImagen3'),
                imagen4: campo('fpImagen4')
            };
            if (pr) {
                datos.id = pr.id;
                datos.estado = campo('fpEstado');
            } else {
                datos.existencia = campo('fpExistencia');
            }
            try {
                await api('productos', datos);
                await cargarProductos();
            } catch (err) {
                showToast(err.message);
                return;
            }
            renderProductos();
            renderGraficas();
            closeActionModal();
            if (pr) {
                abrirDetalleProducto(pr.id);
            }
            showToast(pr ? 'Producto "' + datos.nombre + '" actualizado' : 'Producto "' + datos.nombre + '" agregado al catálogo');
        });
    }

    document.getElementById('btnNuevoProducto').addEventListener('click', function () {
        abrirFormularioProducto(null);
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
