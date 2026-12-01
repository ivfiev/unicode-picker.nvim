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

<img width="820" height="383" alt="image" src="https://github.com/user-attachments/assets/9f1ac3bb-efa5-42df-be70-66a8630bfb62" />
