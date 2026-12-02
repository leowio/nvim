# Agent Instructions for Neovim Configuration (LazyVim)

This repository contains a Neovim configuration based on [LazyVim](https://www.lazyvim.org/) ([GitHub](https://github.com/LazyVim/LazyVim)). It follows standard Lua and Neovim development practices.

## 🛠 Build, Lint, and Test

### Formatting and Linting
- **StyLua**: Used for Lua formatting.
  - Format all files: `stylua .`
  - Ensure `stylua.toml` is respected (2 spaces, 120 column width).
- **LSP**: The configuration uses `lua_ls` for diagnostics.
- **Lint**: `nvim-lint` is installed.

### Verification
- **Health Check**: Run `nvim --headless "+checkhealth" +qa` to verify the configuration and dependencies.
- **Startup Test**: Run `nvim --headless +qa` to ensure the configuration loads without errors.

### Testing
- No formal test suite is currently implemented. If adding tests, use `plenary.test_directory`.
- To run a single test file (if using Plenary): `nvim --headless -c "PlenaryBustedFile path/to/file_spec.lua"`

## 🎨 Code Style and Conventions

### General Lua Style
- **Indentation**: 2 spaces.
- **Naming**:
  - Variables and functions: `snake_case`.
  - Constants: `SCREAMING_SNAKE_CASE` (rarely used in config).
  - Modules: `snake_case`.
- **Booleans**: Use explicit comparisons if necessary, but `if variable then` is preferred for truthiness.

### Common Configuration Tasks

#### Adding/Modifying Options
- Global options should be added to `lua/config/options.lua` using `vim.opt`.
- Example: `vim.opt.relativenumber = true`.

#### Custom Keymaps
- Add custom keybindings to `lua/config/keymaps.lua`.
- Use `vim.keymap.set(mode, lhs, rhs, opts)`.
- Prefer descriptive labels for `which-key` integration.

#### Autocommands
- Define custom autocommands in `lua/config/autocmds.lua`.
- Use `vim.api.nvim_create_autocmd` and group them using `vim.api.nvim_create_augroup`.

### Neovim/LazyVim Structure
- **Core Config**: Located in `lua/config/`.
  - `options.lua`: Global vim options (`vim.opt`).
  - `keymaps.lua`: Custom keybindings.
  - `autocmds.lua`: Custom autocommands.
  - `lazy.lua`: Lazy.nvim bootstrap and plugin loading.
- **Plugins**: Located in `lua/plugins/`.
  - Each file should return a plugin specification (or a list of them).
  - Prefer using `opts` to extend/override default plugin configurations.
  - Use `import` in `lua/config/lazy.lua` to load these directories.

### Plugin Customization Patterns

#### Extending Default Config
When modifying a plugin that LazyVim already provides, match the plugin name and use `opts` to merge changes.
```lua
return {
  {
    "nvim-telescope/telescope.nvim",
    opts = {
      defaults = {
        layout_strategy = "horizontal",
      },
    },
  },
}
```

#### Full Configuration Override
Use the `config` function if you need full control over the plugin initialization.
```lua
return {
  {
    "some-plugin",
    config = function(_, opts)
      require("some-plugin").setup(opts)
      -- custom logic here
    end,
  },
}
```

### Imports and Dependencies
- Use `require("module")` for internal modules.
- Plugin dependencies should be declared in the plugin spec using the `dependencies` key.
- Avoid global variables. Use local variables or return tables from modules.

### Error Handling
- Use `pcall` (protected call) when calling functions that might fail, especially when interacting with external plugins or system commands.
- Provide meaningful messages when a configuration fails to load.

### Best Practices
- **Lazy Loading**: Ensure plugins are lazy-loaded whenever possible to keep startup time low. LazyVim handles much of this, but be mindful when adding new plugins.
- **Compatibility**: Prefer `vim.uv` over `vim.loop` for Neovim 0.10+ compatibility.
- **Documentation**: Use LDoc/Emmet style comments for function documentation if complex logic is involved.

## 📦 Plugin Management (Lazy.nvim)
- Adding a plugin: Create a new file in `lua/plugins/` or add to an existing one.
- Disabling a plugin: Use `enabled = false` in the plugin spec.
- Overriding LazyVim defaults: Match the plugin name in `lua/plugins/` and provide the desired `opts` or `config`.

## 🚀 Recommended Workflow for Agents
1. **Analyze**: Check `lua/config/lazy.lua` to see how plugins are structured.
2. **Modify**: Apply changes to the relevant file in `lua/config/` or `lua/plugins/`.
3. **Verify**: Run `nvim --headless +qa` to ensure no syntax errors or immediate crashes.
4. **Health**: Run `checkhealth` if system-level dependencies (like LSP servers) are changed.
