<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%-- AUTH > LOGIN: solo el formulario de inicio de sesión. El marco (diseño, pestañas, avisos) está en auth.jsp. --%>
<form id="formLogin" action="${pageContext.request.contextPath}/login" method="post" class="bg-white rounded-2xl border border-cv-dark/10 p-5 md:p-6 space-y-4">
    <div><h1 class="text-xl font-extrabold">Bienvenido de vuelta</h1>
        <p class="text-sm text-cv-dark/70">Entra para hacer y revisar tus pedidos.</p></div>
    <input type="hidden" name="volver" value="${fn:escapeXml(param.volver)}">
    <div><label for="login_correo" class="block text-xs font-semibold mb-1">Correo electrónico</label>
        <input id="login_correo" name="correo" type="email" required maxlength="150" autocomplete="email" class="w-full px-4 py-3 rounded-xl border border-cv-dark/20 bg-white text-base focus:outline-none focus:ring-2 focus:ring-cv-green"></div>
    <div><label for="login_password" class="block text-xs font-semibold mb-1">Contraseña</label>
        <div class="relative">
            <input id="login_password" name="password" type="password" required minlength="8" maxlength="72" autocomplete="current-password" class="w-full px-4 py-3 rounded-xl border border-cv-dark/20 bg-white text-base focus:outline-none focus:ring-2 focus:ring-cv-green pr-20">
            <button type="button" data-ver="login_password" class="absolute right-1 top-1/2 -translate-y-1/2 min-h-11 px-3 text-xs font-semibold underline cursor-pointer">Mostrar</button>
        </div></div>
    <button type="submit" class="w-full min-h-12 rounded-xl bg-cv-dark hover:bg-cv-green text-white text-sm font-bold cursor-pointer">Entrar</button>
    <p class="text-sm text-center">¿No tienes cuenta? <a href="${pageContext.request.contextPath}/views/public/auth.jsp?modo=registro&amp;volver=${fn:escapeXml(param.volver)}" class="font-bold underline inline-flex items-center min-h-11">Crear cuenta</a></p>
</form>
