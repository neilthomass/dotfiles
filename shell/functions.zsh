# ─────────────────────────────────────────────────────────────
#  Custom shell commands  (sourced from .zshrc)
# ─────────────────────────────────────────────────────────────

# `cl` — remove the Claude Code managed-settings file (if present) so local
#        settings win, then launch Claude with permission prompts disabled.
alias cl='[ -f "$HOME/Library/Application\ Support/ClaudeCode/managed-settings.json" ] && sudo rm "$HOME/Library/Application\ Support/ClaudeCode/managed-settings.json" && echo "exists" || echo "hey man" ; claude --dangerously-skip-permissions'

# `zed` — launch the Zed editor CLI.
alias zed='/Applications/Zed.app/Contents/MacOS/cli'

# `gpush` — stage everything, commit with message "changes", then push.
alias gpush='git add -A && git commit -m "changes" && git push'

# `nil` — reset a terminal stuck in mouse-tracking mode (e.g. after an SSH
#         drop) by disabling the X10/button/any-motion/SGR mouse-report modes.
alias nil="printf '\e[?1000l\e[?1002l\e[?1003l\e[?1006l'"

# `gcr <branch>` — git checkout remote: fetch a remote branch into a local
#                  branch of the same name and check it out.
gcr() {
    git fetch origin "$1:$1"
    git checkout "$1"
}

# `run <file.cpp> [args...]` — compile a single C++ file as C++23, run the
#                              resulting binary, then clean up the artifacts.
#
# Use the configured `g++` first. On this Mac it is the compatibility wrapper;
# on Linux (Coder devbox) it is normally GCC. Keep versioned fallbacks.
run() {
    local out="${1%.cpp}" exe cxx
    for cxx in g++ g++-16 g++-15 g++-14; do
        command -v "$cxx" >/dev/null 2>&1 && break
    done
    exe="$out"
    [[ "$exe" == */* ]] || exe="./$exe"
    "$cxx" -std=c++23 "$1" -o "$out" && "$exe" "${@:2}"
    local rc=$?
    rm -f "$out" a.out
    return $rc
}
