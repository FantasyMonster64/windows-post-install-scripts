@echo off
echo Enabling Windows Updates...

net start wuauserv
sc config wuauserv start= auto

echo Windows Updates Enabled.
pause