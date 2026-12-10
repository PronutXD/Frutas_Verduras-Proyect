<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%-- AUTH > REGISTRO: solo el formulario de registro y su validación de contraseñas. El marco está en auth.jsp. --%>
<form id="formRegistro" action="${pageContext.request.contextPath}/registro" method="post" class="bg-white rounded-2xl border border-cv-dark/10 p-5 md:p-6 space-y-4">
    <div><h1 class="text-xl font-extrabold">Crea tu cuenta</h1>
        <p class="text-sm text-cv-dark/70">Necesitamos tus datos para contactarte al entregar tu pedido.</p></div>
    <input type="hidden" name="volver" value="${fn:escapeXml(param.volver)}">
    <div><label for="reg_nombre" class="block text-xs font-semibold mb-1">Nombre completo</label>
        <input id="reg_nombre" name="nombre" type="text" required maxlength="100" autocomplete="name" class="w-full px-4 py-3 rounded-xl border border-cv-dark/20 bg-white text-base focus:outline-none focus:ring-2 focus:ring-cv-green"></div>
    <div><label for="reg_correo" class="block text-xs font-semibold mb-1">Correo electrónico</label>
        <input id="reg_correo" name="correo" type="email" required maxlength="150" autocomplete="email" class="w-full px-4 py-3 rounded-xl border border-cv-dark/20 bg-white text-base focus:outline-none focus:ring-2 focus:ring-cv-green"></div>
    <div><label for="reg_telefono" class="block text-xs font-semibold mb-1">Teléfono o WhatsApp</label>
        <input id="reg_telefono" name="telefono" type="tel" required maxlength="20" autocomplete="tel" class="w-full px-4 py-3 rounded-xl border border-cv-dark/20 bg-white text-base focus:outline-none focus:ring-2 focus:ring-cv-green"></div>
    <div><label for="reg_password" class="block text-xs font-semibold mb-1">Contraseña</label>
        <div class="relative">
            <input id="reg_password" name="password" type="password" required minlength="8" maxlength="72" autocomplete="new-password" class="w-full px-4 py-3 rounded-xl border border-cv-dark/20 bg-white text-base focus:outline-none focus:ring-2 focus:ring-cv-green pr-20">
            <button type="button" data-ver="reg_password" class="absolute right-1 top-1/2 -translate-y-1/2 min-h-11 px-3 text-xs font-semibold underline cursor-pointer">Mostrar</button>
        </div></div>
    <p class="-mt-2 text-xs text-cv-dark/70">Mínimo 8 caracteres.</p>
    <div><label for="reg_confirmar" class="block text-xs font-semibold mb-1">Confirmar contraseña</label>
        <div class="relative">
            <input id="reg_confirmar" name="confirmar" type="password" required minlength="8" maxlength="72" autocomplete="new-password" class="w-full px-4 py-3 rounded-xl border border-cv-dark/20 bg-white text-base focus:outline-none focus:ring-2 focus:ring-cv-green pr-20">
            <button type="button" data-ver="reg_confirmar" class="absolute right-1 top-1/2 -translate-y-1/2 min-h-11 px-3 text-xs font-semibold underline cursor-pointer">Mostrar</button>
        </div></div>
    <button type="submit" class="w-full min-h-12 rounded-xl bg-cv-dark hover:bg-cv-green text-white text-sm font-bold cursor-pointer">Crear cuenta</button>
    <p class="text-sm text-center">¿Ya tienes cuenta? <a href="${pageContext.request.contextPath}/views/public/auth.jsp?modo=login&amp;volver=${fn:escapeXml(param.volver)}" class="font-bold underline inline-flex items-center min-h-11">Iniciar sesión</a></p>
</form>

<script>
    document.getElementById('formRegistro').addEventListener('submit', function (e) {
        if (document.getElementById('reg_password').value !== document.getElementById('reg_confirmar').value) {
            e.preventDefault();
            const aviso = document.getElementById('aviso');
            aviso.textContent = 'Las contraseñas no coinciden.';
            aviso.classList.remove('hidden');
            window.scrollTo(0, 0);
        }
    });
</script>
