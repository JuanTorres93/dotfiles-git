#     _                     _____
#    | |_   _  __ _ _ __   |_   _|__  _ __ _ __ ___  ___
# _  | | | | |/ _` | '_ \    | |/ _ \| '__| '__/ _ \/ __|
#| |_| | |_| | (_| | | | |   | | (_) | |  | | |  __/\__ \
# \___/ \__,_|\__,_|_| |_|   |_|\___/|_|  |_|  \___||___/
#
#						~/.bashrc


# Make pywal persistent between instances. Import colorscheme from 'wal' asynchronously
#(cat ~/.cache/wal/sequences &)

#Terminal prompt accent
PS1='\[\e[1;35m\][\u@\h \W]\$ \[\e[m\]'

if [ -d "$HOME/.bin" ] ;
	then PATH="$HOME/.bin:$PATH"
fi

# neofetch

# Activate vi mode
# set -o vi

# ----- ALIASES -----
# changing programs
alias ls='exa --color=auto'  
alias ll='exa -lgh --color=auto'  
alias la='exa -la --color=auto'  


# adding flags
#alias ls='ls --color=auto'  
#alias ll='ls -lh --color=auto'  
#alias la='ls -lhA --color=auto'  

alias testGodot="watchexec -c -e gd,tscn -- godot --headless --path . -s res://addons/gdUnit4/bin/GdUnitCmdTool.gd -a res://test --ignoreHeadlessMode -c"

alias diff='diff --color=auto'  
alias ..='cd ..'  
alias lns='ln -srfi'  
alias mv='mv -i'  
alias cp='cp -i'  
alias bim='vim'

alias grep='grep --color=auto'
alias df='df -h'

alias yta="yt-dlp -ic --extract-audio --audio-format mp3 "
alias yt="yt-dlp -ic "

alias silencios="auto-editor --frame-rate 30 --open --smooth 0.2s,0.1s --export kdenlive "

alias op="opencode"


# Useful aliases
#alias gs="git status "
alias d="docker "
alias dc="docker-compose "
alias k="kubectl "
alias update="sudo pacman -Syu && xmonad --recompile && yay -S --needed visual-studio-code-bin"
alias davinciresolve="distrobox-enter -n davincibox -- /usr/bin/run-davinci /opt/resolve/bin/resolve %u"

# alias run_bot="cd ~/hdd/python_projects/trading-bot/ && source venv/bin/activate && cd src/ && python run_bot.py"
alias botcheck="while [ 1 -eq 1 ]; do botdbcli; sleep 60; echo ''; echo ''; done "

#get fastest mirrors in your neighborhood 
alias mirror="sudo reflector -f 30 -l 30 --number 10 --verbose --save /etc/pacman.d/mirrorlist"
alias mirrord="sudo reflector --latest 50 --number 20 --sort delay --save /etc/pacman.d/mirrorlist"
alias mirrors="sudo reflector --latest 50 --number 20 --sort score --save /etc/pacman.d/mirrorlist"
alias mirrora="sudo reflector --latest 50 --number 20 --sort age --save /etc/pacman.d/mirrorlist"

alias heaviestDirs="du -ah | sort -hr | head -n 20"


#Cleanup orphaned packages
alias cleanup='sudo pacman -Rns $(pacman -Qtdq)'

alias listServices='systemctl list-units --type=service'

#Shenanigans
alias tiempo="curl wttr.in"
alias listfonts="fc-list"
