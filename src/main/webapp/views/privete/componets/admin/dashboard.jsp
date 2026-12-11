<%-- SECCIÓN: DASHBOARD. Reúne las cifras y las gráficas (carpeta dashboard/). --%>
<section id="sec-resumen" class="admin-section space-y-5">
    <div>
        <h2 class="text-xl md:text-2xl font-bold text-cv-dark tracking-tight">Dashboard</h2>
        <p class="text-xs sm:text-sm text-cv-dark/65">Indicadores financieros y operativos en lempiras (L).</p>
    </div>

    <%@ include file="dashboard/cifras.jsp" %>

    <%@ include file="dashboard/graficas.jsp" %>
</section>
