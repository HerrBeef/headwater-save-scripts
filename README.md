# Headwater Save Scripts

Community-contributed save game detection scripts and manifests for the
[Headwater](https://github.com/HerrBeef/headwater) game distribution platform.

## What's Here

| Directory | Contents |
|-----------|----------|
| `scripts/` | Rhai save detection scripts (`.rhai`) |
| `manifests/` | Ludusavi-compatible YAML manifests (`.yml`) |
| `schema/` | Submission format specifications |

## How It Works

Headwater clients (desktop and Android) can discover save file locations
using either:

1. **Rhai scripts** — Sandboxed scripts that use `find_files()`, `home_dir()`,
   `get_env()`, and other APIs to locate save files dynamically.
2. **Ludusavi manifests** — YAML files with placeholder paths like
   `<home>/.config/game/saves/*` that are resolved at runtime.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for detailed guidelines.

### Quick Start

1. Fork this repository
2. Add your script to `scripts/` or manifest to `manifests/`
3. Ensure it follows the [submission format](schema/submission-format.md)
4. Open a pull request

### Script Example (Rhai)

```rhai
// scripts/my-game.rhai
let paths = [];
paths.push(find_files(home_dir() + "/.local/share/MyGame/saves/*"));
paths.push(find_files(xdg_config_dir() + "/MyGame/*.sav"));
paths
```

### Manifest Example (Ludusavi)

```yaml
# manifests/my-game.yml
name: My Game
files:
  - "<home>/.local/share/MyGame/saves/*"
  - "<xdgConfig>/MyGame/*.sav"
  - "<winAppData>/MyGame/saves/*"
```

## Script API Reference

| Function | Description |
|----------|-------------|
| `home_dir()` | User home directory |
| `game_dir()` | Game installation directory |
| `game_name()` | Game display name |
| `game_id()` | Game identifier |
| `xdg_data_dir()` | XDG data directory |
| `xdg_config_dir()` | XDG config directory |
| `get_env(var)` | Read allowlisted environment variable |
| `find_files(pattern)` | Glob search (read-only) |
| `file_exists(path)` | Check if path exists |

## Sandbox Restrictions

Scripts run in a sandboxed environment:

- **Fuel limit**: 100,000 operations (prevents infinite loops)
- **Path restrictions**: Only home + XDG directories accessible
- **Blocked paths**: `/etc`, `/root`, `/proc`, `/sys`, `/dev`, `/boot`
- **Env allowlist**: HOME, USER, XDG_*, APPDATA, LOCALAPPDATA, etc.
- **Max files**: 10,000 per execution

## License

Scripts and manifests in this repository are dedicated to the public domain
under [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/).
