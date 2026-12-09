vim.pack.add({
	{ src = "https://github.com/Saghen/blink.lib" },
	{ src = "https://github.com/Saghen/blink.cmp" },
})
require("blink.cmp").setup({
	keymap = {
		-- 'default' (recommended) for mappings similar to built-in completions
		--   <c-y> to accept ([y]es) the completion.
		--    This will auto-import if your LSP supports it.
		--    This will expand snippets if the LSP sent a snippet.
		-- 'super-tab' for tab to accept
		-- 'enter' for enter to accept
		-- 'none' for no mappings
		--
		-- For an understanding of why the 'default' preset is recommended,
		-- you will need to read `:help ins-completion`
		--
		-- No, but seriously. Please read `:help ins-completion`, it is really good!
		--
		-- All presets have the following mappings:
		-- <tab>/<s-tab>: move to right/left of your snippet expansion
		-- <c-space>: Open menu or open docs if already open
		-- <c-n>/<c-p> or <up>/<down>: Select next/previous item
		-- <c-e>: Hide menu
		-- <c-k>: Toggle signature help
		--
		-- See `:help blink-cmp-config-keymap` for defining your own keymap
		preset = "default",

		-- For more advanced Luasnip keymaps (e.g. selecting choice nodes, expansion) see:
		--    https://github.com/L3MON4D3/LuaSnip?tab=readme-ov-file#keymaps
	},

	appearance = {
		-- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
		-- Adjusts spacing to ensure icons are aligned
		nerd_font_variant = "mono",
	},

	completion = {
		-- By default, you may press `<c-space>` to show the documentation.
		-- Optionally, set `auto_show = true` to show the documentation after a delay.
		documentation = { auto_show = true, auto_show_delay_ms = 500 },
		keyword = {
			-- 'prefix' will fuzzy match on the text before the cursor
			-- 'full' will fuzzy match on the text before _and_ after the cursor
			-- example: 'foo_|_bar' will match 'foo_' for 'prefix' and 'foo__bar' for 'full'
			range = "prefix",
		},
		trigger = {
			-- When true, will prefetch the completion items when entering insert mode
			prefetch_on_insert = true,

			-- When false, will not show the completion window automatically when in a snippet
			show_in_snippet = true,

			-- When true, will show completion window after backspacing
			show_on_backspace = false,

			-- When true, will show completion window after backspacing into a keyword
			show_on_backspace_in_keyword = false,

			-- When true, will show the completion window after accepting a completion and then backspacing into a keyword
			show_on_backspace_after_accept = true,

			-- When true, will show the completion window after entering insert mode and backspacing into keyword
			show_on_backspace_after_insert_enter = true,

			-- When true, will show the completion window after typing any of alphanumerics, `-` or `_`
			show_on_keyword = true,

			-- When true, will show the completion window after typing a trigger character
			show_on_trigger_character = true,

			-- When true, will show the completion window after entering insert mode
			show_on_insert = false,

			-- LSPs can indicate when to show the completion window via trigger characters
			-- however, some LSPs (e.g. tsserver) return characters that would essentially
			-- always show the window. We block these by default.
			show_on_blocked_trigger_characters = { " ", "\n", "\t" },
			-- You can also block per filetype with a function:
			-- show_on_blocked_trigger_characters = function(ctx)
			--   if vim.bo.filetype == 'markdown' then return { ' ', '\n', '\t', '.', '/', '(', '[' } end
			--   return { ' ', '\n', '\t' }
			-- end,

			-- When both this and show_on_trigger_character are true, will show the completion window
			-- when the cursor comes after a trigger character after accepting an item
			show_on_accept_on_trigger_character = true,

			-- When both this and show_on_trigger_character are true, will show the completion window
			-- when the cursor comes after a trigger character when entering insert mode
			show_on_insert_on_trigger_character = true,

			-- List of trigger characters (on top of `show_on_blocked_trigger_characters`) that won't trigger
			-- the completion window when the cursor comes after a trigger character when
			-- entering insert mode/accepting an item
			show_on_x_blocked_trigger_characters = { "'", '"', "(" },
			-- or a function, similar to show_on_blocked_trigger_character
		},
		list = {
			-- Maximum number of items to display
			max_items = 200,

			selection = {
				-- When `true`, will automatically select the first item in the completion list
				preselect = true,
				-- preselect = function(ctx) return vim.bo.filetype ~= 'markdown' end,

				-- When `true`, inserts the completion item automatically when selecting it
				-- You may want to bind a key to the `cancel` command (default <C-e>) when using this option,
				-- which will both undo the selection and hide the completion menu
				auto_insert = true,
				-- auto_insert = function(ctx) return vim.bo.filetype ~= 'markdown' end
			},

			cycle = {
				-- When `true`, calling `select_next` at the _bottom_ of the completion list
				-- will select the _first_ completion item.
				from_bottom = true,
				-- When `true`, calling `select_prev` at the _top_ of the completion list
				-- will select the _last_ completion item.
				from_top = true,
			},
		},
		accept = {
			-- Write completions to the `.` register
			dot_repeat = true,
			-- Create an undo point when accepting a completion item
			create_undo_point = true,
			-- How long to wait for the LSP to resolve the item with additional information before continuing as-is
			resolve_timeout_ms = 100,
			-- Experimental auto-brackets support
			auto_brackets = {
				-- Whether to auto-insert brackets for functions
				enabled = true,
				-- Default brackets to use for unknown languages
				default_brackets = { "(", ")" },
				-- Overrides the default blocked filetypes
				-- See: https://github.com/Saghen/blink.cmp/blob/main/lua/blink/cmp/completion/brackets/config.lua#L5-L9
				override_brackets_for_filetypes = {},
				-- Synchronously use the kind of the item to determine if brackets should be added
				kind_resolution = {
					enabled = true,
					blocked_filetypes = { "typescriptreact", "javascriptreact", "vue" },
				},
				-- Asynchronously use semantic token to determine if brackets should be added
				semantic_token_resolution = {
					enabled = true,
					blocked_filetypes = { "java" },
					-- How long to wait for semantic tokens to return before assuming no brackets should be added
					timeout_ms = 400,
				},
			},
		},
		ghost_text = {
			enabled = false,
			-- Show the ghost text when an item has been selected
			show_with_selection = true,
			-- Show the ghost text when no item has been selected, defaulting to the first item
			show_without_selection = false,
			-- Show the ghost text when the menu is open
			show_with_menu = true,
			-- Show the ghost text when the menu is closed
			show_without_menu = true,
		},

	},

	sources = {
		-- Static list of providers to enable, or a function to dynamically enable/disable providers based on the context
		default = { "lsp", "path", "snippets", "buffer" },

		-- You may also define providers per filetype
		per_filetype = {
			-- optionally inherit from the `default` sources
			-- lua = { inherit_defaults = true, 'lsp', 'path' },
			-- vim = { inherit_defaults = true, 'cmdline' },
		},

		-- Function to use when transforming the items before they're returned for all providers
		-- The default will lower the score for snippets to sort them lower in the list
		transform_items = function(_, items)
			return items
		end,

		-- Minimum number of characters in the keyword to trigger all providers
		-- May also be `function(ctx: blink.cmp.Context): number`
		min_keyword_length = 0,
	},

	snippets = { preset = "default" },

	-- Blink.cmp includes an optional, recommended rust fuzzy matcher,
	-- which automatically downloads a prebuilt binary when enabled.
	--
	-- By default, we use the Lua implementation instead, but you may enable
	-- the rust implementation via `'prefer_rust_with_warning'`
	--
	-- See `:help blink-cmp-config-fuzzy` for more information
	fuzzy = { implementation = "prefer_rust_with_warning" },

	-- Shows a signature help window while you type arguments for a function
	signature = { enabled = true },
})
