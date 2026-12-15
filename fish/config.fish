fish_add_path -g "$HOME/.local/share/pnpm/bin"
fish_add_path -g "$HOME/.local/bin"
fish_add_path -g "$HOME/.cargo/bin"
eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv fish)"
if status is-interactive
end
