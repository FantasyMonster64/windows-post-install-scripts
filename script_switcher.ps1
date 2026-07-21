# ПРОВЕКРКА НА ПРАВА АДМИНА (И ЗАПУСК С ОБХОДОМ -ExecutionPolicy)
if (!([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) { 
    Start-Process powershell.exe "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs; exit 
}

Write-Host "Choice File: "

$relative_folder = "\scripts"
$absolute_path = $PSScriptRoot + $relative_folder

$items = Get-ChildItem -Path $absolute_path

[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
[Console]::InputEncoding  = [System.Text.Encoding]::UTF8


$files_list = $items.Name
$len = $items.Count - 1

for ($i = 0; $i -le $len; $i++) {
    $item = $items[$i]
    Write-Host "$($i): $($item.Name)"
}

# byte - uint8_t
[byte]$choice = Read-Host "Your choice"

# '-gt' == '>'
if ($choice -gt $len) {
    throw "incorrect int value"
}

$choiced_file = $files_list[$choice]
$res = $absolute_path + '\' + $choiced_file
Write-Host  "`"$res`""

# Проверка существования файла
if (-Not (Test-Path $res)) {
    throw "File does not exist: $res"
}

# "`"$res`"" - для корректной обработки пробелов (если есть )
Start-Process powershell -ArgumentList '-NoExit', '-File',  "`"$res`"" -Verb RunAs 