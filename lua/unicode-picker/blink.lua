--- @module 'blink.cmp'
--- @class blink.cmp.Source
local source = {}

local symbols = require("unicode-picker.symbols")

function source.new(opts)
	local self = setmetatable({}, { __index = source })
	self.opts = opts
	return self
end

function source:get_completions(ctx, callback)
	local bounds = ctx.get_bounds(require("blink.cmp.config").completion.keyword.range)
	local row = bounds.line_number - 1
	local start_col = bounds.start_col - 1
	--- @type lsp.CompletionItem[]
	local items = {}
	for _, symbol in ipairs(symbols) do
		--- @type lsp.CompletionItem
		local item = {
			label = symbol[3],
			filterText = symbol[2],
			textEdit = {
				newText = symbol[1],
				range = {
					start = { line = row, character = start_col },
					["end"] = { line = row, character = start_col + bounds.length },
				},
			},
		}
		table.insert(items, item)
	end
	callback({
		items = items,
		is_incomplete_backward = false,
		is_incomplete_forward = false,
	})
	return function() end
end

return source
