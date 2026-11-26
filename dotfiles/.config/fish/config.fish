# PATH additions
fish_add_path /opt/homebrew/bin/
fish_add_path /opt/homebrew/sbin
fish_add_path "$HOME/.local/bin"
fish_add_path "$HOME/build/cross/bin"
fish_add_path "$HOME/build/roc/target/release"
fish_add_path "$HOME/go/bin"
fish_add_path /opt/devkitpro/devkitPPC/bin
fish_add_path /opt/homebrew/opt/bazel@7/bin
fish_add_path /Users/alex/.opencode/bin

# More environment variables
export DEVKITPRO=/opt/devkitpro
export DEVKITARM=/opt/devkitpro/devkitARM
export DEVKITPPC=/opt/devkitpro/devkitPPC
export FZF_DEFAULT_OPTS="--layout=reverse"
export HELIX_RUNTIME=~/build/helix/runtime
export GHIDRA_INSTALL_DIR=$HOME/build/ghidra_12.0.1_PUBLIC
export JAVA_HOME=/opt/homebrew/opt/openjdk@21
export EDITOR=nvim

# Aliases
alias cmd='cmd.exe /C'
alias prm='gh pr create --web'
alias pro='gh pr open --web'
alias m='make -j$(nproc)'
alias t='test -z "$TMUX" && tmux new-session -A -s main'
alias lg=lazygit
alias lzd=lazydocker
alias tailscale="/Applications/Tailscale.app/Contents/MacOS/Tailscale"
alias vim="$EDITOR"
alias svim="sudo -E $EDITOR"
alias ssh='ghostty +ssh --'

# Source secrets
test -f ~/.secrets.sh && source ~/.secrets.sh

# Auto LS on directory change
function __autols_hook --description "Auto ls" --on-event fish_prompt
    if test "$__autols_last" != (pwd) -a "$__autols_last" != ""
        ls
    end
    set -g __autols_last (pwd)
end

# Configure fzf (sorry, I don't like fish's Ctrl+R)
fzf --fish | source

# Install Starship
starship init fish | source

# Configure zoxide
zoxide init fish --cmd j | source
