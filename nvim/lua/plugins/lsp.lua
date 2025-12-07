local capabilities = require('cmp_nvim_lsp').default_capabilities()

-- Pfad zu OmniSharp.exe
local omnisharp_path = "C:/tools/omnisharp/OmniSharp.exe"

-- Server starten
vim.lsp.start({
  name = "omnisharp",
  cmd = { omnisharp_path },
  capabilities = capabilities,
  settings = {
    omnisharp = {
      enable_roslyn_analyzers = true,
      organize_imports_on_format = true,
      enable_import_completion = true,
      sdk_include_prereleases = true,
    }
  }
})

