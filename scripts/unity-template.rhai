// Game: Example Unity Game
// Engine: Unity
// Platforms: Windows, Linux, macOS
// Verified: no
// Author: headwater-team

let paths = [];

let config_dir = xdg_config_dir();
let unity_config = find_files(config_dir + "/unity3d/*/" + game_name() + "/**/*");
for p in unity_config {
    paths.push(p);
}

let data_dir = xdg_data_dir();
let unity_data = find_files(data_dir + "/" + game_name() + "/saves/**/*");
for p in unity_data {
    paths.push(p);
}

let local_appdata = get_env("LOCALAPPDATA");
if local_appdata != "" {
    let win_saves = find_files(local_appdata + "Low/*/" + game_name() + "/**/*");
    for p in win_saves {
        paths.push(p);
    }
}

let home = home_dir();
let mac_saves = find_files(home + "/Library/Application Support/unity.*." + game_name() + "/**/*");
for p in mac_saves {
    paths.push(p);
}

paths
