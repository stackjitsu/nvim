local jdtls = require("jdtls")
local mason_path = vim.fn.stdpath("data") .. "/mason/packages"

local root_dir = vim.fn.getcwd()

local workspace_dir = vim.fn.stdpath("data") .. "/jdtls-workspace/"
  .. vim.fn.fnamemodify(root_dir, ":p:h:t")

local launcher_jar = vim.fn.glob(mason_path .. "/jdtls/plugins/org.eclipse.equinox.launcher_*.jar")
if launcher_jar == "" then
  vim.notify("jdtls launcher jar not found", vim.log.levels.ERROR)
  return
end

local lombok_path = mason_path .. "/jdtls/lombok.jar"
local config_path = mason_path .. "/jdtls/config_linux"

local cmd = {
  "java",
  "-Declipse.application=org.eclipse.jdt.ls.core.id1",
  "-Dosgi.bundles.defaultStartLevel=4",
  "-Declipse.product=org.eclipse.jdt.ls.core.product",
  "-Dlog.protocol=true",
  "-Dlog.level=ALL",
  "-Xms1g",
  "--add-modules=ALL-SYSTEM",
  "--add-opens", "java.base/java.util=ALL-UNNAMED",
  "--add-opens", "java.base/java.lang=ALL-UNNAMED",
}

if vim.fn.filereadable(lombok_path) == 1 then
  vim.list_extend(cmd, { "-javaagent:" .. lombok_path, "-Xbootclasspath/a:" .. lombok_path })
end

vim.list_extend(cmd, {
  "-jar", launcher_jar,
  "-configuration", config_path,
  "-data", workspace_dir,
})

local bundles = {}
local function add_bundles(dir)
  local files = vim.fn.glob(dir .. "/*.jar", false, true)
  for _, jar in ipairs(files) do
    table.insert(bundles, jar)
  end
end

local debug_adapter_dir = mason_path .. "/java-debug-adapter/extension/server"
if vim.fn.isdirectory(debug_adapter_dir) == 1 then
  add_bundles(debug_adapter_dir)
end

local test_adapter_dir = mason_path .. "/java-test/extension/server"
if vim.fn.isdirectory(test_adapter_dir) == 1 then
  add_bundles(test_adapter_dir)
end

-- Also add jdtls bundles for debug support
local jdtls_plugins_dir = mason_path .. "/jdtls/plugins"
if vim.fn.isdirectory(jdtls_plugins_dir) == 1 then
  local debug_jars = vim.fn.glob(jdtls_plugins_dir .. "/*debug*.jar", false, true)
  for _, jar in ipairs(debug_jars) do
    table.insert(bundles, jar)
  end
end

local config = {
  cmd = cmd,
  root_dir = root_dir,
  settings = {
    java = {
      signatureHelp = { enabled = true },
      contentProvider = { preferred = "fernflower" },
      completion = {
        favoriteStaticMembers = {
          "org.hamcrest.MatcherAssert.assertThat",
          "org.hamcrest.Matchers.*",
          "org.hamcrest.CoreMatchers.*",
          "org.junit.jupiter.api.Assertions.*",
          "java.util.Objects.requireNonNull",
          "java.util.Objects.requireNonNullElse",
          "org.mockito.Mockito.*",
        },
        filteredTypes = {
          "com.sun.*",
          "io.micrometer.shaded.*",
          "java.awt.*",
          "jdk.*", "sun.*",
        },
      },
      sources = {
        organizeImports = {
          starThreshold = 9999,
          staticStarThreshold = 9999,
        },
      },
      codeGeneration = {
        toString = {
          template = "${object.className}{${member.name()}=${member.value}, ${otherMembers}}",
        },
        useBlocks = true,
      },
      eclipse = {
        downloadSources = true,
      },
      configuration = {
        updateBuildConfiguration = "interactive",
        runtimes = {},
      },
      inlayHints = {
        parameterNames = { enabled = "all" },
      },
    },
  },
  init_options = {
    bundles = bundles,
  },
  on_attach = function(client, bufnr)
    local opts = { buffer = bufnr }

    vim.keymap.set("n", "<leader>co", jdtls.organize_imports, opts)
    vim.keymap.set("n", "<leader>cv", jdtls.extract_variable, opts)
    vim.keymap.set("v", "<leader>cm", jdtls.extract_method, opts)
    vim.keymap.set("n", "<leader>cc", jdtls.extract_constant, opts)
    vim.keymap.set("v", "<leader>cf", jdtls.extract_field, opts)
    vim.keymap.set("n", "<leader>gt", jdtls.super_implementation, opts)

    vim.keymap.set("n", "<leader>jv", function()
      jdtls.compile_workspace(true)
    end, opts)

    vim.keymap.set("n", "<leader>ju", function()
      jdtls.update_project_config()
    end, opts)

    local ok, dap = pcall(require, "dap")
    if ok then
      jdtls.setup_dap({ hotcodereplace = "auto" })
      jdtls.setup_dap_main_class_configs()
    end
  end,
}

jdtls.start_or_attach(config)
