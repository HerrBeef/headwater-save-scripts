// Game: Example Generic Game
// Engine: Custom
// Platforms: Windows, Linux, macOS
// Verified: no
// Author: headwater-team

let paths = [];
let home = home_dir();
let name = game_name();

let linux_patterns = [
    home + "/.local/share/" + name + "/saves/**/*",
    home + "/.config/" + name + "/**/*.sav",
    home + "/." + name + "/saves/**/*",
    home + "/Games/" + name + "/saves/**/*",
];

for pattern in linux_patterns {
    let found = find_files(pattern);
    for p in found {
        paths.push(p);
    }
}

let appdata = get_env("APPDATA");
if appdata != "" {
    let win_patterns = [
        appdata + "/" + name + "/saves/**/*",
        appdata + "/" + name + "/*.sav",
    ];
    for pattern in win_patterns {
        let found = find_files(pattern);
        for p in found {
            paths.push(p);
        }
    }
}

let local_appdata = get_env("LOCALAPPDATA");
if local_appdata != "" {
    let found = find_files(local_appdata + "/" + name + "/saves/**/*");
    for p in found {
        paths.push(p);
    }
}

let mac_patterns = [
    home + "/Library/Application Support/" + name + "/saves/**/*",
    home + "/Documents/" + name + "/saves/**/*",
];

for pattern in mac_patterns {
    let found = find_files(pattern);
    for p in found {
        paths.push(p);
    }
}

paths
