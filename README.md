# My personal dotfiles.

Start by making sure the appropriate directories exist:

    mkdir -p ~/.config/{bat/themes,environment.d,eza,fish/{completions,conf.d,functions,themes},ghostty,helix/themes,kitty,lazygit,micro/colorschemes,mpv/{scripts,script-opts},nvim/{lua/plugins,after/ftplugin},tig,tmux/config,xplr/plugins,yazi}
    mkdir -p ~/.local/{bin,share/mc/skins,etc}
    mkdir -p ~/.vim/pack/vendor/start
    mkdir -p ~/.zsh

Install them with GNU stow:

    stow -t ~ cfg

I use a GNOME desktop on Fedora. The terminal is a Catppuccin Macchiato Ghostty (which has OOTB support for NERD
symbols) with fish, tide, mpv, yazi, fnm, etc.

## FISH

    fish_config theme save catppuccin-macchiato --color-theme dark

My "fisher list":

    jorgebucaran/fisher
    jorgebucaran/autopair.fish
    plttn/tide@v7
    jocelynthode/catppuccin-tide

Note that the Tide prompt is a [maintained fork](https://github.com/plttn/tide).

## Git and SSH

The options for these aren't really stowable. But here are my notes to copy-and-paste.

Meld is my difftool and mergetool. Set it as your mergetool, and the difftool will be set up.

For my credential helper, I use libsecret on Linux (and keychain when I used OS X). This works on Fedora (and note that
the credential helper is an executable):

    sudo dnf install git-credential-libsecret
    git config --global credential.helper /usr/libexec/git-core/git-credential-libsecret
    git config --global merge.tool nvimdiff

## "Plugin Manager" Explanation

There are a lot of "plugin managers" that just clone stuff from git. Here's my system, which uses git submodules and
[Stow](https://www.gnu.org/software/stow/). Let's say I want to use zsh-autosuggestions.

I would do the following:

    git submodule add git@github.com:zsh-users/zsh-autosuggestions.git subrepos/zsh-autosuggestions
    mkdir -p cfg/.zsh
    cd cfg/.zsh
    ln -s ../../subrepos/zsh-autosuggestions

The next time I stow the cfg directory, the symbolic link to the zsh-autosuggestions repo gets installed to
~/.zsh/zsh-autosuggestions, where I want it.

## Links (for reference)

### CachyOS

- https://github.com/CachyOS/cachyos-fish-config
- https://github.com/CachyOS/cachyos-zsh-config

### Garuda

- https://gitlab.com/moiseslodeiro/garuda-zsh-config
- https://gitlab.com/garuda-linux/pkgbuilds/-/tree/main/garuda-fish-config?ref_type=heads

### Ultramarine

- https://github.com/Ultramarine-Linux/packages/tree/um42/ultramarine/shell-config

### GhostBSD

- https://github.com/ghostbsd/ghostbsd-zsh-settings

### Omarchy

- https://github.com/omacom/omarchy

### Kali

- https://gitlab.com/kalilinux/packages/kali-defaults/-/blob/kali/master/etc/skel/.zshrc

### Shell Tooling Setup

- [BASH Code Reviews](https://microsoft.github.io/code-with-engineering-playbook/code-reviews/recipes/bash/)

### ZSH Configs

- [grml](https://grml.org/zsh/)
- [Zsh without the bloat: a minimal .zshrc](https://terminal.ninja/guides/zsh-without-the-bloat/)
- [sensible, minimal .zshrc](https://gist.github.com/scottstanfield/fa1085c225069160225d18b1dc16ee1c)
