vim.pack.add({ "https://github.com/folke/snacks.nvim" })

local Snacks = require("snacks")

Snacks.setup({

	bigfile = { enabled = true },
	indent = { enabled = true },
  input={enabled = true},
	toggle = { map = Snacks.keymap.set },

	picker = {
		enabled = true,
		sources = {
			explorer = {
				replace_netrw = false,
				layout = {
					layout = {
						position = "right",
					},
				},
			},
			projects = {
				dev = { "~/Projects" },
				confirm = function(picker, item)
					picker:close()

					if not item then
						return
					end

					vim.fn.chdir(item.file)
					require("persistence").load()
				end,
				max_depth = 3,
				patterns = {
					-- Version control
					".git",
					"_darcs",
					".hg",
					".bzr",
					".svn",

					-- General
					"Makefile",
					"justfile",
					"Taskfile.yml",

					-- Java / JVM
					"pom.xml",
					"build.gradle",
					"build.gradle.kts",
					"settings.gradle",
					"settings.gradle.kts",

					-- JavaScript / TypeScript
					"package.json",
					"pnpm-workspace.yaml",
					"lerna.json",

					-- Python
					"pyproject.toml",
					"setup.py",
					"Pipfile",
					"requirements.txt",

					-- Rust
					"Cargo.toml",

					-- Go
					"go.mod",

					-- Ruby
					"Gemfile",

					-- PHP
					"composer.json",

					-- Lua / Neovim
					".nvimrc.lua",

					-- Environment / tooling
					"mise.toml",
					".tool-versions",
					"flake.nix",
					"shell.nix",

					-- Containers
					"Containerfile",
					"Dockerfile",
					"compose.yaml",
					"docker-compose.yml",
				},
				filter = {
					paths = {
						["~/Projects/.archive/"] = false,
					},
				},
			},
		},
	},

	notifier = { enabled = true },
	quickfile = { enabled = true },
	scope = { enabled = true },
	words = { enabled = true },

	dashboard = { enabled = false },
	explorer = { enabled = true, replace_netrw = false },
	statuscolumn = { enabled = false },
	scroll = { enabled = false },
})

