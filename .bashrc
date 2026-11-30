# .bashrc

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

if [ -f ~/.bash_aliases ]; then
   . ~/.bash_aliases
fi

PATH="$PATH:~/.local/bin"

alias ls='ls --color=auto'
PS1='[\u@\h \W]\$ '
[ -f ~/.bash_colors ] && . ~/.bash_colors
