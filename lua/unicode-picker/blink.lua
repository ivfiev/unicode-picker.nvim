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
	--- @type lsp.CompletionItem[]
	local items = {}
	local range = {
		start = { line = 0, character = 0 },
		["end"] = { line = 0, character = 0 },
	}
	for _, symbol in ipairs(symbols) do
		--- @type lsp.CompletionItem
		local item = {
			label = symbol[3],
			filterText = symbol[2],
			textEdit = {
				newText = symbol[1],
				range = range,
			},
			insertTextFormat = vim.lsp.protocol.InsertTextFormat.PlainText,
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
