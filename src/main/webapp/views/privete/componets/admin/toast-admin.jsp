<%-- AVISO FLOTANTE de confirmación. showToast(mensaje) se usa desde todas las secciones. --%>
<div id="adminToast" class="fixed bottom-20 md:bottom-6 left-1/2 -translate-x-1/2 z-50 pointer-events-none opacity-0 transition-opacity duration-200">
    <div class="bg-cv-dark text-white text-xs sm:text-sm font-medium px-4 py-2.5 rounded-full shadow-lg flex items-center gap-2">
        <span class="w-2 h-2 rounded-full bg-cv-orange"></span>
        <span id="adminToastText">Listo</span>
    </div>
</div>

<script>
    let toastTimeout;
    function showToast(mensaje) {
        const toast = document.getElementById('adminToast');
        const toastText = document.getElementById('adminToastText');
        toastText.textContent = mensaje;
        toast.classList.remove('opacity-0');
        clearTimeout(toastTimeout);
        toastTimeout = setTimeout(function () {
            toast.classList.add('opacity-0');
        }, 2200);
    }
</script>
