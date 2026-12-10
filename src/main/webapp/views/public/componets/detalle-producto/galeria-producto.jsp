<%-- COMPONENTE: GALERÍA (foto grande y miniaturas; cada vista será una fila de producto_imagen). Su script cambia la vista activa. --%>
<section aria-label="Fotos del producto" class="min-w-0 md:sticky md:top-20">
    <div class="aspect-square rounded-3xl bg-white border border-dashed border-cv-dark/25 flex flex-col items-center justify-center text-center p-6">
        <p class="text-sm font-bold">Foto del producto</p>
        <p id="vistaActual" class="text-xs text-cv-dark/70 mt-1">Frente</p>
    </div>
    <div class="grid grid-cols-4 gap-2 mt-3"><button type="button" data-vista="Frente" aria-pressed="true" class="miniatura min-h-16 rounded-xl border-2 border-cv-green bg-white px-1 text-[11px] font-semibold cursor-pointer">Frente</button><button type="button" data-vista="Reverso" aria-pressed="false" class="miniatura min-h-16 rounded-xl border-2 border-cv-dark/10 bg-white px-1 text-[11px] font-semibold cursor-pointer">Reverso</button><button type="button" data-vista="Contenido" aria-pressed="false" class="miniatura min-h-16 rounded-xl border-2 border-cv-dark/10 bg-white px-1 text-[11px] font-semibold cursor-pointer">Contenido</button><button type="button" data-vista="En uso" aria-pressed="false" class="miniatura min-h-16 rounded-xl border-2 border-cv-dark/10 bg-white px-1 text-[11px] font-semibold cursor-pointer">En uso</button></div>
</section>

<script>
    (function () {
        document.querySelectorAll('.miniatura').forEach(function (boton) {
            boton.addEventListener('click', function () {
                document.querySelectorAll('.miniatura').forEach(function (b) {
                    const activa = b === boton;
                    b.setAttribute('aria-pressed', activa);
                    b.classList.toggle('border-cv-green', activa);
                    b.classList.toggle('border-cv-dark/10', !activa);
                });
                document.getElementById('vistaActual').textContent = boton.dataset.vista;
            });
        });
    })();
</script>
