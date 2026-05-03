 if [ -z "$TMUX" ]; then
    tmux new-session -d -s home -n main

    # Divide horizontal: topo (neofetch) e base
    tmux split-window -v -p 75
    # Vai pra parte de baixo
    tmux select-pane -t 0.1

    # Divide em 3 colunas iguais
    tmux split-window -h -p 66
    tmux split-window -h -p 45

    # Ajusta layout automaticamente (isso é o segredo)
    tmux select-layout main-horizontal
   # tmmux resize-pane -t 0 -y 0
    # --- COMANDOS EM CADA PANE ---

    # Pane superior (neofetch)
    tmux send-keys -t 0.0 "sleep 0.5s; printf ' \n \n \n \n \n '; clear;  fastfetch; sleep infinity" C-m

    # Pane inferior esquerda
    tmux send-keys -t 0.1 "python test.py" C-m

    # Pane inferior meio
    tmux send-keys -t 0.2 "sleep 0.5s; clear && cd ~ && ls" C-m

    # Pane inferior direita
    tmux send-keys -t 0.3 "htop" C-m

    # Anexa sessão
    tmux attach -t home
fi
