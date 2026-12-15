(function () {
    const storageKey = 'safetrack-theme';
    const root = document.documentElement;
    let theme = 'light';

    // Helper to read cookie
    function getCookie(name) {
        const match = document.cookie.match(new RegExp('(^|;\\s*)' + name + '=([^;]*)'));
        return match ? decodeURIComponent(match[2]) : null;
    }

    try {
        const savedTheme = window.localStorage.getItem(storageKey) || getCookie(storageKey);
        if (savedTheme === 'light' || savedTheme === 'dark') {
            theme = savedTheme;
        }
    } catch (error) {
        console.warn('SafeTrack could not read the saved appearance preference.', error);
    }

    root.dataset.theme = theme;

    function syncThemeUI() {
        const currentTheme = root.dataset.theme || theme;
        document.querySelectorAll('[data-theme-choice]').forEach((choice) => {
            const selected = choice.dataset.themeChoice === currentTheme;
            choice.classList.toggle('is-selected', selected);
            choice.setAttribute('aria-pressed', String(selected));
        });

        const status = document.querySelector('[data-theme-status]');
        if (status) {
            status.textContent = `${currentTheme === 'dark' ? 'Dark' : 'Light'} mode is active.`;
        }
    }

    function selectTheme(selectedTheme) {
        if (selectedTheme !== 'light' && selectedTheme !== 'dark') {
            return;
        }

        theme = selectedTheme;
        root.dataset.theme = theme;

        try {
            window.localStorage.setItem(storageKey, theme);
            document.cookie = `${storageKey}=${theme};path=/;max-age=31536000;SameSite=Lax`;
        } catch (error) {
            console.warn('SafeTrack could not save the appearance preference.', error);
        }

        syncThemeUI();
    }

    // Event delegation on document: ensures dynamically swapped SPA contents work seamlessly
    document.addEventListener('click', function (event) {
        const choice = event.target.closest('[data-theme-choice]');
        if (!choice) return;
        event.preventDefault();
        const chosenTheme = choice.dataset.themeChoice;
        if (chosenTheme) {
            selectTheme(chosenTheme);
        }
    });

    // Re-sync UI after SPA swaps page content
    document.addEventListener('spa:page-loaded', syncThemeUI);

    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', syncThemeUI, { once: true });
    } else {
        syncThemeUI();
    }

    // Expose globally for programmatic calls
    window.SafeTrackTheme = {
        selectTheme: selectTheme,
        syncThemeUI: syncThemeUI,
        getTheme: function () {
            return root.dataset.theme || theme;
        }
    };
}());
