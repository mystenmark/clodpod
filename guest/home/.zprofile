# Ensure current directory is readable
[[ -r "$PWD" ]] || cd "$HOME"

# Add ~/.local/bin for Claude Code
export PATH="$HOME/.local/bin:$PATH"

# Add cargo bin for Rust toolchain
export PATH="$HOME/.cargo/bin:$PATH"

# Load user configuration
[[ -f "$HOME/user/.zprofile" ]] && source "$HOME/user/.zprofile"
