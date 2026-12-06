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
alias ls='ls --color=auto'
alias ll='ls -la'
alias grep='grep --color=auto'
alias ff='fastfetch'
PS1='[\u@\h \W]\$ '


# Added by Antigravity CLI installer
export PATH="/home/ali/.local/bin:$PATH"
export PATH="/home/ali/.local/bin:$PATH"
