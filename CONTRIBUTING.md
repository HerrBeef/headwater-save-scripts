# Contributing to Headwater Save Scripts

Thank you for contributing save game detection scripts and manifests!

## Before You Start

1. Check if a script/manifest already exists for your game
2. Test your script locally using the Headwater desktop client
3. Ensure your submission follows the format guidelines below

## Submission Format

### Rhai Scripts (`scripts/`)

Files must be named `<game-slug>.rhai` where `<game-slug>` is a lowercase,
hyphenated version of the game name (e.g., `baldurs-gate-3.rhai`).

**Required header comment:**
```rhai
// Game: Full Game Name
// Engine: Unity / Unreal / GameMaker / Custom / Unknown
// Platforms: Windows, Linux, macOS
// Verified: yes / no
// Author: your-github-username
```

**Script requirements:**
- Must return an array of absolute path strings
- Must handle the case where no files are found (return empty array)
- Must not access paths outside home + XDG directories
- Must complete within the fuel limit (100,000 operations)

### Ludusavi Manifests (`manifests/`)

Files must be named `<game-slug>.yml`.

**Required fields:**
```yaml
name: Full Game Name
files:
  - "<placeholder>/path/to/saves/*"
```

**Supported placeholders:**
| Placeholder | Description |
|-------------|-------------|
| `<home>` | User home directory |
| `<xdgData>` | XDG data directory |
| `<xdgConfig>` | XDG config directory |
| `<winAppData>` | Windows AppData (maps to XDG config on Linux) |
| `<winLocalAppData>` | Windows LocalAppData (maps to XDG data on Linux) |
| `<winDocuments>` | Documents folder |
| `<game>` | Sanitized game name |
| `<root>` | Game installation directory |
| `<base>` | `<root>/<game>` shorthand |
| `<storeUserId>` | Store user ID (becomes `*` wildcard) |
| `<osUserName>` | OS username |

## Testing Your Submission

### Using the Desktop Client

1. Open Headwater desktop client
2. Navigate to the game's detail page
3. Click "Saves" button
4. Use the script/manifest in the backup dialog
5. Verify files are detected correctly

## Pull Request Guidelines

1. **One game per PR** — keeps review manageable
2. **Include verification status** — have you tested this on a real installation?
3. **Describe the save locations** — help reviewers understand what the script does
4. **Respond to feedback** — maintainers may suggest improvements
