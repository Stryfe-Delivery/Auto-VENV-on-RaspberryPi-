

# --- Auto-activate Python venv when entering a directory ---
function cd() {
    builtin cd "$@" || return
    if [ -f "venv/bin/activate" ]; then
        # deactivate previous venv if active
        if [ -n "$VIRTUAL_ENV" ]; then
            deactivate
        fi
        source venv/bin/activate
        echo "(auto) activated virtual environment in $(pwd)"
    elif [ -n "$VIRTUAL_ENV" ]; then
        deactivate
        echo "(auto) deactivated virtual environment"
    fi
}
# Auto-activate venv if opening terminal directly inside a project
if [ -f "venv/bin/activate" ] && [ -z "$VIRTUAL_ENV" ]; then
    source venv/bin/activate
    echo "(auto) activated virtual environment in $(pwd)"
fi

# --- End auto-activate snippet ---
