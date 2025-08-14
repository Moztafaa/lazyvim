# Auto-Format on Save Configuration

## ✅ What's Been Configured

Your LazyVim setup now has comprehensive auto-formatting on save configured using **Conform.nvim**:

### 🎯 **Auto-Format on Save Features**
- **✅ Automatic formatting** when you save any file (`:w`)
- **✅ C# formatting** using CSharpier
- **✅ Multiple language support** (JavaScript, TypeScript, Python, Lua, etc.)
- **✅ Smart formatting** - won't format files that are too large (>1MB)
- **✅ Fallback to LSP** if dedicated formatter isn't available
- **✅ Error handling** with timeout protection

### 📁 **Supported File Types**

| Language | Formatter | Auto-Install |
|----------|-----------|--------------|
| **C#** | CSharpier | ✅ |
| JavaScript/TypeScript | Prettier | ✅ |
| HTML/CSS | Prettier | ✅ |
| JSON/YAML | Prettier | ✅ |
| Markdown | Prettier | ✅ |
| Lua | Stylua | ✅ |
| Python | Black + isort | ✅ |
| Rust | rustfmt | ✅ |
| Go | gofumpt + goimports | ✅ |
| Shell Scripts | shfmt | ✅ |
| XML | xmlformat | ✅ |

## 🎮 **How to Use**

### Automatic Formatting
1. **Open any supported file** (e.g., `nvim Test.cs`)
2. **Make some changes**
3. **Save the file** (`:w` or `<Ctrl-s>`)
4. **✨ File is automatically formatted!**

### Manual Formatting
- **Format current buffer**: `<leader>cf` (in normal or visual mode)
- **Format with range**: Select text in visual mode, then `<leader>cf`
- **Format command**: `:Format` (works with ranges too)
- **Format injected code**: `<leader>cF` (for code blocks in markdown, etc.)

### Check Configuration
- **View formatters**: `:ConformInfo`
- **Check Mason tools**: `:Mason`
- **Test formatting**: `:Format`

## ⚙️ **Configuration Details**

### Format on Save Behavior
```lua
-- Auto-formats on save with these conditions:
-- ✅ File size < 1MB
-- ✅ Supported file type
-- ✅ 3-second timeout
-- ✅ Fallback to LSP if no formatter
-- ❌ Disabled for C/C++ files (by default)
```

### C# Specific Configuration
```lua
-- CSharpier configuration:
-- ✅ Uses dotnet-csharpier command
-- ✅ Automatically finds .csproj/.sln directory
-- ✅ Respects EditorConfig settings
-- ✅ 3-second timeout protection
```

## 🔧 **Customization**

### Disable Auto-Format for Specific Files
Add to your configuration:
```lua
-- In conform.lua, modify format_on_save function:
local disable_filetypes = { c = true, cpp = true, java = true }
```

### Add New Languages
```lua
-- In conform.lua, add to formatters_by_ft:
formatters_by_ft = {
  php = { "php_cs_fixer" },
  dart = { "dart_format" },
  -- ... etc
}
```

### Adjust Timeout
```lua
-- In conform.lua, modify timeout_ms:
format_on_save = function(bufnr)
  return {
    timeout_ms = 5000, -- 5 seconds instead of 3
    lsp_format = "fallback",
  }
end
```

## 🚨 **Troubleshooting**

### If formatting doesn't work:
1. **Check if formatter is installed**:
   ```bash
   :Mason
   # Look for your formatter (e.g., csharpier, prettier, stylua)
   ```

2. **Verify formatter configuration**:
   ```bash
   :ConformInfo
   # Shows available formatters and their status
   ```

3. **Test CSharpier manually**:
   ```bash
   dotnet-csharpier --version
   # Should show version 0.29.2
   ```

4. **Check for errors**:
   ```bash
   :messages
   # Shows any error messages
   ```

### If formatting is too slow:
- The timeout is set to 3 seconds by default
- Large files (>1MB) are automatically skipped
- You can adjust the timeout in the configuration

### If you want to disable auto-format temporarily:
```lua
-- Add this to disable auto-format for current session:
vim.g.disable_autoformat = true

-- Re-enable:
vim.g.disable_autoformat = false
```

## 📋 **File Structure**

```
nvim/
├── lua/
│   └── plugins/
│       ├── conform.lua              # Main auto-format configuration
│       ├── mason-formatters.lua     # Auto-install formatters
│       ├── csharp.lua               # C#-specific settings
│       └── treesitter-windows.lua   # Windows treesitter fixes
├── init.lua                         # PowerShell shell config
└── AUTO_FORMAT_GUIDE.md            # This guide
```

## ✅ **Current Status**

- ✅ **Auto-format on save** is active (handled by LazyVim automatically)
- ✅ **CSharpier** configured for C# files  
- ✅ **Multiple languages** supported
- ✅ **Mason integration** for auto-installing formatters
- ✅ **Error handling** and timeout protection
- ✅ **LazyVim native integration** - uses LazyVim's format-on-save system
- ✅ **No configuration conflicts** with LazyVim defaults

## 🎯 **Next Steps**

1. **Test it out**: Open `Test.cs` and save it to see auto-formatting in action
2. **Install more formatters**: Run `:Mason` to install formatters for other languages
3. **Customize as needed**: Modify `conform.lua` to add/remove supported languages

Your auto-format on save setup is ready! 🚀
