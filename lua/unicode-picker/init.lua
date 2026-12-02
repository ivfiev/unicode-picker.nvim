local symbols = require("unicode-picker.symbols")
local api = vim.api
local namespace = api.nvim_create_namespace("unicode-picker")
local pending
local M = {}

local function clear_pending()
	if pending and api.nvim_buf_is_valid(pending.buf) then
		api.nvim_buf_del_extmark(pending.buf, namespace, pending.mark)
	end
	pending = nil
end

function M.open()
	clear_pending()
	local win = api.nvim_get_current_win()
	local buf = api.nvim_win_get_buf(win)
	local row, col = unpack(api.nvim_win_get_cursor(win))
	local request = { buf = buf, mark = api.nvim_buf_set_extmark(buf, namespace, row - 1, col, {}) }
	pending = request

	local ok, err = pcall(vim.ui.select, symbols, {
		prompt = "Unicode symbol",
		kind = "unicode-symbol",
		format_item = function(entry)
			return entry[3]
		end,
	}, function(entry)
		if pending ~= request then
			return
		end
		local pos = api.nvim_buf_is_valid(buf) and api.nvim_buf_get_extmark_by_id(buf, namespace, request.mark, {})
		clear_pending()
		if not pos or #pos == 0 or api.nvim_get_current_win() ~= win or api.nvim_win_get_buf(win) ~= buf then
			return
		end

		local line, byte = unpack(pos)
		local line_count = api.nvim_buf_line_count(buf)
		if line >= line_count then
			line = line_count - 1
			api.nvim_win_set_cursor(win, { line_count, 0 })
			byte = vim.fn.col("$") - 1
		end
		if entry and vim.bo[buf].modifiable then
			local symbol = entry[1]
			api.nvim_buf_set_text(buf, line, byte, line, byte, { symbol })
			byte = byte + #symbol
		end

		api.nvim_win_set_cursor(win, { line + 1, byte })
		vim.cmd.startinsert({ bang = byte == vim.fn.col("$") - 1 })
	end)

	if not ok then
		if pending == request then
			clear_pending()
		end
		error(err, 0)
	end
end

return M
