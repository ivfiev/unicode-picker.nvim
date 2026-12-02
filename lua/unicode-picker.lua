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
ϱ rho variant
ϖ pi variant
ℯ euler number
ℓ script lowercase l ell
∫ integral
∬ double integral
∭ triple integral
∮ contour integral
∯ surface integral
∰ volume integral
∞ infinity
∑ sum
∏ product
∐ coproduct
√ square root
∛ cube root
∜ fourth root
∂ partial derivative
∇ nabla gradient
± plus minus
∓ minus plus
× times multiplication cross product
÷ division
− minus
· middle dot tactic bullet
⋅ dot operator dot product
∘ composition compose
∗ asterisk operator
⋆ star operator
⊕ circled plus
⊖ circled minus
⊗ tensor product
⊙ circled dot
⊘ circled division slash
⨁ direct sum big circled plus
≈ approximately equal
≉ not approximately equal
≠ not equal
≡ identical congruent
≢ not identical
≃ asymptotically equal
≍ heterogeneous equality equivalent
≅ congruent approximately equal
≔ colon equals defined as
≤ less than or equal
≥ greater than or equal
∝ proportional
∈ element of
∉ not element of
∋ contains as member
∌ does not contain as member
∅ empty set
∩ intersection
∪ union
∖ set difference setminus
⊂ subset
⊃ superset
⊆ subset or equal
⊇ superset or equal
⊊ proper subset
⊋ proper superset
⊄ not subset
⊈ not subset or equal
⊉ not superset or equal
⊓ infimum meet
⊔ supremum join
⨅ indexed infimum iInf
⨆ indexed supremum iSup
⊑ square subset suborder
⊒ square superset superorder
≺ precedes
≻ succeeds
≼ precedes or equal
≽ succeeds or equal
≪ much less than
≫ much greater than
∀ for all
∃ exists
∃! exists unique
∄ does not exist
¬ logical not
∧ logical and
∨ logical or
⊻ xor exclusive or
⊼ nand not and
⊽ nor not or
∣ divides
∤ does not divide
⊥ perpendicular bottom
⊤ top
⊢ turnstile
⊣ left turnstile
⊨ models semantic entailment
∎ end of proof qed
∥ parallel
∠ angle
∴ therefore
∵ because
ℕ natural numbers
ℤ integers
ℚ rational numbers
ℝ real numbers
ℂ complex numbers
𝔽 field
𝕜 scalar field
𝟙 identity one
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
↠ surjection two headed right arrow
⟶ long right arrow morphism
⟹ long implies arrow
⟷ long left right arrow
▸ right triangle substitution
⟨ left angle bracket
⟩ right angle bracket
‹ left single angle quotation mark
› right single angle quotation mark
« left double angle quotation mark
» right double angle quotation mark
⦃ left double brace strict implicit
⦄ right double brace strict implicit
⟦ left double square bracket
⟧ right double square bracket
⌈ left ceiling
⌉ right ceiling
⌊ left floor
⌋ right floor
° degree
′ prime
″ double prime
‴ triple prime
₀ subscript 0 zero
₁ subscript 1 one
₂ subscript 2 two
₃ subscript 3 three
₄ subscript 4 four
₅ subscript 5 five
₆ subscript 6 six
₇ subscript 7 seven
₈ subscript 8 eight
₉ subscript 9 nine
ₐ subscript a
ᵢ subscript i
ⱼ subscript j
ₖ subscript k
ₘ subscript m
ₙ subscript n
ₓ subscript x
ᵧ subscript y
⁰ superscript 0 zero
¹ superscript 1 one
² superscript 2 squared
³ superscript 3 cubed
⁴ superscript 4 four
⁵ superscript 5 five
⁶ superscript 6 six
⁷ superscript 7 seven
⁸ superscript 8 eight
⁹ superscript 9 nine
ⁿ superscript n
⁻ superscript minus
⁺ superscript plus
‰ per mille
µ micro sign
– en dash
— em dash
… ellipsis
⋯ centered ellipsis
⋮ vertical ellipsis
⋱ diagonal ellipsis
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
🙂 smile happy face
😀 grin grinning face
😄 big smile laughing face
😉 wink winking face
😅 nervous smile sweat
😂 tears of joy laughing face
😎 sunglasses cool face
🙃 upside down face
😐 neutral face
🙁 frown sad face
☺ white smiling face
☹ white frowning face
🐱 cat face
😸 happy cat grinning cat
😼 cool cat smirking cat wry smile
😿 sad cat crying cat
😾 angry cat pouting cat
😻 heart eyes cat
😹 laughing cat tears of joy
🙀 shocked cat weary cat
]=]):gmatch('(%S+) ([^\n]+)') do
  symbols[#symbols + 1] = { symbol, name, symbol .. "  " .. name }
end

local api = vim.api
local namespace = api.nvim_create_namespace('unicode-picker')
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
    prompt = 'Unicode symbol',
    kind = 'unicode-symbol',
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
      byte = vim.fn.col('$') - 1
    end
    if entry and vim.bo[buf].modifiable then
      local symbol = entry[1]
      api.nvim_buf_set_text(buf, line, byte, line, byte, { symbol })
      byte = byte + #symbol
    end

    api.nvim_win_set_cursor(win, { line + 1, byte })
    vim.cmd.startinsert({ bang = byte == vim.fn.col('$') - 1 })
  end)

  if not ok then
    if pending == request then
      clear_pending()
    end
    error(err, 0)
  end
end

return M
