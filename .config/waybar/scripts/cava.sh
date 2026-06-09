#!/usr/bin/env bash
# ═══════════════════════════════════════════════════════════
# cava.sh — Puente entre cava y waybar
# Convierte la salida de cava en caracteres para la barra
# ═══════════════════════════════════════════════════════════

# Caracteres de bloque por nivel (de bajo a alto)
# Puedes cambiarlos por barras, puntos, ondas, etc.
BARS=("▁" "▂" "▃" "▄" "▅" "▆" "▇" "█")

# Configuración temporal de cava para waybar
CAVA_CONFIG=$(mktemp /tmp/cava_waybar_XXXXXX.cfg)

cat > "$CAVA_CONFIG" << 'EOF'
[general]
bars = 8
bar_width = 1
bar_spacing = 2px

[output]
method = raw
raw_target = /dev/stdout
data_format = ascii
ascii_max_range = 7
EOF

# Leer cava y formatear salida para waybar
cava -p "$CAVA_CONFIG" | while IFS= read -r line; do
    output=""
    # Leer cada valor separado por punto y coma
    IFS=';' read -ra values <<< "$line"
    for val in "${values[@]}"; do
        # Limpiar caracteres no numéricos
        val=$(echo "$val" | tr -dc '0-9')
        if [[ -n "$val" && "$val" -ge 0 && "$val" -le 7 ]]; then
            output+="${BARS[$val]}"
        fi
    done
    # Emitir la línea si tiene contenido
    if [[ -n "$output" ]]; then
        echo "$output"
    fi
done

# Limpiar archivo temporal al salir
rm -f "$CAVA_CONFIG"
