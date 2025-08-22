@echo off
echo Clearing app history, disabling tracking, and enhancing privacy...
echo.

:: Clear Recent Files and Programs
echo Clearing recent files and programs...
del /f /q "%APPDATA%\Microsoft\Windows\Recent\*"
del /f /q "%APPDATA%\Microsoft\Windows\Recent\AutomaticDestinations\*"
del /f /q "%APPDATA%\Microsoft\Windows\Recent\CustomDestinations\*"
del /f /q "%APPDATA%\Microsoft\Windows\Recent\Documents\*"

:: Clear Windows Event Logs (logs user activity)
echo Clearing event logs...
wevtutil cl Security
wevtutil cl System
wevtutil cl Application

:: Clear temporary files
echo Clearing temp files...
del /f /q "%TEMP%\*"
del /f /q "C:\Windows\Temp\*"

:: Clear Internet Explorer/Edge history
echo Clearing browser history...
RunDll32.exe InetCpl.cpl,ClearMyTracksByProcess 255

:: Clear Windows Store cache
echo Resetting Windows Store cache...
wsreset.exe

:: Clear User's Recent Apps History (Taskbar and Start Menu)
echo Clearing recent apps history...
del /f /q "%APPDATA%\Microsoft\Windows\Recent\*"
del /f /q "%USERPROFILE%\AppData\Local\Microsoft\Windows\WebCache\*"

:: Disable Tracking Features (Cortana, Timeline, etc.)
echo Disabling tracking and activity history...
REG ADD "HKCU\Software\Microsoft\Windows\CurrentVersion\Privacy" /v "ActivityHistoryEnabled" /t REG_DWORD /d 0 /f
REG ADD "HKCU\Software\Microsoft\Windows\CurrentVersion\Privacy" /v "TailoredExperiencesEnabled" /t REG_DWORD /d 0 /f
REG ADD "HKCU\Software\Microsoft\Windows\CurrentVersion\Search" /v "CortanaConsent" /t REG_DWORD /d 0 /f
REG ADD "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ShowRecentDocs" /t REG_DWORD /d 0 /f
REG ADD "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_TrackDocs" /t REG_DWORD /d 0 /f

:: Disable Location Tracking
echo Disabling location tracking...
REG ADD "HKCU\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\location" /v "Value" /t REG_DWORD /d 0 /f

:: Disable Activity History Sync (if you have linked accounts)
echo Disabling activity history sync...
REG ADD "HKCU\Software\Microsoft\Windows\CurrentVersion\SyncManager" /v "DisableSync" /t REG_DWORD /d 1 /f

:: Disable Telemetry (if applicable)
echo Disabling telemetry...
REG ADD "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d 0 /f

:: Disable Cortana
echo Disabling Cortana...
REG ADD "HKCU\Software\Microsoft\Windows\CurrentVersion\Search" /v "CortanaEnabled" /t REG_DWORD /d 0 /f

echo.
echo All activity history has been cleared, and tracking features are disabled.
pause
exit
