return {
	src = 'teamtype/teamtype-nvim',
	config = function ()
		local lsp_util = vim.lsp.util

		if lsp_util._get_line_byte_from_position == nil then
			lsp_util._get_line_byte_from_position = function(bufnr, position, encoding)
				local line = vim.api.nvim_buf_get_lines(
					bufnr, position.line, position.line + 1, false
				)[1] or ""
				return vim.str_byteindex(line, encoding, position.character, false)
			end
		end
	end
}
