@echo off


:: BatchGotAdmin
:-------------------------------------
REM  --> Check for permissions
    IF "%PROCESSOR_ARCHITECTURE%" EQU "amd64" (
>nul 2>&1 "%SYSTEMROOT%\SysWOW64\cacls.exe" "%SYSTEMROOT%\SysWOW64\config\system"
) ELSE (
>nul 2>&1 "%SYSTEMROOT%\system32\cacls.exe" "%SYSTEMROOT%\system32\config\system"
)

REM --> If error flag set, we do not have admin.
if '%errorlevel%' NEQ '0' (
    echo Requesting administrative privileges...
    goto UACPrompt
) else ( goto gotAdmin )

:UACPrompt
    echo Set UAC = CreateObject^("Shell.Application"^) > "%temp%\getadmin.vbs"
    set params= %*
    echo UAC.ShellExecute "cmd.exe", "/c ""%~s0"" %params:"=""%", "", "runas", 1 >> "%temp%\getadmin.vbs"

    "%temp%\getadmin.vbs"
    del "%temp%\getadmin.vbs"
    exit /B

:gotAdmin
    pushd "%CD%"
    CD /D "%~dp0"
:--------------------------------------

rem Load secrets
for /F "delims== tokens=1,* eol=#" %%i in (.creds) do set %%i=%%~j

rem Gen OTP
for /f %%i in ('t2otp %TOTP%') do set otp=%%i

echo %PASSWORD%>"%~dp0"tmp.txt
echo %otp%>>"%~dp0"tmp.txt
"C:\Program Files\OpenConnect\openconnect.exe" https://sslvpn.ethz.ch -g student-net -u %USERNAME%@student-net.ethz.ch --passwd-on-stdin --useragent=AnyConnect --no-external-auth < "%~dp0"tmp.txt
del "%~dp0"tmp.txt

