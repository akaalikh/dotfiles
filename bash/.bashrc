#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias usup='nmcli connection up protonUS-22'
alias usdown='nmcli connection down protonUS-22'
alias off='shutdown now'
alias niris='niri --session'
alias cdg='cd /home/ali/ground'
alias cdw='cd /home/ali/workbench'
alias cdl='cd /home/ali/library'
alias ls='ls --color=auto --group-directories-first'
alias ll='ls -lha --color=auto --group-directories-first'
alias grep='grep --color=auto'
alias ff='fastfetch'
alias lll='ls -lha --color=auto --group-directories-first | less'
alias glow='glow -w 0 -p'
PS1='[\u@\h \W]\$ '

