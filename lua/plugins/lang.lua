-- Lazydev (loaded before blink.cmp for source integration)
if Config.languages.lua then
	vim.pack.add({ { src = "https://github.com/folke/lazydev.nvim" } })
	require("lazydev").setup({
		library = {
			{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
			{ path = "snacks.nvim", words = { "Snacks" } },
		},
	})
end

-- Scala
if Config.languages.scala then
	vim.pack.add({ { src = "https://github.com/scalameta/nvim-metals" } })
	local metals_config = require("metals").bare_config()
	local group = vim.api.nvim_create_augroup("nvim-metals", { clear = true })
	vim.api.nvim_create_autocmd("FileType", {
		group = group,
		pattern = { "scala", "sbt" },
		callback = function()
			require("metals").initialize_or_attach(metals_config)
		end,
	})
end

-- Python
if Config.languages.python then
	vim.pack.add({ { src = "https://github.com/linux-cultist/venv-selector.nvim" } })
	require("venv-selector").setup()
	vim.keymap.set("n", "<leader>vs", "<cmd>VenvSelect<cr>", { desc = "Select Python venv" })
end

-- Markdown
if Config.languages.markdown then
	vim.pack.add({ { src = "https://github.com/MeanderingProgrammer/render-markdown.nvim" } })
	require("render-markdown").setup()
end

-- Rust
if Config.languages.rust then
	vim.api.nvim_create_autocmd("FileType", {
		group = vim.api.nvim_create_augroup("rust-run", { clear = true }),
		pattern = "rust",
		callback = function(ev)
			vim.keymap.set("n", "<leader>tr", function()
				-- cargo searches upward for Cargo.toml, so start from the file's dir
				local file = vim.fn.expand("%:p")
				local dir = vim.fn.fnamemodify(file, ":h")
				local cmd = { "cargo", "run" }
				-- If this file is a binary's entry point, run that binary (needed with src/bin/*)
				local meta = vim.system({ "cargo", "metadata", "--no-deps", "--format-version", "1" }, { cwd = dir })
					:wait()
				if meta.code == 0 then
					for _, pkg in ipairs(vim.json.decode(meta.stdout).packages) do
						for _, target in ipairs(pkg.targets) do
							if target.src_path == file and vim.tbl_contains(target.kind, "bin") then
								vim.list_extend(cmd, { "--bin", target.name })
							end
						end
					end
				end
				vim.cmd("botright " .. math.floor(vim.o.lines * 0.4) .. "split | enew")
				vim.fn.jobstart(cmd, { term = true, cwd = dir })
				vim.cmd("normal! G") -- follow output
			end, { buffer = ev.buf, desc = "Cargo run" })
		end,
	})
end
