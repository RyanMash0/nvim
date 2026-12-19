-------------------------------------------------------------------------------
-- Reload Plugin                                                             --
-------------------------------------------------------------------------------
local dir = vim.fn.stdpath('data')
dir = vim.fs.joinpath(dir, 'sessions')

vim.uv.fs_mkdir(dir, tonumber('755', 8))

local def_path = vim.fs.joinpath(dir, 'reload_session.vim')

vim.api.nvim_create_user_command('Reload',
function (args)
	local path
	if args.args == '' then
		path = def_path
	else
		path = vim.fs.joinpath(dir, args.args .. '.vim')
	end

	vim.schedule(function() vim.cmd('mksession! ' .. path) end)
	vim.defer_fn(function()
		vim.cmd('restart source ' .. path)
	end, 100)
	vim.defer_fn(function()
		local key = vim.api.nvim_replace_termcodes('<CR>', true, false, true)
		vim.api.nvim_feedkeys(key, 'n', false)
	end, 100)
end,
{ nargs = '?' })

vim.api.nvim_create_user_command('Save',
function (args)
	local path
	if args.args == '' then
		path = def_path
	else
		path = vim.fs.joinpath(dir, args.args .. '.vim')
	end

	vim.schedule(function() vim.cmd('mksession! ' .. path) end)
end,
{ nargs = '?' })

vim.api.nvim_create_user_command('Load',
function (args)
	local path
	if args.args == '' then
		path = def_path
	else
		path = vim.fs.joinpath(dir, args.args .. '.vim')
	end

	vim.schedule(function() vim.cmd('source ' .. path) end)
end,
{ nargs = '?' })

-- Add autocomplete for session names
