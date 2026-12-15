var CACHE_NAME = "hilal-doner-pwa-v1.1.0";
var APP_SHELL = [
  "./11hilal-doner-app-v2.html",
  "./manifest.webmanifest",
  "./icons/icon-192.png",
  "./icons/icon-512.png",
  "./hilal-assets/21995.jpg",
  "./hilal-assets/21991.jpg",
  "./hilal-assets/21992.jpg",
  "./hilal-assets/21989.jpg",
  "./hilal-assets/21990.jpg",
  "./hilal-assets/21985.jpg",
  "./hilal-assets/21983.jpg",
  "./hilal-assets/21980.webp",
  "./hilal-assets/21977.jpg",
  "./hilal-assets/21975.jpg",
  "./hilal-assets/21974.jpg",
  "./hilal-assets/21976.jpg"
];

self.addEventListener("install", function(event) {
  event.waitUntil(caches.open(CACHE_NAME).then(function(cache) {
    return cache.addAll(APP_SHELL);
  }));
  self.skipWaiting();
});

self.addEventListener("activate", function(event) {
  event.waitUntil(caches.keys().then(function(keys) {
    return Promise.all(keys.map(function(key) {
      if(key.indexOf("hilal-doner-pwa-")===0 && key!==CACHE_NAME) return caches.delete(key);
    }));
  }).then(function() {
    return self.clients.claim();
  }));
});

self.addEventListener("fetch", function(event) {
  if(event.request.method!=="GET") return;
  var requestUrl=new URL(event.request.url);
  if(requestUrl.origin!==self.location.origin) return;
  event.respondWith(fetch(event.request).then(function(response) {
    if(response.ok) {
      var copy=response.clone();
      event.waitUntil(caches.open(CACHE_NAME).then(function(cache) {
        return cache.put(event.request,copy);
      }));
    }
    return response;
  }).catch(function(error) {
    return caches.match(event.request).then(function(cached) {
      if(cached) return cached;
      if(event.request.mode==="navigate") return caches.match("./11hilal-doner-app-v2.html");
      throw error;
    });
  }));
});
