# inir.nvim

Material You dynamic colorscheme for Neovim, powered by [iNiR](https://github.com/yukazakiri/iNiR).

Reads your wallpaper-generated palette from `~/.local/state/quickshell/user/generated/` and applies a fully themed, transparent Neovim experience — with **live reloading** when the wallpaper changes.

## Features

- 🎨 **Dynamic colours** — reads `palette.json` + `terminal.json` at runtime
- 🔄 **Live reload** — watches for palette changes and re-applies instantly
- 🪟 **Transparent by default** — all backgrounds are `NONE`
- 🔌 **Plugin support** — Telescope, Snacks, NeoTree, NvimTree, GitSigns, WhichKey, indent-blankline, nvim-cmp, lualine
- ✏️ **Configurable** — `on_colors` / `on_highlights` callbacks, style overrides
- 📊 **Lualine theme** — auto-detected, fully transparent

## Installation

### [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
return {
  {
    "yukazakiri/inir.nvim",
    priority = 1000,
    opts = {},
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "inir",
    },
  },
}
```

## Configuration

Default options:

```lua
require("inir").setup({
  transparent = true,           -- all backgrounds NONE
  terminal_colors = true,       -- set terminal colour variables
  live_reload = true,           -- watch JSON files for changes
  generated_dir = "~/.local/state/quickshell/user/generated",
  styles = {
    comments = { italic = true },
    keywords = { italic = true },
    functions = {},
    variables = {},
  },
  lualine_bold = false,
  on_colors = function(colors)
    -- Modify the palette before highlights are applied
    -- colors.accent = "#ff0000"
  end,
  on_highlights = function(hl, colors)
    -- Modify or add highlight groups
    -- hl["Normal"] = { fg = colors.fg, bg = "#000000" }
  end,
})
```

## How it works

1. iNiR's theming pipeline generates `palette.json` and `terminal.json` from your wallpaper
2. `inir.nvim` reads these files and maps Material You tokens to syntax colours
3. A `vim.uv` file watcher monitors the directory for changes
4. When the palette updates, the colorscheme reloads automatically

## License

MIT
