(function () {
  'use strict';

  const activeTasks = new Map();
  let overlay = null;

  function hideOverlay() {
    if (overlay) {
      overlay.remove();
      overlay = null;
    }
  }

  function showOverlay(message) {
    if (!document.body || activeTasks.size === 0) return;

    if (!overlay) {
      overlay = document.createElement('div');
      overlay.id = 'global-loading-overlay';
      overlay.setAttribute('role', 'status');
      overlay.setAttribute('aria-live', 'polite');
      overlay.style.cssText =
        'position:fixed;inset:0;background:rgba(0,0,0,.65);backdrop-filter:blur(4px);' +
        'z-index:10001;display:flex;align-items:center;justify-content:center;padding:16px;';
      overlay.innerHTML =
        '<div class="bg-white text-center p-4 shadow" style="width:100%;max-width:360px;border-radius:12px;">' +
        '<style>@keyframes jans-loading-spin{to{transform:rotate(360deg)}}' +
        '.jans-loading-circle{width:56px;height:56px;margin:0 auto 16px;border:5px solid #dbeafe;' +
        'border-top-color:#0d5ba5;border-radius:50%;animation:jans-loading-spin .8s linear infinite}</style>' +
        '<div class="jans-loading-circle" aria-hidden="true"></div>' +
        '<p id="global-loading-message" class="mb-0 fw-semibold text-dark">Memuatkan...</p>' +
        '</div>';
      document.body.appendChild(overlay);
    }

    const text = message || Array.from(activeTasks.values()).find(Boolean) || 'Memuatkan...';
    const messageElement = overlay.querySelector('#global-loading-message');
    if (messageElement) messageElement.textContent = text;
  }

  function syncOverlay(message) {
    if (activeTasks.size === 0) {
      hideOverlay();
      return;
    }

    if (!document.body) {
      document.addEventListener('DOMContentLoaded', function () {
        syncOverlay(message);
      }, { once: true });
      return;
    }

    if (overlay) {
      showOverlay(message);
      return;
    }

    showOverlay(message);
  }

  function begin(key, message) {
    const taskKey = key || 'task-' + Date.now() + '-' + Math.random();
    activeTasks.set(taskKey, message || 'Memuatkan, sila tunggu...');
    syncOverlay(message);
    let finished = false;
    return function end() {
      if (finished) return;
      finished = true;
      activeTasks.delete(taskKey);
      syncOverlay();
    };
  }

  function track(promise, message) {
    const end = begin(undefined, message);
    Promise.resolve(promise).finally(end);
    return promise;
  }

  window.JansLoading = Object.freeze({
    begin,
    end: function (key) {
      if (key && activeTasks.delete(key)) syncOverlay();
    },
    track,
    sync: syncOverlay
  });

})();
