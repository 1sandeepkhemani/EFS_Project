document.addEventListener("DOMContentLoaded", function () {
    // Prevent browser back navigation
    history.pushState(null, "", location.href);
    window.onpopstate = function () {
        history.pushState(null, "", location.href);
        // Reload only if not already reloaded in this session
        if (!sessionStorage.getItem('pageReloaded')) {
            sessionStorage.setItem('pageReloaded', 'true');
            location.reload();
        }
    };

    // Reload once on initial load (not due to back navigation)
    if (!sessionStorage.getItem('pageReloaded')) {
        sessionStorage.setItem('pageReloaded', 'true');
        location.reload();
    }
});
