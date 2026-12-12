/*
 * SERVICE WORKER DE KROCIA
 * Va en la raíz de la aplicación (junto a manifest.json y offline.html), así controla todo el sitio.
 * Todas las rutas se calculan a partir del alcance del propio service worker, por eso funciona igual con
 * http://localhost:8080/Frutas_Verduras-Proyect/ (desarrollo) que con https://tu-app.onrender.com/ (Render).
 *
 * QUÉ HACE
 *  1. Al instalarse guarda el "esqueleto" mínimo: la página sin conexión, el manifest y los íconos principales.
 *  2. Catálogo (/catalogo) y detalle (/producto?id=): red primero. Si el servidor tarda más de 4 s (Render dormido) o no hay
 *     internet, muestra la última copia guardada.
 *  3. Imágenes y recursos de views/assets, y las librerías externas de la tienda (Tailwind, Montserrat y fotos):
 *     se sirven de la copia guardada y se actualizan en segundo plano.
 *  4. Todo lo demás (login, registro, carrito, administración, formularios, servlets): solo red.
 *     Si una página no carga por falta de conexión, se muestra offline.html.
 *
 * NUNCA se guarda: administración, sesión, pedidos ni respuestas a POST. Los pedidos siempre pasan por el servidor.
 */
'use strict';

// Cambia este número cada vez que modifiques este archivo o quieras forzar que se renueven las copias guardadas.
const VERSION = 'v3';

const CACHE_BASE = 'krocia-base-' + VERSION;
const CACHE_PAGINAS = 'krocia-paginas-' + VERSION;
const CACHE_RECURSOS = 'krocia-recursos-' + VERSION;
const CACHE_EXTERNOS = 'krocia-externos-' + VERSION;
const CACHES_ACTUALES = [CACHE_BASE, CACHE_PAGINAS, CACHE_RECURSOS, CACHE_EXTERNOS];

// Raíz de la aplicación (termina en "/") y su ruta, p. ej. "/Frutas_Verduras-Proyect/" o "/".
const BASE = self.registration.scope;
const BASE_RUTA = new URL(BASE).pathname;
const aUrl = function (ruta) { return new URL(ruta, BASE).href; };

const OFFLINE = aUrl('offline.html');
const IMG = 'views/assets/img/Krocia-marca/';

// Lo mínimo para que la tienda abra sin conexión. Si offline.html falla, la instalación se cancela;
// el resto es opcional.
const BASE_OBLIGATORIA = [OFFLINE];
const BASE_OPCIONAL = [
    'manifest.json',
    IMG + '04-pwa/icon-192.png',
    IMG + '01-logo-web/krocia-cabecera-40px.png',
    IMG + '01-logo-web/krocia-cabecera-80px.png',
    IMG + '05-iconos-sistema/favicon-32.png'
].map(aUrl);

// Páginas públicas cuya última copia puede mostrarse sin conexión (ruta relativa a la raíz de la app).
function esPaginaGuardable(ruta) {
    return ruta === '' ||
        ruta === 'catalogo' ||                              // /catalogo y /catalogo?categoria=...&q=...
        ruta === 'producto';                                // /producto?id=...  (detalle)
}

// Rutas que jamás se guardan ni se sirven de copia: sesión, administración y servlets.
const SOLO_RED = [
    'views/privete/', 'views/private/',
    'resources/', 'api/', 'admin/',
    'login', 'logout', 'salir', 'registro', 'carrito', 'pedido', 'resena', 'comprobante', 'chatbot', 'chat/'
];

// Servidores externos que usa la tienda y cuyas respuestas se pueden guardar.
const HOSTS_EXTERNOS = [
    'cdn.jsdelivr.net',          // Tailwind CSS (navegador)
    'fonts.googleapis.com',      // Montserrat (CSS)
    'fonts.gstatic.com',         // Montserrat (archivos de fuente)
    'images.unsplash.com'        // fotos de ejemplo de los productos
];

const ESPERA_RED_MS = 4000;      // tiempo máximo de espera antes de mostrar la copia guardada
const MAX_PAGINAS = 30;
const MAX_RECURSOS = 120;
const MAX_EXTERNOS = 100;

// ---------------------------------------------------------------------------------------------
// INSTALACIÓN Y ACTIVACIÓN
// ---------------------------------------------------------------------------------------------
self.addEventListener('install', function (evento) {
    evento.waitUntil((async function () {
        const cache = await caches.open(CACHE_BASE);
        await cache.addAll(BASE_OBLIGATORIA);
        await Promise.allSettled(BASE_OPCIONAL.map(function (u) { return cache.add(u); }));
        await self.skipWaiting();
    })());
});

self.addEventListener('activate', function (evento) {
    evento.waitUntil((async function () {
        const nombres = await caches.keys();
        await Promise.all(nombres
            .filter(function (n) { return n.indexOf('krocia-') === 0 && CACHES_ACTUALES.indexOf(n) === -1; })
            .map(function (n) { return caches.delete(n); }));
        await self.clients.claim();
    })());
});

// Mensajes desde la página. Ejemplo para cuando exista el cierre de sesión:
//   navigator.serviceWorker.controller.postMessage({ tipo: 'LIMPIAR_PAGINAS' });
self.addEventListener('message', function (evento) {
    const dato = evento.data || {};
    if (dato.tipo === 'LIMPIAR_PAGINAS') {
        evento.waitUntil(caches.delete(CACHE_PAGINAS));
    }
    if (dato.tipo === 'ACTIVAR') {
        self.skipWaiting();
    }
});

// ---------------------------------------------------------------------------------------------
// INTERCEPCIÓN DE PETICIONES
// ---------------------------------------------------------------------------------------------
self.addEventListener('fetch', function (evento) {
    const peticion = evento.request;
    if (peticion.method !== 'GET') return;                      // los POST (pedidos, formularios) van directo al servidor

    const url = new URL(peticion.url);

    if (url.origin === self.location.origin) {
        const ruta = url.pathname.indexOf(BASE_RUTA) === 0 ? url.pathname.slice(BASE_RUTA.length) : null;
        if (ruta === null) return;                              // fuera del alcance de la app

        const esNavegacion = peticion.mode === 'navigate';
        const soloRed = SOLO_RED.some(function (p) { return ruta.indexOf(p) === 0; });

        if (soloRed) {
            if (esNavegacion) evento.respondWith(redOPaginaSinConexion(peticion));
            return;                                             // no navegación: pasa al servidor sin tocarla
        }
        if (esNavegacion) {
            evento.respondWith(esPaginaGuardable(ruta)
                ? redPrimero(evento, peticion, CACHE_PAGINAS, MAX_PAGINAS)
                : redOPaginaSinConexion(peticion));
            return;
        }
        if (ruta.indexOf('views/assets/') === 0 || ruta === 'manifest.json') {
            evento.respondWith(copiaYActualiza(evento, peticion, CACHE_RECURSOS, MAX_RECURSOS));
        }
        return;
    }

    if (HOSTS_EXTERNOS.indexOf(url.hostname) !== -1) {
        evento.respondWith(copiaYActualiza(evento, peticion, CACHE_EXTERNOS, MAX_EXTERNOS));
    }
});

// ---------------------------------------------------------------------------------------------
// ESTRATEGIAS
// ---------------------------------------------------------------------------------------------

// ¿Se puede guardar esta respuesta? Nunca las redirecciones (el navegador las rechaza al servir una página)
// ni los errores. Las respuestas "opacas" (CDN sin CORS) sí, porque son las del <script> y <img> externos.
function esGuardable(respuesta) {
    return respuesta && !respuesta.redirected && (respuesta.ok || respuesta.type === 'opaque');
}

async function recortar(nombreCache, maximo) {
    const cache = await caches.open(nombreCache);
    const claves = await cache.keys();
    for (let i = 0; i < claves.length - maximo; i++) {
        await cache.delete(claves[i]);
    }
}

async function guardar(peticion, respuesta, nombreCache, maximo) {
    if (!esGuardable(respuesta)) return;
    const cache = await caches.open(nombreCache);
    await cache.put(peticion, respuesta);
    await recortar(nombreCache, maximo);
}

// Páginas: red primero con límite de espera; si falla o tarda, la última copia; si no hay, offline.html.
async function redPrimero(evento, peticion, nombreCache, maximo) {
    const enRed = fetch(peticion);
    const copiaDeRed = enRed.then(function (respuesta) {
        // clone() antes de entregar la respuesta a la página
        evento.waitUntil(guardar(peticion, respuesta.clone(), nombreCache, maximo).catch(function () {}));
        return respuesta;
    });

    const espera = new Promise(function (resolver) {
        setTimeout(function () { resolver(null); }, ESPERA_RED_MS);
    });

    try {
        const respuesta = await Promise.race([copiaDeRed, espera]);
        if (respuesta) return respuesta;

        // La red tardó demasiado: se muestra la copia (si existe) y la descarga sigue en segundo plano.
        const cache = await caches.open(nombreCache);
        const copia = await cache.match(peticion);
        if (copia) {
            evento.waitUntil(copiaDeRed.catch(function () {}));
            return copia;
        }
        return await copiaDeRed;                                // sin copia: se espera al servidor
    } catch (error) {
        const cache = await caches.open(nombreCache);
        const copia = await cache.match(peticion);
        if (copia) return copia;
        const sinConexion = await caches.match(OFFLINE);
        return sinConexion || Response.error();
    }
}

// Solo red; si falla, muestra offline.html.
async function redOPaginaSinConexion(peticion) {
    try {
        return await fetch(peticion);
    } catch (error) {
        const sinConexion = await caches.match(OFFLINE);
        return sinConexion || Response.error();
    }
}

// Recursos: se entrega la copia al instante (si existe) y se renueva en segundo plano.
async function copiaYActualiza(evento, peticion, nombreCache, maximo) {
    const cache = await caches.open(nombreCache);
    const copia = await cache.match(peticion);

    const actualizar = fetch(peticion).then(function (respuesta) {
        evento.waitUntil(guardar(peticion, respuesta.clone(), nombreCache, maximo).catch(function () {}));
        return respuesta;
    });

    if (copia) {
        evento.waitUntil(actualizar.catch(function () {}));
        return copia;
    }
    try {
        return await actualizar;
    } catch (error) {
        return Response.error();
    }
}
