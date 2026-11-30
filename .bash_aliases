# To connect use:
# if [ -f ~/.bash_aliases ]; then
#    . ~/.bash_aliases
# fi
export XKB_LANG="us,ua"

alias ls='ls --color=auto'
alias ll="ls -alF"

alias neofetch="neofetch --ascii ~/.config/neofetch/logos/void"
alias cmatrix="cmatrix -C red"
alias wallpaper="~/.local/bin/wm/wallpaper"
alias cbonsai="cbonsai -li"

runbg() {
    nohup "$@" >/dev/null 2>&1 &
    disown
}
