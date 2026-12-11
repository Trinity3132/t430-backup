#!/bin/bash
# =============================================
# Neovim Launcher: multi-file, multi-pane in tmux
# =============================================
# Usage:
#   nzo             -> Fuzzy search all files in cwd + zoxide paths
#   nzo <pattern>   -> Search files matching pattern
#   nzo -r          -> Open recent Neovim files
# =============================================

_open_in_tmux_nvim_panes() {
    local files=("$@")
    [[ ${#files[@]} -eq 0 ]] && return

    # Use a unique session name
    local session="nvim_$(date +%s)"

    # Start the first file in a new session
    tmux new-session -d -s "$session" "nvim '${files[0]}'"

    # Open remaining files in new panes
    for ((i=1; i<${#files[@]}; i++)); do
        tmux split-window -t "$session" -v "nvim '${files[i]}'"
        tmux select-layout -t "$session" tiled >/dev/null
    done

    # Attach to the session
    tmux attach-session -t "$session"
}

# List Neovim oldfiles
_open_oldfiles() {
    local oldfiles valid_files files
    oldfiles=($(nvim -u NONE --headless +'lua io.write(table.concat(vim.v.oldfiles, "\n") .. "\n")' +qa))

    valid_files=()
    for f in "${oldfiles[@]}"; do
        [[ -f "$f" ]] && valid_files+=("$f")
    done

    files=($(printf "%s\n" "${valid_files[@]}" | \
        grep -v '\[.*' | \
        fzf --multi \
            --preview 'bat -n --color=always --line-range=:500 {} 2>/dev/null || echo "Error previewing file"' \
            --height=70% \
            --layout=default))

    [[ ${#files[@]} -gt 0 ]] && _open_in_tmux_nvim_panes "${files[@]}"
}

# Search files using fd + fzf + zoxide
_search_files() {
    local file lines
    if [[ -z "$1" ]]; then
        # No argument: search all files
        file=$(fd --type f -I -H -E .git -E .git-crypt -E .cache -E .backup | \
            fzf --multi --height=70% --preview='bat -n --color=always --line-range=:500 {}')
        [[ -n "$file" ]] && _open_in_tmux_nvim_panes $file
    else
        # Argument provided
        lines=$(zoxide query -l | xargs -I {} fd --type f -I -H \
            -E .git -E .git-crypt -E .cache -E .backup -E .vscode "$1" {} | fzf --multi --no-sort)
        [[ -n "$lines" ]] && _open_in_tmux_nvim_panes $lines || echo "No matches found." >&2
    fi
}

# Main entry point
if [[ "$1" == "-r" ]]; then
    _open_oldfiles
else
    _search_files "$@"
fi



# #!/bin/bash
# # =============================================
# # Neovim Launcher: always in a new tmux session
# # =============================================
# # Usage:
# #   nzo             -> Fuzzy search all files in cwd + zoxide paths
# #   nzo <pattern>   -> Search files matching pattern
# #   nzo -r          -> Open recent Neovim files
#
# # Function to open file(s) in a new tmux session
# _open_in_tmux_nvim() {
#     local target=("$@")
#     local files
#     files="${target[*]}"
#
#     if ! command -v tmux &>/dev/null; then
#         # Fallback if tmux not installed
#         nvim $files
#         return
#     fi
#
#     # Use a unique session name with timestamp
#     local session="nvim_$(date +%s)"
#
#     # Start new tmux session with nvim
#     tmux new-session -s "$session" "nvim $files"
# }
#
# # List Neovim oldfiles
# _open_oldfiles() {
#     local oldfiles valid_files files
#     oldfiles=($(nvim -u NONE --headless +'lua io.write(table.concat(vim.v.oldfiles, "\n") .. "\n")' +qa))
#
#     # Filter only valid files
#     valid_files=()
#     for f in "${oldfiles[@]}"; do
#         [[ -f "$f" ]] && valid_files+=("$f")
#     done
#
#     files=($(printf "%s\n" "${valid_files[@]}" | \
#         grep -v '\[.*' | \
#         fzf --multi \
#             --preview 'bat -n --color=always --line-range=:500 {} 2>/dev/null || echo "Error previewing file"' \
#             --height=70% \
#             --layout=default))
#
#     [[ ${#files[@]} -gt 0 ]] && _open_in_tmux_nvim "${files[@]}"
# }
#
# # Search files using fd + fzf + zoxide
# _search_files() {
#     local file lines line_count
#     if [[ -z "$1" ]]; then
#         # No argument: search all files
#         file="$(fd --type f -I -H -E .git -E .git-crypt -E .cache -E .backup | \
#             fzf --height=70% --preview='bat -n --color=always --line-range=:500 {}')"
#         [[ -n "$file" ]] && _open_in_tmux_nvim "$file"
#     else
#         # Argument provided: search with pattern
#         lines=$(zoxide query -l | xargs -I {} fd --type f -I -H \
#             -E .git -E .git-crypt -E .cache -E .backup -E .vscode "$1" {} | fzf --no-sort)
#
#         line_count="$(echo "$lines" | wc -l | xargs)"
#
#         if [[ -n "$lines" && "$line_count" -eq 1 ]]; then
#             _open_in_tmux_nvim "$lines"
#         elif [[ -n "$lines" ]]; then
#             file=$(echo "$lines" | fzf --query="$1" --height=70% \
#                 --preview='bat -n --color=always --line-range=:500 {}')
#             [[ -n "$file" ]] && _open_in_tmux_nvim "$file"
#         else
#             echo "No matches found." >&2
#         fi
#     fi
# }
#
# # Main entry point
# if [[ "$1" == "-r" ]]; then
#     _open_oldfiles
# else
#     _search_files "$@"
# fi
#
#
#

# #!/bin/bash
#
# # Script to find every single file and opens in neovim
# # alias set as nzo in .zshrc
# search_with_zoxdie() {
#     if [ -z "$1" ]; then
#         # use fd with fzf to select & open a file when no arg are provided
#         file="$(fd --type f -I -H -E .git -E .git-crypt -E .cache -E .backup | fzf --height=70% --preview='bat -n --color=always --line-range :500 {}')"
#         if [ -n "$file" ]; then
#             nvim "$file"
#         fi
#     else
#         # Handle when an arg is provided
#         lines=$(zoxide query -l | xargs -I {} fd --type f -I -H -E .git -E .git-crypt -E .cache -E .backup -E .vscode "$1" {} | fzf --no-sort) # Initial filter attempt with fzf
#         line_count="$(echo "$lines" | wc -l | xargs)" # Trim any leading spaces
#
#         if [ -n "$lines" ] && [ "$line_count" -eq 1 ]; then
#             # looks for the exact ones and opens it
#             file="$lines"
#             nvim "$file"
#         elif [ -n "$lines" ]; then
#             # If multiple files are found, allow further selection using fzf and bat for preview
#             file=$(echo "$lines" | fzf --query="$1" --height=70% --preview='bat -n --color=always --line-range :500 {}')
#             if [ -n "$file" ]; then
#                 nvim "$file"
#             fi
#         else
#             echo "No matches found." >&2
#         fi
#     fi
# }
#
# search_with_zoxdie "$@"
