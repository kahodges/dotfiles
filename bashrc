export ROS_DISTRO=

export FZF_DEFAULT_COMMAND='find . -type f -not -path "*/\.git/*"'

# Clipboard import reminder
# Install xclip & wl-clipboard (X11 & Wayland system clipboards)

# export nvim
alias vi="nvim . && clear"
alias rdis="nvim ${HOME}/.bashrc && clear && source ${HOME}/.bashrc"

# History control
HISTCONTROL=ignoredups:ignorespace
HISTSIZE=100000
HISTFILESIZE=2000000
shopt -s histappend

if [ -f /etc/bash_completion ] && ! shopt -oq posix; then
    . /etc/bash_completion
fi

# fzf shell integration + completion
eval "$(fzf --bash)"

# Tailscale aliases
alias ts="sudo tailscale"
alias tss="ts status"

# default aliases
alias own="sudo chown -R $USER: ."
alias grep='grep --color=auto'
alias igrep='grep -i'
alias biggest="du -h --max-depth=1 | sort -h"
alias symlink_search="find . -maxdepth 1 -type l -ls"
alias j="jobs"
alias follow="tail -f -n +1"
alias rdinstall='rosdep install -y --from-path src --ignore-src'
alias rdcheck='rosdep check --from-paths src --ignore-src'

# git agent setup
alias github='ssh -T git@github.com'

# ls aliases - using eza instead
# alias ls='eza -1'
# alias ll='ls -l'
# alias lsa='ls -a'  # list all
# alias lsA='ls -A'  # list almost-all
# alias lsd='ls -D'  # list only dirs
# alias lsf='ls -f'  # list only files
# alias lst='ls -T -L '  # list tree with # of levels
alias ls='ls -l --color=auto'
alias ll='ls -alhF'
alias la='ls -A'
alias l='ls -CF'

# iproute2 - colours
alias ip='ip --color=auto'

# COLOURS! YAAAY!
export TERM=xterm-256color
# uncomment if using ghostty terminal
# if [ -n "${GHOSTTY_RESOURCES_DIR}" ]; then
#     builtin source "${GHOSTTY_RESOURCES_DIR}/shell-integration/bash/ghostty.bash"
# fi

# Change up a variable number of directories
# E.g:
#   cu   -> cd ../
#   cu 2 -> cd ../../
#   cu 3 -> cd ../../../
function cu {
    local count=$1
    if [ -z "${count}" ]; then
        count=1
    fi
    local path=""
    for i in $(seq 1 ${count}); do
        path="${path}../"
    done
    cd $path
}

# 'Safe' version of __git_ps1 to avoid errors on systems that don't have it
function gitPrompt {
  command -v __git_ps1 > /dev/null && __git_ps1 " [%s]"
}

txtrst='\e[0m'
txtblk='\e[0;30m'
txtred='\e[0;31m'
txtgrn='\e[0;32m'
txtylw='\e[0;33m'
txtblu='\e[0;34m'
txtpur='\e[0;35m'
txtcyn='\e[0;36m'
txtwht='\e[0;37m'

# Red name for root
if [ "${UID}" -eq "0" ]; then 
  nameC="${txtred}" 
fi

# Patent Pending Prompt
ps1=
if [[ $SSH_CONNECTION ]] ; then
    ps1+="${txtcyn}\u@\h:"
fi
ps1="${txtred}\w${txtylw}\$(gitPrompt) ${txtcyn}> ${txtrst}"
export PS1=
export PS1=$ps1

# docker
#export DOCKER_HOST=unix:///run/user/1000/docker.sock

# ---------------------------------------------------------
# ROS
# ---------------------------------------------------------

alias cba='colcon build --symlink-install'
alias cbs='colcon build --symlink-install --packages-select'
alias sws='source ./install/setup.bash'

export _colcon_cd_root=-/ros2_install

function changeRosDistroEnv {
    local FILE="$HOME/.bashrc"
    local NEW_LINE="export ROS_DISTRO="

    cp "$FILE" "${FILE}.backup"

    sed -i -e '1d' "$FILE"
    sed -i -e "1i\\${NEW_LINE}" "$FILE"
}
function getProcessID () {
    local id=$(ps -xf |grep ros2cli |grep -v grep |awk '{print $1}')

    echo $id
}

if [[ "${ROS_DISTRO}" == "d" ]]; then
    export RMW_IMPLEMENTATION=
    ros2 daemon stop
    sudo systemctl stop zenohd

    changeRosDistroEnv

elif [[ ! -z "${ROS_DISTRO}" ]]; then
    source /opt/ros/${ROS_DISTRO}/setup.bash
    # source ~/robot_ws/install/setup.bash
    id=$(getProcessID)

    if [[ ! -z "${id}" ]]; then
        echo "$id" > /dev/null
    else
        export RMW_IMPLEMENTATION=rmw_zenoh_cpp
        sudo systemctl start zenohd
        ros2 daemon start
    fi
fi

source /usr/share/colcon_cd/function/colcon_cd.sh

# Cargo setup
. "$HOME/.cargo/env"

# nvm setup
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
