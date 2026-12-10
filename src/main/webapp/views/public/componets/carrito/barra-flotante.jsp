<%@ page pageEncoding="UTF-8" %>
<%-- BARRA FLOTANTE (solo celular / tablet): total a pagar y botón de continuar, con el fondo oscuro del panel. --%>
<div id="fondo" hidden class="fixed inset-0 z-40 bg-black/40 lg:hidden"></div>
<div id="barra" class="fixed bottom-0 inset-x-0 z-30 lg:hidden bg-white border-t border-cv-dark/10 shadow-[0_-4px_16px_rgba(0,0,0,0.08)] px-4 py-3 flex items-center gap-3">
    <div class="min-w-0 flex-1"><p class="text-xs text-cv-dark/70 whitespace-nowrap">Total a pagar (<span id="barraItems">0</span>)</p><p id="barraTotal" class="text-lg font-extrabold leading-tight">L --</p></div>
    <button type="button" id="barraBtn" class="min-h-12 px-5 rounded-xl bg-cv-dark hover:bg-cv-green text-white text-sm font-bold cursor-pointer">Continuar</button>
</div>
