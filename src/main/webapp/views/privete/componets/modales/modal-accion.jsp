<%-- MODAL DE ACCIÓN (nuevo producto / registrar movimiento). Lo llena productos.jsp. --%>
<div id="actionModal" class="fixed inset-0 z-50 bg-cv-dark/45 hidden items-center justify-center p-4">
    <div class="bg-white rounded-2xl border border-cv-dark/15 shadow-xl w-full max-w-md max-h-[90vh] overflow-y-auto p-5 space-y-4">
        <div class="flex items-center justify-between">
            <h3 id="actionModalTitle" class="text-base font-bold text-cv-dark">Acción</h3>
            <button type="button" id="btnCloseActionModal" class="p-1.5 rounded-lg text-cv-dark/60 hover:bg-cv-cream cursor-pointer">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M6 18 18 6M6 6l12 12"/>
                </svg>
            </button>
        </div>
        <div id="actionModalBody" class="space-y-3 text-sm"></div>
    </div>
</div>

<script>
    const actionModal = document.getElementById('actionModal');
    const actionModalTitle = document.getElementById('actionModalTitle');
    const actionModalBody = document.getElementById('actionModalBody');

    function closeActionModal() {
        actionModal.classList.add('hidden');
        actionModal.classList.remove('flex');
    }

    document.getElementById('btnCloseActionModal').addEventListener('click', closeActionModal);
</script>
