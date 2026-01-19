@echo off
REM Per-project wrapper to run mvnw with JDK 17 without changing system-wide JAVA_HOME
setlocal

:: Adjust this path if your JDK 17 is installed elsewhere
set "JAVA_HOME=C:\Users\ph\.jdks\ms-17.0.16"
set "PATH=%JAVA_HOME%\bin;%PATH%"
echo Using JAVA_HOME=%JAVA_HOME%
call .\mvnw.cmd -v
endlocal

