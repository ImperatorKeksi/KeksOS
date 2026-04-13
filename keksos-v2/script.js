/* KeksOS Logic - Robust Version */

// Global App Functions
window.toggleLauncher = function() {
    const launcher = document.getElementById('app-launcher');
    if (launcher) {
        launcher.classList.toggle('show');
    }
};

window.launchApp = function(name) {
    console.log(`Launching ${name}...`);
    window.toggleLauncher();
    
    if (name === 'Terminal') {
        const termWin = document.getElementById('terminal-window');
        if (termWin) {
            termWin.style.display = 'flex';
            termWin.style.zIndex = 1001;
        }
    } else if (name === 'Recipes') {
        const recipeWin = document.getElementById('recipe-window');
        if (recipeWin) {
            recipeWin.style.display = 'flex';
            recipeWin.style.zIndex = 1001;
        }
    } else {
        alert(`Baking ${name} app and serving it soon!`);
    }
};

window.closeWindow = function(id) {
    const win = document.getElementById(id);
    if (win) win.style.display = 'none';
};

// Initialization
document.addEventListener('DOMContentLoaded', () => {
    // Clock
    const clock = document.getElementById('clock');
    const dateEl = document.getElementById('date');
    
    function updateClock() {
        const now = new Date();
        if (clock) clock.innerText = now.toLocaleTimeString('de-DE');
        const options = { weekday: 'long', year: 'numeric', month: 'long', day: 'numeric' };
        if (dateEl) dateEl.innerText = now.toLocaleDateString('de-DE', options);
    }
    setInterval(updateClock, 1000);
    updateClock();

    // Notifications (Oven Jokes & system info)
    const notificationContainer = document.getElementById('notification-container');
    
    window.showNotification = function(title, message) {
        if (!notificationContainer) return;
        const notif = document.createElement('div');
        notif.style.background = 'rgba(45, 27, 20, 0.9)';
        notif.style.color = 'var(--text-primary)';
        notif.style.padding = '15px';
        notif.style.borderRadius = '10px';
        notif.style.border = '1px solid var(--accent-color)';
        notif.style.boxShadow = '0 5px 15px rgba(0,0,0,0.5)';
        notif.style.width = '300px';
        notif.style.animation = 'slideIn 0.3s ease-out';
        
        notif.innerHTML = `<strong style="color: var(--accent-color);">${title}</strong><div style="font-size: 0.9em; margin-top: 5px;">${message}</div>`;
        
        notificationContainer.appendChild(notif);
        
        setTimeout(() => {
            notif.style.opacity = '0';
            notif.style.transition = 'opacity 0.5s';
            setTimeout(() => notif.remove(), 500);
        }, 5000);
    };

    const ovenJokes = [
        "Mach den Backofen zu, du ziehst Kaltluft!",
        "Ein Keks ohne Krümel ist wie ein Kernel ohne Panic.",
        "System updaten? Lieber Teig kneten.",
        "127.0.0.1: Home is where the Backofen is.",
        "Achtung: Erhöhte Plätzchendichte in Sektor 7 erkannt.",
        "Linux ist wie Teig – man muss es selbst formen.",
        "Hast du versucht, den Keks aus- und wieder einzuschalten?"
    ];

    setInterval(() => {
        if (Math.random() > 0.4) {
            const joke = ovenJokes[Math.floor(Math.random() * ovenJokes.length)];
            window.showNotification("🥯 Ofen-System", joke);
        }
    }, 20000); // Check every 20 seconds, higher probability to feel alive

    // Recipe Generator
    const recipes = [
        {
            title: "Oma's Schoko-Crossies",
            ingredients: "200g Schokolade, 100g Cornflakes, 1 Prise Liebe",
            temp: "0°C (Kühlschrank!)",
            prep: "Schokolade schmelzen, Cornflakes unterheben, Häufchen formen, abkühlen lassen."
        },
        {
            title: "Kernel-Panic Chocolate Chips",
            ingredients: "250g Mehl, 100g Zucker, 1 Ei, 150g Butter, 100g Schokostückchen",
            temp: "180°C Ober-/Unterhitze",
            prep: "Alles außer Schoko zu einem Teig kneten. Schoko unterheben. 12 Min. backen bis sie debugged sind."
        },
        {
            title: "Root-Rechte Vanillekipferl",
            ingredients: "200g Mehl, 175g Butter, 100g Mandeln, 80g Zucker, 2 Eigelb",
            temp: "175°C",
            prep: "Zu Rollen formen, Kipferl biegen. 10-15 Min. backen. sudo make schmackhaft."
        },
        {
            title: "Open-Source Haferflocken-Cookies",
            ingredients: "150g Haferflocken, 100g Apfelmus, 50g Honig, 1 TL Zimt",
            temp: "170°C",
            prep: "Alles zusammenwerfen (wie beim Kompilieren). Löffelweise aufs Blech legen. 15 Minuten backen."
        }
    ];

    window.generateRecipe = function() {
        const display = document.getElementById('recipe-display');
        if (!display) return;
        const recipe = recipes[Math.floor(Math.random() * recipes.length)];
        
        display.innerHTML = `
            <h3>${recipe.title}</h3>
            <p style="margin-top: 10px;"><strong>Zutaten:</strong> ${recipe.ingredients}</p>
            <p style="margin-top: 5px;"><strong>Ofen-Temperatur:</strong> ${recipe.temp}</p>
            <p style="margin-top: 5px;"><em>Zubereitung:</em> ${recipe.prep}</p>
        `;
    };

    // Delay first joke slightly
    setTimeout(() => {
        window.showNotification("🍪 Willkommen bei KeksOS", "Dein System ist fertig gebacken. Schau dir doch 'Das Kochbuch' an!");
    }, 2000);

    // Initial generated recipe
    window.generateRecipe();

    // Window dragging logic
    const windows = document.querySelectorAll('.window');
    windows.forEach(win => {
        const header = win.querySelector('.window-header');
        if (!header) return;
        
        let isDragging = false;
        let offset = { x: 0, y: 0 };

        header.addEventListener('mousedown', e => {
            isDragging = true;
            offset.x = e.clientX - win.offsetLeft;
            offset.y = e.clientY - win.offsetTop;
            
            document.querySelectorAll('.window').forEach(w => w.style.zIndex = 1000);
            win.style.zIndex = 1001;
        });

        document.addEventListener('mousemove', e => {
            if (!isDragging) return;
            win.style.left = (e.clientX - offset.x) + 'px';
            win.style.top = (e.clientY - offset.y) + 'px';
        });

        document.addEventListener('mouseup', () => {
            isDragging = false;
        });
    });
});
