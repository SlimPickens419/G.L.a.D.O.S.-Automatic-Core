 @echo off
 echo cleaning up, please wait......
 del /f /s /q %systemdrive%\*.tmp
 del /f /s /q %systemdrive%\*._mp
 del /f /s /q %systemdrive%\*.log
 del /f /s /q %systemdrive%\*.gid
 del /f /s /q %systemdrive%\*.chk
 del /f /s /q %systemdrive%\*.old
 del /f /s /q %systemdrive%\recycled\*.*
 del /f /s /q %windir%\*.bak
 del /f /s /q %windir%\prefetch\*.*
 rd /s /q %windir%\temp & md %windir%\temp
 del /f /q %userprofile%\cookies\*.*
 del /f /q %userprofile%\recent\*.*
 del /f /s /q "%userprofile%\Local Settings\Temporary Internet Files\*.*"
 del /f /s /q "%userprofile%\Local Settings\Temp\*.*"
 del /f /s /q "%userprofile%\recent\*.*"
 echo clean up finished
 echo. & pause
 @echo off
 ::Written by Samontech
 ::Determine which version of Windows is installed
 ::Set Variable Version to unknown
 SET Version=Unknown
 VER | FINDSTR /IL “5.0” > NUL
 IF %ERRORLEVEL% EQU 0 SET Version=”Windows 2000″
 VER | FINDSTR /IL “5.1.” > NUL
 IF %ERRORLEVEL% EQU 0 SET Version=”Windows XP”
 VER | FINDSTR /IL “5.2.” > NUL
 IF %ERRORLEVEL% EQU 0 SET Version=”Windows 2003″
 VER | FINDSTR /IL “6.0.” > NUL
 IF %ERRORLEVEL% EQU 0 SET Version=”Windows Vista”
 VER | FINDSTR /IL “6.1.” > NUL
 IF %ERRORLEVEL% EQU 0 SET Version=”Windows 7″
 VER | FINDSTR /IL “6.2.” > NUL
 IF %ERRORLEVEL% EQU 0 SET Version=”Windows 8″
 VER | FINDSTR /IL “6.3.” > NUL
 IF %ERRORLEVEL% EQU 0 SET Version=”Windows 8.1″
 ECHO The version of Windows found is %VERSION%
 IF %VERSION% == “Windows XP” GOTO XP
 IF %VERSION% == “Windows 2000″ GOTO XP
 IF %VERSION% == “Windows 2003″ GOTO XP
 IF %VERSION% == “Windows Vista” GOTO WIN7
 IF %VERSION% == “Windows 7″ GOTO WIN7
 IF %VERSION% == “Windows 8″ GOTO WIN7
 IF %VERSION% == “Windows 8.1″ GOTO WIN7
 ::If no versions are found go to UNKNOWN
 GOTO UNKNOWN
 :WIN7
 ECHO WIN7 script to execute
 cd /D C:\users
 ECHO Clean Temp Folder
 for /D %%a in (*.*) do DEL /F /S /Q “%%a\AppData\Local\Temp\*.*”
 for /D %%a in (*.*) do FOR /D %%b IN (“%%a\AppData\Local\Temp\*.*”) DO RMDIR /S /Q “%%b”
 ECHO Clean IE Cache
 for /D %%a in (*.*) do DEL /F /S /Q “%%a\AppData\Local\Microsoft\Windows\Temporary Internet Files\*.*”
 for /D %%a in (*.*) do FOR /D %%b IN (“%%a\AppData\Local\Microsoft\Windows\Temporary Internet Files\*.*”) DO RMDIR /S /Q “%%b”
 ECHO Clean JAVA Cache
 for /D %%a in (*.*) do DEL /F /S /Q “%%a\AppData\LocalLow\Sun\Java\Deployment\cache\*.*”
 for /D %%a in (*.*) do FOR /D %%b IN (“%%a\AppData\LocalLow\Sun\Java\Deployment\cache\*.*”) DO RMDIR /S /Q “%%b”
 GOTO FINISH
 :XP
 ECHO XP script to execute
 cd /D “C:\Documents and Settings”
 ECHO Clean Temp Folder
 for /D %%a in (*.*) do DEL /F /S /Q “%%a\Local Settings\Temp\*.*”
 for /D %%a in (*.*) do FOR /D %%b IN (“%%a\Local Settings\Temp\*.*”) DO RMDIR /S /Q “%%b”
 ECHO Clean IE Cache
 for /D %%a in (*.*) do DEL /F /S /Q “%%a\Local Settings\Temporary Internet Files\*.*”
 for /D %%a in (*.*) do FOR /D %%b IN (“%%a\Local Settings\Temporary Internet Files\*.*”) DO RMDIR /S /Q “%%b”
 ECHO Clean JAVA Cache
 for /D %%a in (*.*) do DEL /F /S /Q “%%a\Application Data\Sun\Java\Deployment\cache\*.*”
 for /D %%a in (*.*) do FOR /D %%b IN (“%%a\Application Data\Sun\Java\Deployment\cache\*.*”) DO RMDIR /S /Q “%%b”
 GOTO FINISH
 :FINISH
 ECHO Temporary files successfully deleted
 GOTO END
 :UNKNOWN
 ECHO Operating System Unknown
:END 