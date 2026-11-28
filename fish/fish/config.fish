# TODO: Add more fzf keybinds, change it so that it can also display images and maybe make the changes all new fish changes its own plugin / fork another one
# TODO: Also maybe add git keybind shortcuts https://github.com/joseluisq/gitnow

# Set Environmental Variables

set -gx TMPDIR /tmp
set -gx XDG_CONFIG_HOME $HOME/.config
set -gx XDG_CACHE_HOME $HOME/.cache
set -gx XDG_DATA_HOME $HOME/.local/share
set -gx XDG_STATE_HOME $HOME/.local/state

set -gx TERMINAL kitty
set -gx BROWSER floorp

if status is-interactive
    # Commands to run in interactive sessions can go here

    # --- starship ---
    starship init fish | source
    function starship_transient_prompt_func
        starship module character
    end
    enable_transience
end

# Created by `pipx` on 2025-08-02 21:14:22
set PATH $PATH /home/evilssouls/.local/bin

set PATH $PATH /home/evilssouls/.config/emacs/bin/

function fish_user_key_bindings
    bind --mode insert alt-v fish_clipboard_paste
    bind --mode normal alt-v fish_clipboard_paste
    bind --mode visual alt-c fish_clipboard_copy
end

# --- fzf and fzf fish plugins ---
set -gx FZF_DEFAULT_COMMAND 'fd --max-depth 12 --strip-cwd-prefix --hidden --follow --exclude .git'
set fzf_diff_highlighter delta --paging=never --width=20
set fzf_preview_dir_cmd eza --all
set fzf_fd_opts --hidden --follow --max-depth 12 --exclude .git

# --- eza ---
alias ls='eza --hyperlink --group-directories-first' # Alias the ls command to instead use eza
set -gx EZA_ICONS_AUTO

# --- nvim ---
set -gx EDITOR nvim # Set default editor to Neovim
set -gx OBSIDIAN_REST_API_KEY 04142d36d995d004c666b4f621c8f69ca1bb15c653f60de04ed36bc47f11dcba

# --- bat and bat-extras ---
batman --export-env | source
set -gx BATDIFF_USE_DELTA true
bat --completion fish | source

# --- thefuck ---
set -x THEFUCK_OVERRIDDEN_ALIASES ls

# --- zoxide ---
zoxide init --cmd cd fish | source

# --- gtrash ---
gtrash completion fish | source

# --- ov pager ---
set -gx PAGER ov
set -gx BAT_PAGER "ov -F -H3"
ov --completion fish >~/.config/fish/completions/ov.fish

# Make zathura not use hardware acceleration, as that for some reason slows it
# down
# alias zathura="GSK_RENDERER=cairo /usr/bin/zathura"
