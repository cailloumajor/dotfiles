function ssh-tmux {
    local remote_host=${1:?remote host is required}
    local session_name=${2:?session name is required}

    ssh -t -- "$remote_host" "tmux -u new-session -A -s ${(qq)session_name} \; set -g status off"
}
