-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- Apartado de Variables de Entorno para Intel Xeon + RX 580

-- Forzar el backend de Wayland en aplicaciones comunes
hl.env ("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env ("XDG_SESSION_TYPE", "wayland")
hl.env ("XDG_SESSION_DESKTOP", "Hyprland")

-- Toolkit Backend: Forzar Wayland en GTK y Qt
hl.env ("GDK_BACKEND", "wayland,x11,*")
hl.env ("QT_QPA_PLATFORM", "wayland;xcb")
hl.env ("QT_QPA_PLATFORMTHEME", "qt6ct") 
hl.env ("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env ("QT_AUTO_SCREEN_SCALE_FACTOR", "1")

-- Hardware Acceleration (RX 580 y Mesa Drivers)
hl.env ("GBM_BACKEND", "drm")
hl.env ("WLR_NO_HARDWARE_CURSORS", "1") -- Evita que el cursor desaparezca

-- Mozilla y Electron (Para que Codium y navegadores vayan a FPS nativos en Wayland)
hl.env ("MOZ_ENABLE_WAYLAND", "1")
hl.env ("ELECTRON_OZONE_PLATFORM_HINT", "auto")

-- CORRECCIÓN: Eliminamos la variable GTK_THEME intrusiva para evitar conflictos en Waypaper
-- Dejamos únicamente el backend de configuraciones limpio
hl.env("GSETTINGS_BACKEND", "file")