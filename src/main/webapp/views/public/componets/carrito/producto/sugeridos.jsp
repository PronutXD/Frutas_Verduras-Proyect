<%-- PRODUCTO > SUGERIDOS: "Quizá también te guste". Luego se llenan desde la BD. Su script va aquí mismo. --%>
<div class="space-y-3 pt-2">
    <h2 class="font-bold">Quizá también te guste</h2>
    <ul id="sugeridos" class="grid grid-cols-2 md:grid-cols-3 gap-3"></ul>
</div>

<script>
    (function () {
        const sugeridos = [
            { nombre: 'Mango deshidratado', det: 'Bolsa 80 g' },
            { nombre: 'Mix de frutas', det: 'Frasco' },
            { nombre: 'Chips de verduras', det: 'Bolsa 50 g' }
        ];
        document.getElementById('sugeridos').innerHTML = sugeridos.map(function (p) {
            return '<li class="bg-white rounded-2xl border border-cv-dark/10 p-3 space-y-2 last:hidden md:last:block">' +
                '<div class="aspect-square rounded-xl bg-cv-cream border border-dashed border-cv-dark/25 flex items-center justify-center text-xs">Foto</div>' +
                '<p class="text-sm font-bold leading-tight">' + p.nombre + '</p>' +
                '<div class="flex items-center justify-between gap-2"><span class="text-xs text-cv-dark/70">' + p.det + '</span>' +
                '<a href="${pageContext.request.contextPath}/" class="min-h-9 inline-flex items-center px-3 rounded-lg bg-cv-green/15 text-xs font-bold">Ver</a></div></li>';
        }).join('');
    })();
</script>
