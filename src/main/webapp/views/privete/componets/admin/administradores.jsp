<%-- SECCIÓN: ADMINISTRADORES (lista y formulario de nuevo administrador). Usa miCuenta, definido en mi-cuenta.jsp. --%>
<section id="sec-admins" class="admin-section hidden space-y-5">
    <h2 class="text-xl md:text-2xl font-bold tracking-tight">Administradores</h2>
    <div class="grid grid-cols-1 lg:grid-cols-2 gap-4 items-start">
        <ul id="listaAdmins" class="space-y-3"></ul>
        <form id="formAdmin" class="bg-white rounded-2xl border border-cv-dark/10 p-4 shadow-xs space-y-3">
            <h3 class="text-sm font-bold">Nuevo administrador</h3>
            <div><label for="admNombre" class="block text-xs font-semibold mb-1">Nombre</label><input id="admNombre" type="text" required maxlength="100" class="w-full px-3 py-2.5 rounded-xl border border-cv-dark/20 text-base md:text-sm bg-white"></div>
<div><label for="admCorreo" class="block text-xs font-semibold mb-1">Correo</label><input id="admCorreo" type="email" required maxlength="150" class="w-full px-3 py-2.5 rounded-xl border border-cv-dark/20 text-base md:text-sm bg-white"></div>
<div><label for="admTelefono" class="block text-xs font-semibold mb-1">Teléfono</label><input id="admTelefono" type="tel" required maxlength="20" class="w-full px-3 py-2.5 rounded-xl border border-cv-dark/20 text-base md:text-sm bg-white"></div>
<div><label for="admPass" class="block text-xs font-semibold mb-1">Contraseña temporal</label><input id="admPass" type="password" required minlength="8" maxlength="72" autocomplete="new-password" class="w-full px-3 py-2.5 rounded-xl border border-cv-dark/20 text-base md:text-sm bg-white"></div>
<button type="submit" class="w-full sm:w-auto px-4 py-2.5 rounded-xl bg-cv-dark hover:bg-cv-green text-white text-sm font-bold cursor-pointer">Crear administrador</button>
        </form>
    </div>
</section>

<script>
    let adminsData = [];

    async function cargarAdmins() {
        adminsData = await api('administradores');
    }

    function renderAdmins() {
        document.getElementById('listaAdmins').innerHTML = adminsData.map(function (a) {
            const accion = a.id === miCuenta.id
                ? '<span class="text-xs font-bold text-cv-dark/60">Tú</span>'
                : '<button type="button" onclick="alternarAdmin(' + a.id + ')" class="px-3 py-2 rounded-xl border border-cv-dark/20 text-xs font-bold cursor-pointer">' + (a.activo ? 'Desactivar' : 'Activar') + '</button>';
            return '<li class="bg-white rounded-2xl border border-cv-dark/10 p-4 flex items-center justify-between gap-3">' +
                '<div class="min-w-0"><p class="text-sm font-bold truncate">' + escapar(a.nombre) + '</p>' +
                '<p class="text-xs text-cv-dark/65 truncate">' + escapar(a.correo) + ' &bull; ' + (a.activo ? 'Activo' : 'Inactivo') + '</p></div>' +
                accion + '</li>';
        }).join('');
    }

    async function alternarAdmin(id) {
        try {
            await api('administradores', { accion: 'alternar', id: id });
            await cargarAdmins();
        } catch (e) {
            showToast(e.message);
            return;
        }
        renderAdmins();
    }

    document.getElementById('formAdmin').addEventListener('submit', async function (e) {
        e.preventDefault();
        const formulario = e.target;
        try {
            await api('administradores', {
                accion: 'crear',
                nombre: document.getElementById('admNombre').value.trim(),
                correo: document.getElementById('admCorreo').value.trim(),
                telefono: document.getElementById('admTelefono').value.trim(),
                password: document.getElementById('admPass').value
            });
            await cargarAdmins();
        } catch (err) {
            showToast(err.message);
            return;
        }
        formulario.reset();
        renderAdmins();
        showToast('Administrador creado');
    });
</script>
