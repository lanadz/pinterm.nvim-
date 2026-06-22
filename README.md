# pinterm.nvim

Terminal manager for Neovim with permanent pin numbers.

Each terminal gets a stable ID that survives buffer reordering, visible in `:ls` as `term[N]`. No floats — pure split workflow.

## Features

- Pin numbers that never change or get reused within a session
- `:ST N` always means terminal #N, regardless of what else was created or deleted
- Open in a vertical split, replace in place, or always spawn new — three distinct commands
- Count-prefixed keymaps: `3<Leader>tt` jumps to terminal #3

## Install

**lazy.nvim**
```lua
{
  "yourusername/pinterm.nvim",
  cmd = { "ST", "SNT", "STR" },
  config = function()
    require("pinterm").setup()
  end,
}
```

Or without `setup()` — pinterm auto-configures itself when loaded.

## Usage

| Command   | Description                                              |
|-----------|----------------------------------------------------------|
| `:ST`     | Focus first terminal (or create one)                     |
| `:ST N`   | Focus terminal #N (or create if it doesn't exist)        |
| `:SNT`    | Always create a new terminal                             |
| `:STR`    | Replace current buffer with the first terminal           |
| `:STR N`  | Replace current buffer with terminal #N                  |

Pin numbers are visible in `:ls`:
```
  1 %a   "term[1]"   line 1
  4  a   "term[2]"   line 1
```
