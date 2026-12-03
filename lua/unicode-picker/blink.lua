--- @module 'blink.cmp'
--- @class blink.cmp.Source
local source = {}

local symbols = require("unicode-picker.symbols")

local function name_query_length(name, keyword)
	-- Keep one-character bases and short identifier endings such as "pr" in "expr".
	if #keyword < 2 then
		return 0
	end
	local minimum = #keyword > 2 and 3 or 2
	local longest = 0
	for word in name:gmatch("%S+") do
		for length = math.min(#keyword, #word), math.max(minimum, longest + 1), -1 do
			if word:sub(1, length) == keyword:sub(-length) then
				longest = length
				break
			end
		end
	end
	return longest
end

local function edit_range(row, start_col, end_col)
	return {
		start = { line = row, character = start_col },
		["end"] = { line = row, character = end_col },
	}
end

function source.new()
	return setmetatable({}, { __index = source })
end

function source:get_completions(ctx, callback)
	local bounds = ctx.get_bounds(require("blink.cmp.config").completion.keyword.range)
	local row = bounds.line_number - 1
	local start_col = bounds.start_col - 1
	local end_col = start_col + bounds.length
	local query = bounds.line:sub(bounds.start_col, end_col)
	local keyword = query:lower()
	local cursor_col = ctx.cursor[2]
	-- Blink copies the edit before adjusting its range, so items in this response can share ranges.
	local replace_range = edit_range(row, start_col, end_col)
	local insert_range = edit_range(row, cursor_col, cursor_col)
	local suffix_ranges = {}
	--- @type lsp.CompletionItem[]
	local items = {}
	for index, symbol in ipairs(symbols) do
		local filter_text = symbol[2]
		local range = replace_range
		if symbol[4] then
			local name_length = name_query_length(filter_text, keyword)
			if name_length == 0 then
				range = insert_range
			elseif name_length < #keyword then
				range = suffix_ranges[name_length]
				if not range then
					range = edit_range(row, end_col - name_length, end_col)
					suffix_ranges[name_length] = range
				end
				-- Blink matches against the whole keyword, including the base.
				filter_text = query:sub(1, #keyword - name_length) .. filter_text
			end
		end
		items[index] = {
			label = symbol[3],
			filterText = filter_text,
			textEdit = {
				newText = symbol[1],
				range = range,
			},
		}
	end
	callback({
		items = items,
		-- Recompute postfix edits when the keyword changes so the insertion point follows the cursor.
		is_incomplete_backward = true,
		is_incomplete_forward = true,
	})
end

return source
