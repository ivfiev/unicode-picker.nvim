# Unicode picker for Neovim
## Lazy.nvim
```lua
{
    "ivfiev/unicode-picker.nvim",
    config = function()
        vim.keymap.set("i", "<C-u>", require("unicode-picker").open)
    end,
},
```
<img width="820" height="383" alt="image" src="https://github.com/user-attachments/assets/9f1ac3bb-efa5-42df-be70-66a8630bfb62" />

## Blink.cmp
```lua
sources = {
    per_filetype = {
        julia = { inherit_defaults = true, "unicode_picker" },
    },
    providers = {
        unicode_picker = { module = "unicode-picker.blink", score_offset = -5 },
    },
},
```
<img width="375" height="220" alt="image" src="https://github.com/user-attachments/assets/b4e82a9e-c9c0-43e2-a84d-ebd75cd12e2a" />
