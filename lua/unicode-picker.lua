local symbols = {}
for symbol, name in ([=[
α alpha
β beta
γ gamma
δ delta
ε epsilon
ζ zeta
η eta
θ theta
ι iota
κ kappa
λ lambda
μ mu
ν nu
ξ xi
ο omicron
π pi
ρ rho
σ sigma
τ tau
υ upsilon
φ phi
χ chi
ψ psi
ω omega
Α capital alpha
Β capital beta
Γ capital gamma
Δ capital delta
Ε capital epsilon
Ζ capital zeta
Η capital eta
Θ capital theta
Ι capital iota
Κ capital kappa
Λ capital lambda
Μ capital mu
Ν capital nu
Ξ capital xi
Ο capital omicron
Π capital pi
Ρ capital rho
Σ capital sigma
Τ capital tau
Υ capital upsilon
Φ capital phi
Χ capital chi
Ψ capital psi
Ω capital omega
ς final sigma
ϵ lunate epsilon
ϕ phi variant
ϑ theta variant
∫ integral
∬ double integral
∭ triple integral
∮ contour integral
∯ surface integral
∰ volume integral
∞ infinity
∑ sum
∏ product
√ square root
∛ cube root
∜ fourth root
∂ partial derivative
∇ nabla gradient
± plus minus
∓ minus plus
× times multiplication
÷ division
− minus
· middle dot
⋅ dot operator
∘ composition
⊕ circled plus
⊗ tensor product
≈ approximately equal
≠ not equal
≡ identical congruent
≃ asymptotically equal
≅ congruent approximately equal
≤ less than or equal
≥ greater than or equal
∝ proportional
∈ element of
∉ not element of
∋ contains as member
∅ empty set
∩ intersection
∪ union
⊂ subset
⊃ superset
⊆ subset or equal
⊇ superset or equal
⊄ not subset
∀ for all
∃ exists
∄ does not exist
¬ logical not
∧ logical and
∨ logical or
⊥ perpendicular bottom
⊤ top
∥ parallel
∠ angle
∴ therefore
∵ because
ℕ natural numbers
ℤ integers
ℚ rational numbers
ℝ real numbers
ℂ complex numbers
ℵ aleph
ℏ h bar
→ right arrow
← left arrow
↑ up arrow
↓ down arrow
↔ left right arrow
↕ up down arrow
⇒ implies double right arrow
⇔ iff double left right arrow
⇐ double left arrow
↦ maps to right arrow
↪ hook right arrow
↩ hook left arrow
⟨ left angle bracket
⟩ right angle bracket
⌈ left ceiling
⌉ right ceiling
⌊ left floor
⌋ right floor
° degree
′ prime
″ double prime
‰ per mille
µ micro sign
– en dash
— em dash
… ellipsis
• bullet
§ section sign
¶ pilcrow paragraph
© copyright
® registered
™ trademark
€ euro
£ pound
¥ yen yuan
¢ cent
✓ check mark
✗ cross mark
★ black star
☆ white star
♥ heart
]=]):gmatch('(%S+) ([^\n]+)') do
  symbols[#symbols + 1] = { symbol, name }
end

local api = vim.api
local namespace = api.nvim_create_namespace('unicode-picker')
local M = {}

function M.open()
  local win = api.nvim_get_current_win()
  local buf = api.nvim_win_get_buf(win)
  local row, col = unpack(api.nvim_win_get_cursor(win))
  local mark = api.nvim_buf_set_extmark(buf, namespace, row - 1, col, {})

  vim.ui.select(symbols, {
    prompt = 'Unicode symbol',
    kind = 'unicode-symbol',
    format_item = function(entry)
      return entry[1] .. '  ' .. entry[2]
    end,
  }, function(entry)
    if not api.nvim_buf_is_valid(buf) then
      return
    end
    local pos = api.nvim_buf_get_extmark_by_id(buf, namespace, mark, {})
    api.nvim_buf_del_extmark(buf, namespace, mark)
    if #pos == 0 or api.nvim_get_current_win() ~= win or api.nvim_win_get_buf(win) ~= buf then
      return
    end

    local line, byte = unpack(pos)
    if entry and vim.bo[buf].modifiable then
      local symbol = entry[1]
      api.nvim_buf_set_text(buf, line, byte, line, byte, { symbol })
      byte = byte + #symbol
    end

    api.nvim_win_set_cursor(win, { line + 1, byte })
    vim.cmd.startinsert({ bang = byte == #api.nvim_get_current_line() })
  end)
end

return M
