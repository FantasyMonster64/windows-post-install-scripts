$filesArray = @('Mozilla.Firefox',  'Valve.Steam',  'Notepad++.Notepad++', 'VideoLAN.VLC', 'qBittorrent.qBittorrent', 'RARLab.WinRAR')

foreach ($file in $filesArray) {
    winget install $file --silent --accept-source-agreements --accept-package-agreements
}
