@echo off
echo Disabling Windows Updates...

net stop wuauserv
sc config wuauserv start= disabled

echo Windows Updates Disabled.
pause