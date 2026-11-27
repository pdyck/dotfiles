fish_add_path --global $HOME/.local/bin /opt/homebrew/bin $HOME/bin /usr/local/bin

if status is-interactive
    mise activate fish | source
    fish_vi_key_bindings
    starship init fish | source
else
    mise activate fish --shims | source
end
