#!/bin/bash

list_oldfiles() {
    # Read oldfiles from Neovim
    mapfile -t oldfiles < <(
        nvim -u NONE --headless +'lua io.write(table.concat(vim.v.oldfiles, "\n") .. "\n")' +qa
    )

    # Filter valid files
    valid_files=()
    for file in "${oldfiles[@]}"; do
        [[ -f "$file" ]] && valid_files+=("$file")
    done

    # FZF multi-selection
    mapfile -t files < <(
        printf "%s\n" "${valid_files[@]}" |
        grep -v '\[.*' |
        fzf --multi \
            --preview 'bat -n --color=always --line-range=:500 {} 2>/dev/null || echo "Cannot preview"' \
            --height=70% --layout=default
    )

    if [[ ${#files[@]} -gt 0 ]]; then
        local session="nvim_oldfiles_$(date +%s)"

        if [[ -n "$TMUX" ]]; then
            # Already in tmux → create new window
            tmux new-window -n "nvim_oldfiles" -d
            # First file in first pane
            tmux send-keys -t "$session" "nvim '${files[0]}'" C-m
            # Remaining files in new panes
            for ((i=1; i<${#files[@]}; i++)); do
                tmux split-window -t "$session" -v "nvim '${files[i]}'"
                tmux select-layout -t "$session" tiled >/dev/null
            done
            tmux select-window -t "$session"
        else
            # Not in tmux → start a new session in st
            st -e tmux new-session -s "$session" -d "nvim '${files[0]}'"
            for ((i=1; i<${#files[@]}; i++)); do
                tmux split-window -t "$session" -v "nvim '${files[i]}'"
                tmux select-layout -t "$session" tiled >/dev/null
            done
            tmux attach-session -t "$session"
        fi
    fi
}

list_oldfiles "$@"


# #!/bin/bash
#
# # Script to output list recent files and open in st using fzf
# # set to an alias nlof in .zshrc
#
# list_oldfiles() {
#     # Get the oldfiles list from Neovim
#     local oldfiles=($(nvim -u NONE --headless +'lua io.write(table.concat(vim.v.oldfiles, "\n") .. "\n")' +qa))
#     # Filter invalid paths or files not found
#     local valid_files=()
#     for file in "${oldfiles[@]}"; do
#         if [[ -f "$file" ]]; then
#             valid_files+=("$file")
#         fi
#     done
#     # Use fzf to select from valid files
#     local files=($(printf "%s\n" "${valid_files[@]}" | \
#         grep -v '\[.*' | \
#         fzf --multi \
#         --preview 'bat -n --color=always --line-range=:500 {} 2>/dev/null || echo "Error previewing file"' \
#         --height=70% \
#         --layout=default))
#
#   # Open selected files in Neovim
#   [[ ${#files[@]} -gt 0 ]] && nvim "${files[@]}"
# }
#
# # Call the function
# list_oldfiles "$@"
