set -U fish_greeting

if status is-interactive
    set -U fish_key_bindings fish_vi_key_bindings
end


# Added by Antigravity CLI installer
set -gx PATH "/home/long/.local/bin" $PATH
