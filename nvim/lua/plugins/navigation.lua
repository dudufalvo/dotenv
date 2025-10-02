return {
	{
		"ThePrimeagen/harpoon",
		branch = "harpoon2",
		dependencies = { "nvim-lua/plenary.nvim", "nvim-telescope/telescope.nvim" },
		config = function()
			require("harpoon"):setup()
		end,
		keys = function()
			local harpoon = require("harpoon")
			local conf = require("telescope.config").values
			local function toggle_telescope(harpoon_files)
				local file_paths = {}
				for _, item in ipairs(harpoon_files.items) do
					table.insert(file_paths, item.value)
				end
				local make_finder = function()
					local paths = {}
					for _, item in ipairs(harpoon_files.items) do
						table.insert(paths, item.value)
					end
					return require("telescope.finders").new_table({
						results = paths,
					})
				end

				require("telescope.pickers")
					.new({}, {
						prompt_title = "Harpoon",
						finder = require("telescope.finders").new_table({
							results = file_paths,
						}),
						previewer = false,
						sorter = conf.generic_sorter({}),
						layout_strategy = "center",
						layout_config = {
							preview_cutoff = 1, -- Preview should always show (unless previewer = false)
							width = function(_, max_columns, _)
								return math.min(max_columns, 80)
							end,
							height = function(_, _, max_lines)
								return math.min(max_lines, 15)
							end,
						},
						borderchars = {
							prompt = { "─", "│", " ", "│", "╭", "╮", "│", "│" },
							results = { "─", "│", "─", "│", "├", "┤", "╯", "╰" },
							preview = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
						},
						attach_mappings = function(prompt_buffer_number, map)
							map("i", "<c-d>", function()
								local state = require("telescope.actions.state")
								local selected_entry = state.get_selected_entry()
								local current_picker = state.get_current_picker(prompt_buffer_number)
								harpoon:list():remove(selected_entry)
								current_picker:refresh(make_finder())
							end)

							return true
						end,
					})
					:find()
			end

			return {
				{
					"<leader>fe",
					function()
						toggle_telescope(harpoon:list())
					end,
					desc = "Harpoon (Telescope)",
				},
				{
					"<leader>fh",
					function()
						harpoon.ui:toggle_quick_menu(harpoon:list())
					end,
					desc = "Harpoon (Default)",
				},
				{
					"<leader>a",
					function()
						harpoon:list():add()
					end,
					desc = "Harpoon: Add",
				},
				{
					"<C-h>",
					function()
						harpoon:list():select(1)
					end,
				},
				{
					"<C-t>",
					function()
						harpoon:list():select(2)
					end,
				},
				{
					"<C-n>",
					function()
						harpoon:list():select(3)
					end,
				},
				-- Toggle previous & next buffers stored within Harpoon list
				{
					"<c-p>",
					function()
						harpoon:list():prev()
					end,
					desc = "Harpoon: Previous",
				},
				{
					"<c-n>",
					function()
						harpoon:list():next()
					end,
					desc = "Harpoon: Next",
				},
			}
		end,
	},

	{
		"nvimdev/dashboard-nvim",
		event = "VimEnter",
		config = function()
			require("dashboard").setup({
				theme = "hyper", --  theme is doom and hyper default is hyper
				disable_move = false, --  default is false disable move keymap for hyper
				shortcut_type = "letter", --  shorcut type 'letter' or 'number'
				shuffle_letter = false, --  default is true, shortcut 'letter' will be randomize, set to false to have ordered letter.
				change_to_vcs_root = false, -- default is false,for open file in hyper mru. it will change to the root of vcs
				config = {
					header = {
						"⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣠⣤⣶⣶⣾⣿⣿⣿⣿⣿⣿⣿⣟⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
						"⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣴⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⣶⣶⣶⣶⣾⣿⡆⠀⠀⠀⠀⠀",
						"⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣴⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣏⠀⠀⠀⠀⠀⠀",
						"⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣄⠀⠀⠀⠀",
						"⠀⠀⠀⠀⠀⠀⠀⠀⢀⣠⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⡀⠀⠀",
						"⠀⠀⠀⠀⠀⠀⠀⣠⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⢿⣿⣿⣿⣿⣿⡀⠀",
						"⠀⠀⠀⠀⠀⠀⣸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡟⠀⢻⣿⣿⣿⣿⣇⠀",
						"⠀⠀⠀⠀⠀⢠⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⢿⣿⣿⣿⠟⣽⣿⣿⣿⣿⣿⣿⣿⡿⠋⣼⣿⡿⠋⠀⠀⠀⢻⣿⣿⣿⣿⠀",
						"⠀⠀⠀⠀⠀⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠏⣾⣿⠟⠁⣼⣿⣿⣿⣿⣿⣿⠟⠋⠀⠘⠛⠉⠀⠀⠀⠀⠀⠈⣿⣿⡿⠟⠀",
						"⠀⠀⠀⠀⠀⠘⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡟⠀⠛⠁⠀⠾⠿⠿⢛⣛⡉⠁⠀⠀⠀⠀⠀⠀⢀⣠⣤⣤⣤⣤⡀⣿⣿⠇⠀⠀",
						"⠀⠀⠀⠀⠀⠀⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠁⠀⠀⠀⣠⣶⣿⡿⠿⠿⠿⢿⡆⠀⠀⠀⠀⠀⠚⠛⠋⠉⠉⠙⠋⢸⡏⠀⠀⠀",
						"⠀⠀⠀⠀⠀⠀⠸⣿⣿⣿⣿⣿⣿⣿⣿⡏⠀⠀⠀⠀⠉⠁⠀⠀⢀⡀⠀⠀⠀⠀⠀⠀⠀⡀⠀⠀⢀⣀⠀⠀⠀⢸⡇⠀⠀⠀",
						"⠀⠀⠀⠀⠀⠀⠀⣻⡿⠿⠿⠿⣿⣿⣿⡇⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⡄⠀⠀⠀⠀⠀⢸⣇⠀⠀⣿⣿⡇⠀⠀⢸⡇⠀⠀⠀",
						"⠀⠀⠀⠀⠀⠀⢰⡟⠀⣠⣤⣄⠈⢿⣿⡇⠀⠀⠀⠀⠀⠀⠀⠀⢿⡿⠁⠀⠀⠀⠀⠀⠘⣿⡄⠀⠻⠿⠁⠀⠀⢸⡇⠀⠀⠀",
						"⠀⠀⠀⠀⠀⠀⢸⡇⠀⠉⠀⣹⣦⠀⠙⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠻⣦⠀⠀⠀⠀⠀⣸⡇⠀⠀⠀",
						"⠀⠀⠀⠀⠀⠀⠈⣿⡀⠀⠸⣯⡙⠂⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣀⣀⣀⡀⠀⢀⣰⣿⣀⠀⠀⠀⠀⣿⠇⠀⠀⠀",
						"⠀⠀⠀⠀⠀⠀⠀⠈⢿⣤⡀⠈⠁⠀⢀⠀⠀⠀⠀⠀⠀⠀⢠⣤⣤⣤⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⣶⠆⣿⠀⠀⠀⠀",
						"⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠛⠿⠶⣾⣿⣇⠀⠀⠀⠀⠀⠀⠈⠿⣿⣿⣿⣿⣿⣿⣿⡿⠛⠿⣿⣿⣿⣿⠿⠋⢸⡏⠀⠀⠀⠀",
						"⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⣿⢻⣆⠀⠀⠀⠀⠀⠀⠀⠀⠉⠉⠉⢩⣭⣤⣀⣠⣤⣴⠆⠀⠀⠀⢀⣿⠁⠀⠀⠀⠀",
						"⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣠⣤⣶⣶⣿⠀⠻⣦⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠉⠉⠁⠀⠀⠀⠀⢀⣾⠃⠀⠀⠀⠀⠀",
						"⠀⠀⠀⠀⠀⠀⠀⣠⡾⠛⠉⠀⣀⣀⣿⠀⠀⠈⠻⣦⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⡾⠃⠀⠀⠀⠀⠀⠀",
						"⠀⠀⠀⠀⠀⠀⢰⡟⠀⠀⠀⣿⣿⣿⣿⠀⠀⠀⠀⠈⠙⣷⣦⣄⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣾⡟⠀⠀⠀⠀⠀⠀⠀⠀",
						"⠀⠀⠀⠀⠀⢠⣾⠇⠀⠀⠀⠙⢿⣿⣿⠀⠀⠀⠀⠀⠀⠀⠉⠛⠻⠿⣿⣶⣶⣶⣶⣶⣶⣾⠿⠟⠿⣷⡄⠀⠀⠀⠀⠀⠀⠀",
						"⠀⠀⠀⠀⢠⡿⠃⠀⠀⠀⠀⠀⠀⠉⠻⢷⣦⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠉⠉⣿⡁⠀⠀⠀⢹⡇⠀⠀⠀⠀⠀⠀⠀",
						"⠀⠀⠀⠀⢸⣧⣤⣄⣀⡀⠀⠀⠀⠀⠀⠀⠉⠛⢷⣦⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣿⡿⠀⠀⠀⠘⢻⣆⠀⠀⠀⠀⠀⠀",
						"⠀⠀⣠⣶⠟⠋⠉⠉⠙⠛⠿⢶⣦⣤⣀⠀⠀⠀⠀⠈⠛⠿⣦⣄⠀⠀⠀⠀⠀⠀⣠⡾⠋⠀⠀⠀⠀⣠⣾⠿⢶⣦⣄⠀⠀⠀",
						"⢴⡿⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠙⠻⠷⣦⣤⣀⡀⠀⠈⠙⠻⢶⣤⣀⣠⡾⠋⠀⠀⢀⣠⣴⠿⠋⠁⠀⠀⠈⠙⠿⣦⡀",
						"⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠙⠛⠷⢶⣤⠀⠀⠉⢻⡏⠀⠀⣴⠾⠛⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢿",
						"⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠸⠇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
					},
					shortcut = {
						{
							desc = "Open File", -- Update this to a descriptive string
							group = "DashboardShortcut", -- Use a valid highlight group name or leave empty if not needed
							key = "f", -- Key to trigger this action
							action = "Telescope find_files", -- Action when key is pressed
						},
					},
					packages = { enable = true },
					project = {
						enable = true,
						limit = 8,
						action = "Telescope find_files cwd=",
					},
					mru = { limit = 10, cwd_only = false },
					footer = {},
				},
				hide = {
					statusline = false, -- hide statusline default is true
					tabline = false, -- hide the tabline
					winbar = false, -- hide winbar
				},
			})
		end,
		dependencies = { { "nvim-tree/nvim-web-devicons" } },
	},

	{
		"mbbill/undotree",
		lazy = true, -- needs to be explicitly set, because of the keys property
		keys = {
			{
				"<leader>u",
				vim.cmd.UndotreeToggle,
				desc = "Toggle undotree",
			},
		},
	},
}

