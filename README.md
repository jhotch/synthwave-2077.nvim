# synthwave-2077.nvim

A port of [Synthwave '2077](https://github.com/sachabigou/Synthwave-2077) (VS Code) to Neovim, built as a theme for [chroma.nvim](https://github.com/Malick-Tammal/chroma.nvim).

## What's in here

```
lua/themes/synthwave-2077.lua      palette + highlight mapping (chroma theme)
colors/ch-synthwave-2077.lua       enables :colorscheme ch-synthwave-2077
examples/lazyvim-colorscheme.lua   drop-in LazyVim plugin spec
```

## Install (LazyVim)

1. Copy `examples/lazyvim-colorscheme.lua` to `~/.config/nvim/lua/plugins/colorscheme.lua`.
2. Replace `YOUR_GITHUB_USER` with the account that hosts this repo.
3. Restart Neovim. Lazy installs chroma and this theme.

To use a local copy without GitHub, swap the dependency for:

```lua
{ dir = "~/path/to/synthwave-2077.nvim", name = "synthwave-2077.nvim" },
```

## Usage

- `:Chroma apply synthwave-2077` or `:colorscheme ch-synthwave-2077` switch to it at runtime.
- Needs a terminal with truecolor support.

## Notes

- LazyVim's `colorscheme` option is set to a function that only loads chroma. Pointing it at `ch-synthwave-2077` would load lualine too early at startup and break LazyVim's lualine config. The example file explains why.
- `persist = false` keeps chroma from overriding this theme with the last one you picked.

## License

GPL-3.0, the same as the original VS Code theme by sachabigou. The colors come from it.
