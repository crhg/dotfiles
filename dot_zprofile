if [[ -v restore_global_rcs ]]; then
    setopt GLOBAL_RCS
fi

manpath=(
    /opt/local/share/man
    /usr/local/share/man
    /usr/share/man
    "$manpath[@]"
)

# brew shellenv。ただしpathの分についてはzshenvに移動
if [ -d /opt/homebrew ]; then
    export HOMEBREW_PREFIX="/opt/homebrew";
    export HOMEBREW_CELLAR="/opt/homebrew/Cellar";
    export HOMEBREW_REPOSITORY="/opt/homebrew";
    export HOMEBREW_SHELLENV_PREFIX="/opt/homebrew";
    manpath=(/opt/homebrew/share/man "$manpath[@]")
    infopath=(/opt/homebrew/share/info "$infopath[@]")
fi

# wslのときはkeychainを使う
# JetBrains IDEから起動するとき、ログインはするがインタラクティブではないので.zprofileに記述する。
if [[ -n "${WSL_DISTRO_NAME:-}" ]]; then
    if command -v keychain >/dev/null 2>&1; then
        eval "$(keychain --eval --quiet --nogui ~/.ssh/id_rsa)"
    fi
fi
