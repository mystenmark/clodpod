# Ensure current directory is readable
[[ -r "$PWD" ]] || cd "$HOME"

# Tart mounts at "/Volumes/My Shared Files/<name>/" which has spaces that
# break C/C++ configure scripts. Redirect cargo build artifacts to a
# space-free VM-local path, namespaced by project.
export CARGO_TARGET_DIR="$HOME/target/${PROJECT:-default}"

# Load user configuration
[[ -f "$HOME/user/.zshenv" ]] && source "$HOME/user/.zshenv"
