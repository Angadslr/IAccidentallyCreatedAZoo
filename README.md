# 🦁 I Accidentally Created A Zoo

A Roblox game built with Rojo for file-based development and Git version control.

## 🛠 Tech Stack

| Tool | Version | Purpose |
|------|---------|---------|
| **Rojo** | 7.7.1 | Sync files ↔ Roblox Studio |
| **Luau LSP** | 1.71.0 | IntelliSense, linting, go-to-definition |
| **Aftman** | 0.3.0 | Cross-platform toolchain manager |
| **Git** | - | Version control |
| **VS Code** | - | Code editor |

## 📁 Project Structure

```
.
├── game.project.json      # Rojo project manifest
├── aftman.toml            # Managed tools
├── .gitignore
├── src/
│   ├── ServerScriptService/
│   │   └── ServerScripts/     # Server scripts (ServerScriptService)
│   ├── StarterPlayer/
│   │   └── StarterPlayerScripts/
│   │       └── Client/        # Client scripts (StarterPlayerScripts)
│   ├── ReplicatedStorage/
│   │   └── lib/               # Shared libraries
│   ├── StarterGui/            # GUI screens
│   ├── StarterPack/           # Starting tools/weapons
│   └── Workspace/             # Baseplate/map models
└── build/                     # Rojo build output (gitignored)
```

## 🚀 Getting Started

### Prerequisites (already installed)
- **Roblox Studio** — for viewing and editing the game
- **VS Code** with [Rojo extension](https://marketplace.visualstudio.com/items?itemName=evaera.vscode-rojo)
- **Git** — for version control

### Running the game

```bash
# Start the Rojo server (syncs files to Studio in real-time)
rojo serve game.project.json

# Or in watch mode (auto-rebuilds on file changes)
rojo serve game.project.json --watch
```

Then open the generated `.rbxl` file in **Roblox Studio** and press **Play**.

### Installing plugins

The Rojo Studio plugin is already installed at:
```
%LOCALAPPDATA%\Roblox\Plugins\RojoManagedPlugin.rbxm
```

To reinstall:
```bash
rojo plugin install
```

## 📖 How It Works

1. **Edit files** in `src/` using VS Code
2. **Rojo** syncs changes to Roblox Studio in real-time
3. **Luau LSP** provides IntelliSense, linting, and go-to-definition
4. **Git** tracks all your changes for version control

## 🔧 Useful Commands

```bash
# Start Rojo server
rojo serve game.project.json

# Build a .rbxl file
rojo build game.project.json -o build/game.rbxl

# Sync a model from Roblox to files
rojo syncback game.project.json

# Update managed tools
aftman update
```

## 📚 Resources

- [Rojo Documentation](https://rojo.space/docs)
- [Rojo for VS Code](https://github.com/rojo-rbx/vscode-rojo)
- [Luau LSP](https://lumerol.github.io/luau-lsp/)
- [Roblox Creator Documentation](https://create.roblox.com/docs)
