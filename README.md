> dotfiles

1. (optional)githubにsshの公開鍵を登録する
2. miseをインストールする
3. miseでchezmoiをインストールする
4. 以下を実行

```console
chezmoi init https://github.com/crhg/dotfiles.git
```

## Ubuntuのメモ

vimはluaサポートがあった方がいいのでvim-gnomeあたりをインストールする

日本語localeが入っていないことがあるのでlocale -aでチェックし、なければlanguage-pack-jaをインストールする(ないとvimが文字化けする)

fzfを入れる

python-is-python3を入れる

## deopleteのメモ

deopleteはpython環境をちゃんと用意する必要がある。

https://github.com/zchee/deoplete-jedi/wiki/Setting-up-Python-for-Neovim

の記述に従って準備すればよいが結構面倒くさい。

## homebrewのメモ

```angular2html
brew bundle dump --force --file=~/.dotfiles/Brewfile
brew bundle --file=~/.dotfiles/Brewfile
```

