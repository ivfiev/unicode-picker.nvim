# Unicode picker for Neovim

Add this directory to your runtime path with your plugin manager. The picker uses `vim.ui.select` and follows your existing Telescope UI Select theme and mappings.

If Telescope UI Select is already loaded, press `<C-u>` in Insert mode and type a name such as `lambda`, `integ`, or `right arrow`. Press Enter to insert the selected symbol and keep typing.

To enable the Telescope picker, install [telescope-ui-select.nvim](https://github.com/nvim-telescope/telescope-ui-select.nvim) alongside Telescope and call `require('telescope').load_extension('ui-select')` after your Telescope setup.
