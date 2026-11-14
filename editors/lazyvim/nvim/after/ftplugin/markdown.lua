-- Auto continue Markdown lists on Enter
-- No nested indentation

local function markdown_list_enter()
  local line = vim.api.nvim_get_current_line()

  -- Numbered list: 1. or 1)
  local number, punctuation, content = line:match("^%s*(%d+)([.)])%s+(.*)$")

  if number then
    if content == "" then
      return "<C-u>"
    end

    return "<CR>" .. (tonumber(number) + 1) .. punctuation .. " "
  end

  -- Bullet list: -, *, +
  local marker, bullet_content = line:match("^%s*([-*+])%s+(.*)$")

  if marker then
    if bullet_content == "" then
      return "<C-u>"
    end

    return "<CR>" .. marker .. " "
  end

  return "<CR>"
end

vim.keymap.set("i", "<CR>", markdown_list_enter, {
  buffer = true,
  expr = true,
  replace_keycodes = true,
  desc = "Continue Markdown list without nesting",
})
