<%-- DASHBOARD > GRÁFICAS: ventas por día, unidades por producto, pedidos por estado y existencias bajas (Chart.js). Lee pedidosData y productosData (definidos en pedidos.jsp y productos.jsp).
     El script va ANTES del HTML a propósito: así la sección conserva su espaciado (el último elemento visible sigue siendo el último hijo). --%>
<script>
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
</script>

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
