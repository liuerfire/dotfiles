My public dotfiles

## Neovim language servers and formatters (macOS)

```sh
brew bundle --no-upgrade
rustup toolchain install stable --component rust-analyzer,clippy,rust-src,rustfmt
```

Open a new shell and run `:checkhealth vim.lsp` in Neovim.

[Screenshots](https://github.com/liuerfire/dotfiles/issues/1)
