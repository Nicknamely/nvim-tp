local Snacks = require("snacks")

Snacks.toggle.option("number", { name = "Number" }):map("<leader>un")
Snacks.toggle.option("relativenumber", { name = "Relative Number" }):map("<leader>ur")
Snacks.toggle.diagnostics():map("<leader>ud")
Snacks.toggle.zen():map("<leader>uz")
