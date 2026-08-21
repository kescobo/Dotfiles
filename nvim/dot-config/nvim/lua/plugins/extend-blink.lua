-- https://cmp.saghen.dev/configuration/keymap.html#presets
return {
	{
		"saghen/blink.cmp",
		opts = {
			keymap = {
				preset = "default",
			},
			sources = {
				providers = {
					snippets = {
						opts = {
							-- resolve the injected language under the cursor (e.g. julia inside
							-- a quarto/markdown code fence) instead of the buffer's own filetype,
							-- so language-specific snippets work inside code fences
							get_filetype = function(context)
								local buf = context.bufnr or vim.api.nvim_get_current_buf()
								local row, col = context.cursor[1] - 1, context.cursor[2]
								local ok, parser = pcall(vim.treesitter.get_parser, buf)
								if ok and parser then
									local base_lang = parser:lang()
									local target_lang = parser:language_for_range({ row, col, row, col }):lang()
									-- only use the treesitter language when we're actually inside
									-- a *different* injected language (e.g. a julia fence); markdown
									-- buffers also inject "markdown_inline" for plain prose spans,
									-- which isn't a real language switch, so treat that (and the
									-- buffer's own base language) as top-level and fall through to
									-- the buffer's own filetype below -- some filetypes (e.g. quarto)
									-- are parsed under an aliased treesitter language (markdown) that
									-- doesn't match their own filetype-keyed snippets
									if target_lang ~= base_lang and target_lang ~= (base_lang .. "_inline") then
										return target_lang
									end
								end
								return vim.bo[buf].filetype
							end,
						},
					},
				},
			},
		},
	},
}
