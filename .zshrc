PS1='%F{green}%n@%m%f:%F{cyan}%~%f § '

source <(fzf --zsh)
alias ls='eza'
alias l='ls'
alias la='ls -a'
alias ll='ls -l'
alias lh='ls -lh'
alias reload="source ~/.zshrc"
alias vim='nvim'

# venv shortcut
alias v='source ./.venv/bin/activate'

export PATH=$HOME/.local/bin:$PATH
export TERM="xterm-256color"

# ── OS-specific ──────────────────────────────────────
if [[ "$(uname)" == "Darwin" ]]; then
    # clipboard
    alias mydate='date +"%Y-%m-%d" | pbcopy'
    alias mytime='date +"%H:%M:%S" | pbcopy'
    alias curr='date +"%Y-%m-%d %H:%M:%S" | pbcopy'

    # config
    alias config='zed ~/.zshrc'

    # paths
    alias mobile='cd ~/Library/Mobile\ Documents/com~apple~CloudDocs'
    alias ob-dir='cd ~/Library/Mobile\ Documents/iCloud~md~obsidian/Documents'

    # obsidian
    alias ob='open -a Obsidian'
    alias logs='open -a Obsidian ~/Library/Mobile\ Documents/iCloud~md~obsidian/Documents/logs-md'

    # web shortcuts (macOS open + Firefox.app)
    alias sam='open /Applications/Firefox.app/ "https://one.walmart.com/content/uswire/en_us/company.html"'
    alias gmail='open /Applications/Firefox.app/ "https://mail.google.com"'
    alias cal='open /Applications/Firefox.app/ "https://calendar.google.com/calendar/u/0/r/week"'
    alias dr='open /Applications/Firefox.app/ "https://drive.google.com/drive/home?dmr=1&ec=wgc-drive-globalnav-goto"'
    alias gsu='open /Applications/Firefox.app/ "https://icollege.gsu.edu/"'
    alias github='open /Applications/Firefox.app/ "https://github.com"'
    alias gem='open /Applications/Firefox.app/ "https://gemini.google.com/app"'
    alias drive='open /Applications/Firefox.app/ "https://drive.google.com/drive/u/0/home"'
    alias pw='open /Applications/Firefox.app/ "https://passwords.google.com/"'
    alias addpw='open /Applications/Firefox.app/ "https://passwords.google.com/options?ep=1"'
    alias read='open /Applications/Firefox.app/ "https://elevenreader.io/reader/library"'

    # apps
    alias sig='open /Applications/Signal.app'
    alias sims='open /Applications/EA-Games/Sims4.app'

    # homebrew llvm
    export PATH="/opt/homebrew/opt/llvm/bin:$PATH"
    export TERMINAL="wezterm"

    # android (macOS)
    export ANDROID_NDK="$HOME/Library/Android/sdk/ndk/29.0.14033849"
    export TVM_NDK_CC="$ANDROID_NDK/toolchains/llvm/prebuilt/darwin-x86_64/bin/aarch64-linux-android35-clang"
    export JAVA_HOME="/Applications/Android Studio.app/Contents/jbr/Contents/Home"

    # juliaup
    path=('/Users/jxp/.juliaup/bin' $path)
    export PATH

    # ghcup
    [ -f "$HOME/.ghcup/env" ] && . "$HOME/.ghcup/env"

else
    # ── Linux ────────────────────────────────────────

    # clipboard (change wl-copy to xclip -sel clip if on X11)
    alias mydate='date +"%Y-%m-%d" | wl-copy'
    alias mytime='date +"%H:%M:%S" | wl-copy'
    alias curr='date +"%Y-%m-%d %H:%M:%S" | wl-copy'

    # config (swap editor if needed)
    alias config='zed ~/.zshrc'

    # obsidian
    alias ob='obsidian'

    # web shortcuts (xdg-open uses default browser)
    alias sam='xdg-open "https://one.walmart.com/content/uswire/en_us/company.html"'
    alias gmail='xdg-open "https://mail.google.com"'
    alias cal='xdg-open "https://calendar.google.com/calendar/u/0/r/week"'
    alias dr='xdg-open "https://drive.google.com/drive/home?dmr=1&ec=wgc-drive-globalnav-goto"'
    alias gsu='xdg-open "https://icollege.gsu.edu/"'
    alias github='xdg-open "https://github.com"'
    alias gem='xdg-open "https://gemini.google.com/app"'
    alias drive='xdg-open "https://drive.google.com/drive/u/0/home"'
    alias pw='xdg-open "https://passwords.google.com/"'
    alias addpw='xdg-open "https://passwords.google.com/options?ep=1"'
    alias read='xdg-open "https://elevenreader.io/reader/library"'

    # apps
    alias sig='signal-desktop'

    export TERMINAL="wezterm"

    # android (Linux) — uncomment and adjust if needed
    # export ANDROID_NDK="$HOME/Android/Sdk/ndk/29.0.14033849"
    # export TVM_NDK_CC="$ANDROID_NDK/toolchains/llvm/prebuilt/linux-x86_64/bin/aarch64-linux-android35-clang"
    # export JAVA_HOME="/usr/lib/jvm/java-17-openjdk"

    # juliaup
    [[ -d "$HOME/.juliaup/bin" ]] && export PATH="$HOME/.juliaup/bin:$PATH"

    # ghcup
    [ -f "$HOME/.ghcup/env" ] && . "$HOME/.ghcup/env"
fi
