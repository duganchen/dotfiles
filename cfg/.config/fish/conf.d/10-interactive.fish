# This file has stuff I know I'll always want. More host-specific stuff goes elsewhere.
if status is-interactive
    if command -v vivid >/dev/null
        set -x LS_COLORS (vivid generate catppuccin-macchiato)
    end

    if command -v fzf >/dev/null
        fzf --fish | source
    end

    # Use bat for man pages
    set -x MANPAGER "sh -c 'col -bx | bat -l man -p'"
    set -x MANROFFOPT -c

    if command -v nvim >/dev/null
        set -x EDITOR nvim
        set -x VISUAL $EDITOR
    end

    set -x BAT_THEME 'Catppuccin Macchiato'

    # Install fnm and fish_add_path ~/.local/share/fnm
    if command -v fnm
        fnm env --use-on-cd --shell fish | source
    end

    # https://github.com/catppuccin/fzf
    set -x FZF_DEFAULT_OPTS "\
--color=bg+:#363A4F,spinner:#F4DBD6,hl:#ED8796 \
--color=fg:#CAD3F5,header:#ED8796,info:#C6A0F6,pointer:#F4DBD6 \
--color=marker:#B7BDF8,fg+:#CAD3F5,prompt:#C6A0F6,hl+:#ED8796 \
--color=selected-bg:#494D64 \
--color=border:#6E738D,label:#CAD3F5"

    # Needed to get hidden files to show in nvim Mini.Starter's built-in files
    # picker. Which uses ripgrep.
    # Use --no-hidden to turn *off* grepping hidden files.
    set -x RIPGREP_CONFIG_PATH ~/.ripgreprc

    # Just setting LYNX_CFG_PATH didn't seem to work for me?
    set -x LYNX_CFG ~/.local/etc/lynx.cfg
    set -x LYNX_LSS ~/.local/etc/lynx.lss

    fastfetch
end
