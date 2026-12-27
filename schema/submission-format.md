# Submission Format Specification

## Rhai Script Format

### File Naming
- Pattern: `<game-slug>.rhai`
- Example: `baldurs-gate-3.rhai`, `stardew-valley.rhai`

### Required Header
```rhai
// Game: <full game name>
// Engine: <Unity|Unreal|GameMaker|Ren'Py|Custom|Unknown>
// Platforms: <comma-separated: Windows, Linux, macOS>
// Verified: <yes|no>
// Author: <github-username>
```

### Available API Functions
| Function | Return Type | Description |
|----------|-------------|-------------|
| `home_dir()` | `string` | User home directory |
| `game_dir()` | `string` | Game installation directory |
| `game_name()` | `string` | Game display name |
| `game_id()` | `string` | Game identifier |
| `xdg_data_dir()` | `string` | XDG data directory |
| `xdg_config_dir()` | `string` | XDG config directory |
| `get_env(var)` | `string` | Environment variable (allowlist only) |
| `find_files(pattern)` | `array` | Glob search results |
| `file_exists(path)` | `bool` | Path existence check |

### Allowlisted Environment Variables
`HOME`, `USER`, `XDG_DATA_HOME`, `XDG_CONFIG_HOME`, `XDG_CACHE_HOME`,
`APPDATA`, `LOCALAPPDATA`, `PROGRAMDATA`, `USERPROFILE`

## Ludusavi Manifest Format

### YAML Structure
```yaml
name: Full Game Name
files:
  - "<placeholder>/path/pattern/*"
```

### Supported Placeholders
| Placeholder | Linux Equivalent | Windows Equivalent |
|-------------|-----------------|-------------------|
| `<home>` | `~` | `%USERPROFILE%` |
| `<xdgData>` | `~/.local/share` | N/A |
| `<xdgConfig>` | `~/.config` | N/A |
| `<winAppData>` | `~/.config` | `%APPDATA%` |
| `<winLocalAppData>` | `~/.local/share` | `%LOCALAPPDATA%` |
| `<winDocuments>` | `~/Documents` | `%USERPROFILE%\Documents` |
| `<game>` | Sanitized game name | Sanitized game name |
| `<root>` | Game install dir | Game install dir |
| `<storeUserId>` | `*` (wildcard) | `*` (wildcard) |
| `<osUserName>` | `whoami` | `%USERNAME%` |
