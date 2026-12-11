<%-- DASHBOARD > CIFRAS: ingreso, costo, margen, gastos y resultado en tarjetas. Su script dibuja las tarjetas con resumenData.
     El script va ANTES del HTML a propósito: así la sección conserva su espaciado (el último elemento visible sigue siendo el último hijo). --%>
<script>
    let resumenData = { ingreso_neto: 0, costo_vendido: 0, margen_bruto: 0, gastos: 0, resultado: 0 };

    async function cargarResumen() {
        resumenData = await api('dashboard');
    }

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
</script>

<div id="resumenCardsContainer" class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4"></div>
