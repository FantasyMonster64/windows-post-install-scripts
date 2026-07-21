$filesArray = @(Mozilla.Firefox,  Valve.Steam,  Notepad++.Notepad++, VideoLAN.VLC, qBittorrent.qBittorrent, RARLab.WinRAR)

foreach ($file in $filesArray) {
    winget install $file --interactive
}

Write-Host "Script executed, all programs installed"