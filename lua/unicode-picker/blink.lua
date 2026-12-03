--- @module 'blink.cmp'
--- @class blink.cmp.Source
local source = {}

local symbols = require("unicode-picker.symbols")

local function matches_name_prefix(name, keyword)
	-- A single letter or digit can be the base, as in xₓ or 2².
	if #keyword < 2 then
		return false
	end
	for word in name:gmatch("%S+") do
		if vim.startswith(word, keyword) then
			return true
		end
	end
	return false
end

function source.new(opts)
	local self = setmetatable({}, { __index = source })
	self.opts = opts
	return self
end

function source:get_completions(ctx, callback)
	local bounds = ctx.get_bounds(require("blink.cmp.config").completion.keyword.range)
	local row = bounds.line_number - 1
	local start_col = bounds.start_col - 1
	local end_col = start_col + bounds.length
	local keyword = bounds.line:sub(bounds.start_col, end_col):lower()
	--- @type lsp.CompletionItem[]
	local items = {}
	for _, symbol in ipairs(symbols) do
		local append = symbol[4] and not matches_name_prefix(symbol[2], keyword)
		--- @type lsp.CompletionItem
		local item = {
			label = symbol[3],
			filterText = symbol[2],
			textEdit = {
				newText = symbol[1],
				range = {
					start = { line = row, character = append and ctx.cursor[2] or start_col },
					["end"] = { line = row, character = append and ctx.cursor[2] or end_col },
				},
			},
		}
		table.insert(items, item)
	end
	callback({
		items = items,
		-- Recompute postfix edits when the keyword changes so the insertion point follows the cursor.
		is_incomplete_backward = true,
		is_incomplete_forward = true,
	})
	return function() end
end

return source
