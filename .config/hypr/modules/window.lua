--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Example window rules that are useful
local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- Evitar que los juegos se rompan por el mosaico y forzar tasa de refresco directa
hl.window_rule({
    name = "steam-games-fullscreen",
    match = {
        class = "^(steam_app_.*)$", -- Detecta automáticamente cualquier juego lanzado por Steam
    },
    fullscreen = true,
    immediate = true, -- Desactiva el V-Sync de Hyprland para eliminar el input lag (requiere soporte en tu config general)
})
-- suppressMaximizeRule:set_enabled(false)
hl.window_rule({
    name = "Galeria-flotante",
    match = {
        class = "^([Qq]imgv)$",
    },
    float = true,
})

hl.window_rule({
    name = "Reproductor",
    match = {
        class = "^([Mm]pv)$",
    },
    float = true,
    center = true,
})

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})
-- Kitty conserva bordes CRT
hl.window_rule({
    name  = "kitty-border",
    match = { class = "^kitty$" },
   border_color = "rgb(27df9e) rgb(052d19)",
})

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

-- See https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/ for more
hl.config({
    dwindle = {
        preserve_split = true, -- You probably want this
    },
})

-- See https://wiki.hypr.land/Configuring/Layouts/Master-Layout/ for more
hl.config({
    master = {
        new_status = "master",
    },
})

-- See https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/ for more
hl.config({
    scrolling = {
        fullscreen_on_one_column = true,
    },
})

-- Swaync blur
hl.layer_rule({
    name  = "swaync-blur",
    match = { namespace = "^swaync-(overlay|control-center)$" },
    blur  = true,
    --ignorealpha = 0.5,
})