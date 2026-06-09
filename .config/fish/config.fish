source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
# potentially disabling fastfetch
function fish_greeting
    # nulo para que no ejecute ff al inicio
    echo ""
    fastfetch
end

function fish_prompt
    set_color f2150c #usuario
    echo -n $USER

    set_color normal #separador visual
    echo -n " "

    # directorio
    set_color 47deb2
    echo -n (prompt_pwd)

    # Espacio y el símbolo de Lambda 
    set_color 47deb2
    echo -n " λ "

    # Devolvemos el color a la normalidad para el texto que tú escribas
    set_color normal
end

zoxide init fish | source
zoxide init fish | source
