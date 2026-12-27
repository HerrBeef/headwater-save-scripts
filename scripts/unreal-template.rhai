// Game: Example Unreal Engine Game
// Engine: Unreal
// Platforms: Windows, Linux
// Verified: no
// Author: headwater-team

let paths = [];
let home = home_dir();

let local_appdata = get_env("LOCALAPPDATA");
if local_appdata != "" {
    let win_saves = find_files(local_appdata + "/" + game_name() + "/Saved/SaveGames/**/*");
    for p in win_saves {
        paths.push(p);
    }
    let win_config = find_files(local_appdata + "/" + game_name() + "/Saved/Config/**/*");
    for p in win_config {
        paths.push(p);
    }
}

let data_dir = xdg_data_dir();
let linux_saves = find_files(data_dir + "/" + game_name() + "/Saved/SaveGames/**/*");
for p in linux_saves {
    paths.push(p);
}

let linux_alt = find_files(home + "/.local/share/" + game_name() + "/Saved/**/*");
for p in linux_alt {
    paths.push(p);
}

paths
