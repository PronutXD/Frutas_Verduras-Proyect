<%@ page pageEncoding="UTF-8" %>
<%-- COMPONENTE: TÍTULO Y FILTROS POR CATEGORÍA. Avisa a las tarjetas con el evento "krocia:categoria". --%>
<section class="mb-5">
    <span class="inline-flex items-center gap-1.5 text-xs font-semibold uppercase tracking-wider text-cv-green bg-cv-green/10 px-3 py-1 rounded-full mb-2">
        <span class="w-1.5 h-1.5 rounded-full bg-cv-orange"></span>
        100% Natural &bull; Crujiente
    </span>
    <h1 class="text-xl sm:text-2xl font-bold text-cv-dark tracking-tight">
        Snacks deshidratados listos para disfrutar
    </h1>
    <p class="text-xs sm:text-sm text-cv-dark/70 mt-1">
        Frutas y verduras seleccionadas sin azúcares añadidos ni conservantes.
    </p>
</section>

<section aria-label="Filtros de categoría" class="mb-6">
    <div class="flex items-center gap-2 overflow-x-auto no-scrollbar pb-1" id="categoryFilters">
        <button 
            type="button" 
            data-filter="todos"
            class="filter-btn active shrink-0 px-4 py-2 rounded-full text-xs sm:text-sm font-semibold bg-cv-dark text-white shadow-xs transition cursor-pointer">
            Todos
        </button>
        <button 
            type="button" 
            data-filter="frutas"
            class="filter-btn shrink-0 px-4 py-2 rounded-full text-xs sm:text-sm font-semibold bg-white text-cv-dark border border-cv-dark/15 hover:border-cv-green transition cursor-pointer">
            Frutas
        </button>
        <button 
            type="button" 
            data-filter="verduras"
            class="filter-btn shrink-0 px-4 py-2 rounded-full text-xs sm:text-sm font-semibold bg-white text-cv-dark border border-cv-dark/15 hover:border-cv-green transition cursor-pointer">
            Verduras
        </button>
        <button 
            type="button" 
            data-filter="mix"
            class="filter-btn shrink-0 px-4 py-2 rounded-full text-xs sm:text-sm font-semibold bg-white text-cv-dark border border-cv-dark/15 hover:border-cv-green transition cursor-pointer">
            Mix
        </button>
    </div>
</section>

<script>
    // Filtros: marca el botón activo y avisa al catálogo con el evento "krocia:categoria".
    (function () {
        const filterButtons = document.querySelectorAll('.filter-btn');

        filterButtons.forEach(btn => {
            btn.addEventListener('click', () => {
                filterButtons.forEach(b => {
                    b.classList.remove('bg-cv-dark', 'text-white', 'shadow-xs');
                    b.classList.add('bg-white', 'text-cv-dark', 'border', 'border-cv-dark/15');
                });

                btn.classList.remove('bg-white', 'text-cv-dark', 'border', 'border-cv-dark/15');
                btn.classList.add('bg-cv-dark', 'text-white', 'shadow-xs');

                document.dispatchEvent(new CustomEvent('krocia:categoria', { detail: btn.dataset.filter }));
            });
        });
    })();
</script>
