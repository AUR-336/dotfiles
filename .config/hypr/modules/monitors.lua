------------------
---- MONITORS ----
------------------

-- Monitor Principal (Izquierda, alta tasa de refresco para fluidez en código y gaming)
hl.monitor({
    output   = "DP-3",
    mode     = "1920x1080@144",
    position = "0x0",
    scale    = "1",
})

-- Monitor Secundario (Derecha, terminales secundarias, monitoreo, documentación)
hl.monitor({
    output   = "HDMI-A-1",
    mode     = "1366x768@60",
    position = "1920x0",
    scale    = "1",
})

---------------------
---- WORKSPACES ----
---------------------

-- MONITOR PRINCIPAL (DP-3): Workspaces 1 al 5
-- Definimos el '1' como el espacio por defecto para evitar conflictos en el arranque
hl.workspace_rule ({ workspace = "1", monitor = "DP-3", persistent = true, default = true })
hl.workspace_rule ({ workspace = "2", monitor = "DP-3", persistent = true, layout = "dwindle" })
hl.workspace_rule ({ workspace = "3", monitor = "DP-3", persistent = true, layout = "dwindle" })
hl.workspace_rule ({ workspace = "4", monitor = "DP-3", persistent = true, layout = "dwindle" })
hl.workspace_rule ({ workspace = "5", monitor = "DP-3", persistent = true, layout = "dwindle" })

-- MONITOR SECUNDARIO (HDMI-A-1): Workspaces 6 al 10
-- Definimos el '6' como el espacio por defecto para este monitor
hl.workspace_rule ({ workspace = "6",  monitor = "HDMI-A-1", persistent = true, default = true, layout = "master" })
hl.workspace_rule ({ workspace = "7",  monitor = "HDMI-A-1", persistent = true, layout = "master" })
hl.workspace_rule ({ workspace = "8",  monitor = "HDMI-A-1", persistent = true, layout = "master" })
hl.workspace_rule ({ workspace = "9",  monitor = "HDMI-A-1", persistent = true, layout = "master" })
hl.workspace_rule ({ workspace = "10", monitor = "HDMI-A-1", persistent = true, layout = "master" })
