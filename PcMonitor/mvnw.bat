@REM Maven Wrapper for Windows
@REM This batch file will download and cache Maven if not available
@echo off

setlocal enabledelayedexpansion

set "MAVEN_VERSION=3.9.6"
set "MAVEN_HOME=%USERPROFILE%\.m2\wrapper"
set "MAVEN_URL=https://archive.apache.org/dist/maven/maven-3/3.9.6/binaries/apache-maven-3.9.6-bin.zip"

if not exist "%MAVEN_HOME%" (
    echo Downloading Maven %MAVEN_VERSION%...
    mkdir "%MAVEN_HOME%"
    
    REM Note: This requires PowerShell. For production, consider using a proper Maven wrapper JAR
    powershell -Command "(New-Object System.Net.ServicePointManager).SecurityProtocol = [System.Net.SecurityProtocolType]::Tls12; (New-Object System.Net.WebClient).DownloadFile('%MAVEN_URL%', '%temp%\maven.zip'); Expand-Archive -Path '%temp%\maven.zip' -DestinationPath '%MAVEN_HOME%' -Force; Move-Item '%MAVEN_HOME%\apache-maven-3.9.6\*' '%MAVEN_HOME%' -Force; Remove-Item '%MAVEN_HOME%\apache-maven-3.9.6' -Force"
)

set "MAVEN_BIN=%MAVEN_HOME%\bin\mvn.cmd"

if not exist "%MAVEN_BIN%" (
    echo Maven installation failed. Please install Maven manually from https://maven.apache.org/
    exit /b 1
)

"%MAVEN_BIN%" %*

endlocal
