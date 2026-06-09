#!/usr/bin/env bash
# ═══════════════════════════════════════════════════════════
# launch.sh — Recarga Waybar sin cerrar la sesión
# Uso: ./launch.sh  (o asigna un keybind en hyprland.conf)
# ═══════════════════════════════════════════════════════════
pkill -x waybar
sleep 0.3

waybar -c ~/.config/waybar/config.jsonc       -s ~/.config/waybar/style.css &
