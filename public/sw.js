const CACHE_NAME = 'shift180-shell-v4';
const APP_SHELL = ['/', '/index.html', '/shift180-logo.png?v=20261130-4', '/shift180-app-icon.svg?v=20261130-4', '/apple-touch-icon.png?v=20261130-4', '/favicon-32.png?v=20261130-4', '/favicon-16.png?v=20261130-4'];

self.addEventListener('install', event => {
  event.waitUntil(caches.open(CACHE_NAME).then(cache => cache.addAll(APP_SHELL)));
  self.skipWaiting();
});

self.addEventListener('activate', event => {
  event.waitUntil(
    caches.keys().then(keys => Promise.all(keys.filter(key => key.startsWith('shift180-shell-') && key !== CACHE_NAME).map(key => caches.delete(key))))
  );
  self.clients.claim();
});

self.addEventListener('fetch', event => {
  const request = event.request;
  if (request.method !== 'GET') return;
  const url = new URL(request.url);
  if (url.origin !== self.location.origin) return;

  // App navigations: prefer the network, fall back to the cached app shell.
  if (request.mode === 'navigate') {
    event.respondWith(fetch(request).then(response => {
      if (response.ok) caches.open(CACHE_NAME).then(cache => cache.put('/index.html', response.clone()));
      return response;
    }).catch(() => caches.match('/index.html')));
    return;
  }

  // Cache built JS/CSS, icons and other same-origin static assets. Never cache
  // API/auth requests; lesson records are stored explicitly in IndexedDB.
  if (url.pathname.startsWith('/rest/') || url.pathname.startsWith('/auth/') || url.pathname.startsWith('/functions/')) return;
  event.respondWith(caches.match(request).then(cached => {
    const network = fetch(request).then(response => {
      if (response.ok && (url.pathname.startsWith('/assets/') || /\.(?:js|css|svg|png|webp|woff2?)$/.test(url.pathname))) {
        caches.open(CACHE_NAME).then(cache => cache.put(request, response.clone()));
      }
      return response;
    });
    return cached || network;
  }));
});
