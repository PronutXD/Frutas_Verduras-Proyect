<%@ page pageEncoding="UTF-8" %>
<%-- RESUMEN DEL PEDIDO (columna derecha en escritorio; panel desplegable en celular). Lo llena pintar() desde carrito.jsp. --%>
<aside id="resumen" aria-label="Resumen del pedido" class="lg:sticky lg:top-20 bg-white rounded-2xl border border-cv-dark/10 p-4 md:p-5 space-y-4">
    <div class="flex items-center justify-between"><h2 class="font-bold">Resumen del pedido</h2>
        <button type="button" id="cerrarResumen" class="lg:hidden w-11 h-11 -mr-2 text-xl cursor-pointer" aria-label="Cerrar resumen">&times;</button></div>
    <ul id="lineas" class="space-y-3 text-sm"></ul>
    <dl class="border-t border-cv-dark/10 pt-3 space-y-2 text-sm">
        <div class="flex justify-between"><dt>Subtotal</dt><dd id="subtotal">L --</dd></div>
        <div class="flex justify-between"><dt>Forma de pago</dt><dd class="font-semibold">Contra entrega</dd></div>
        <div class="flex justify-between text-lg font-extrabold pt-1"><dt>Total a pagar</dt><dd id="total">L --</dd></div>
    </dl>
    <button type="button" id="continuar" class="w-full min-h-12 rounded-xl bg-cv-dark hover:bg-cv-green text-white text-sm font-bold cursor-pointer">Continuar</button>
    <button type="submit" form="pasoEntrega" id="confirmar" class="hidden w-full min-h-12 rounded-xl bg-cv-dark hover:bg-cv-green text-white text-sm font-bold cursor-pointer">Confirmar pedido</button>
    <div class="rounded-xl bg-cv-green/10 p-3 text-xs space-y-1"><p class="font-bold">¿Dudas con tu pedido?</p><p>Escríbenos y te ayudamos antes de confirmar.</p></div>
    <ul class="text-xs text-cv-dark/75 space-y-1.5 border-t border-cv-dark/10 pt-3">
        <li>&bull; Pagas al recibir tu pedido.</li>
        <li>&bull; Te contactamos para coordinar la entrega.</li>
        <li>&bull; Podrás descargar tu comprobante.</li>
    </ul>
</aside>
