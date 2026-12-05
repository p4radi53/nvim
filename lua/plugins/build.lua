-- Build steps for plugins with native code. Must be required before the first
-- vim.pack.add() so the "install" event (incl. lockfile installs) is caught.
local function run(name, cmd, path, sync)
	vim.notify(name .. ": building...", vim.log.levels.INFO)
	local function done(result)
		if result.code ~= 0 then
			vim.notify(name .. " build failed:\n" .. result.stderr, vim.log.levels.ERROR)
		else
			vim.notify(name .. " built successfully", vim.log.levels.INFO)
		end
	end
	if sync then
		done(vim.system(cmd, { cwd = path }):wait())
	else
		vim.system(cmd, { cwd = path }, vim.schedule_wrap(done))
	end
end

vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local name, kind, path = ev.data.spec.name, ev.data.kind, ev.data.path
		if kind ~= "install" and kind ~= "update" then
			return
		end
		if name == "blink.cmp" then
			-- async: blink falls back to the Lua matcher until the build finishes
			run(name, { "cargo", "build", "--release" }, path, false)
		elseif name == "telescope-fzf-native.nvim" then
			-- sync: load_extension("fzf") runs right after and needs the library
			run(name, { "make" }, path, true)
		end
	end,
})
