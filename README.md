# Unicode picker for Neovim
```lua
{
    "ivfiev/unicode-picker.nvim",
    config = function()
        local up = require("unicode-picker")
        vim.keymap.set("i", "<C-u>", up.open)
    end,
},
```
