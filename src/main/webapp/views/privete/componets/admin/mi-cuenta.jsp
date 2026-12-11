<%-- SECCIÓN: MI CUENTA (datos, cambio de contraseña y cerrar sesión). --%>
<section id="sec-cuenta" class="admin-section hidden space-y-5 max-w-xl">
    <h2 class="text-xl md:text-2xl font-bold tracking-tight">Mi cuenta</h2>
    <div class="bg-white rounded-2xl border border-cv-dark/10 p-4 shadow-xs space-y-3">
        <p id="cuentaNombre" class="font-bold"></p>
        <p id="cuentaCorreo" class="text-sm text-cv-dark/70 break-all"></p>
        <p id="cuentaTelefono" class="text-sm text-cv-dark/70"></p>
        <span class="inline-flex px-2.5 py-0.5 rounded-full text-xs font-bold bg-cv-green/15">ADMIN</span>
    </div>
    <form id="formPassword" class="bg-white rounded-2xl border border-cv-dark/10 p-4 shadow-xs space-y-3">
        <h3 class="text-sm font-bold">Cambiar contraseña</h3>
        <div><label for="passActual" class="block text-xs font-semibold mb-1">Contraseña actual</label><input id="passActual" type="password" required autocomplete="current-password" class="w-full px-3 py-2.5 rounded-xl border border-cv-dark/20 text-base md:text-sm bg-white"></div>
<div><label for="passNueva" class="block text-xs font-semibold mb-1">Contraseña nueva</label><input id="passNueva" type="password" required minlength="8" maxlength="72" autocomplete="new-password" class="w-full px-3 py-2.5 rounded-xl border border-cv-dark/20 text-base md:text-sm bg-white"></div>
<button type="submit" class="w-full sm:w-auto px-4 py-2.5 rounded-xl bg-cv-dark hover:bg-cv-green text-white text-sm font-bold cursor-pointer">Guardar contraseña</button>
    </form>
    <button type="button" data-nav="admins" class="md:hidden w-full px-4 py-3 rounded-xl border border-cv-dark/20 bg-white text-sm font-bold cursor-pointer">Gestionar administradores</button>
    <button type="button" id="btnCerrarSesion" class="w-full px-4 py-3 rounded-xl bg-cv-orange/25 text-sm font-bold cursor-pointer">Cerrar sesión</button>
</section>

<script>
    const miCuenta = { id: 1, nombre: 'Administrador de ejemplo', correo: 'admin@ejemplo.com', telefono: '+504 0000-0000' };

    function renderCuenta() {
        document.getElementById('cuentaNombre').textContent = miCuenta.nombre;
        document.getElementById('cuentaCorreo').textContent = miCuenta.correo;
        document.getElementById('cuentaTelefono').textContent = miCuenta.telefono;
    }

    document.getElementById('formPassword').addEventListener('submit', function (e) {
        e.preventDefault();
        e.target.reset();
        showToast('Contraseña actualizada (simulación)');
    });

    document.getElementById('btnCerrarSesion').addEventListener('click', function () {
        showToast('Sesión cerrada (simulación)');
    });
</script>
