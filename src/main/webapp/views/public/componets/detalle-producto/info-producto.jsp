<%-- COMPONENTE: INFORMACIÓN Y COMPRA (nombre, precio, etiquetas, cantidad + "Agregar al pedido" fijo en celular, descripción y usos).
     Su script maneja la cantidad y actualiza el contador #cartBadge de la navbar. --%>
<section class="space-y-3">
    <p class="text-xs font-bold uppercase tracking-wider text-cv-dark/70">Fruta tropical deshidratada</p>
    <h1 class="text-2xl md:text-3xl font-extrabold leading-tight">Mix tropical: mango, piña y banano</h1>
    <p class="text-sm text-cv-dark/80">Bolsa resellable &bull; 80 g</p>
    <p class="text-3xl font-extrabold">L --</p>
    <p class="text-xs text-cv-dark/70">Pagas al recibir tu pedido.</p>
    <ul class="flex flex-wrap gap-2"><li class="px-3 py-1.5 rounded-full bg-cv-green/10 border border-cv-green/25 text-xs font-semibold">Sin azúcares añadidos</li><li class="px-3 py-1.5 rounded-full bg-cv-green/10 border border-cv-green/25 text-xs font-semibold">Sin conservantes artificiales</li><li class="px-3 py-1.5 rounded-full bg-cv-green/10 border border-cv-green/25 text-xs font-semibold">Lista para comer</li><li class="px-3 py-1.5 rounded-full bg-cv-green/10 border border-cv-green/25 text-xs font-semibold">Bolsa resellable</li></ul>
</section>

<%-- COMPRA: fija abajo en celular --%>
<div class="fixed md:static bottom-0 inset-x-0 z-30 bg-white md:bg-transparent border-t md:border-0 border-cv-dark/10 p-3 md:p-0 flex gap-3">
    <div class="flex items-center rounded-xl border border-cv-dark/20 bg-white">
        <button type="button" id="menos" aria-label="Quitar uno" class="w-11 h-12 text-xl font-bold cursor-pointer">&minus;</button>
        <output id="cantidad" class="w-8 text-center font-bold">1</output>
        <button type="button" id="mas" aria-label="Agregar uno" class="w-11 h-12 text-xl font-bold cursor-pointer">+</button>
    </div>
    <button type="button" id="agregar" class="flex-1 min-h-12 rounded-xl bg-cv-dark hover:bg-cv-green text-white text-sm font-bold cursor-pointer">Agregar al pedido</button>
</div>
<p id="aviso" role="status" class="text-sm font-semibold empty:hidden"></p>

<section class="space-y-2">
    <h2 class="text-base font-bold">Descripción</h2>
    <p class="text-sm leading-relaxed text-cv-dark/85">Mango, piña y banano seleccionados, con un proceso de deshidratado controlado que reduce el agua de la fruta y busca conservar su sabor, color y aroma natural. Textura suave y masticable.</p>
</section>
<section class="space-y-2">
    <h2 class="text-base font-bold">Disfrútala con</h2>
    <ul class="flex flex-wrap gap-2"><li class="px-3 py-1.5 rounded-full bg-cv-orange/20 text-xs font-semibold">Sola</li><li class="px-3 py-1.5 rounded-full bg-cv-orange/20 text-xs font-semibold">Yogurt</li><li class="px-3 py-1.5 rounded-full bg-cv-orange/20 text-xs font-semibold">Granola</li><li class="px-3 py-1.5 rounded-full bg-cv-orange/20 text-xs font-semibold">Avena</li><li class="px-3 py-1.5 rounded-full bg-cv-orange/20 text-xs font-semibold">Ensaladas</li><li class="px-3 py-1.5 rounded-full bg-cv-orange/20 text-xs font-semibold">Repostería</li></ul>
</section>

<script>
    (function () {
        let cantidad = 1;
        let enPedido = 0;
        const salida = document.getElementById('cantidad');
        function cambiar(paso) {
            cantidad = Math.min(20, Math.max(1, cantidad + paso));
            salida.textContent = cantidad;
        }
        document.getElementById('menos').addEventListener('click', function () { cambiar(-1); });
        document.getElementById('mas').addEventListener('click', function () { cambiar(1); });
        document.getElementById('agregar').addEventListener('click', function () {
            enPedido += cantidad;
            document.getElementById('cartBadge').textContent = enPedido;
            document.getElementById('aviso').textContent = 'Agregado a tu pedido: ' + cantidad;
        });
    })();
</script>
