@echo off
cls
title HMI Simulation with OpenGL
echo ============================================================
echo This program will compile HMI_Simulation_OpenGL, press any key to start:
echo ============================================================
pause
echo ============================================================
echo Compile begining ...
echo ============================================================
echo Cleaning project ...
del ".\Release\*.*" /f /q
del ".\Exe\*.*" /f /q
set PATH=C:\BCC102\bin;
set EXENAME=OpenGL_HMI
echo ============================================================
echo Compiling main.c ...
bcc32c -c -o.\Release\main ./Source/main.c
echo ============================================================
echo Linking ...
bcc32c -e.\Exe\%EXENAME% @ProjectTree.txt
echo ============================================================
echo Copying files ...
copy .\Source\3.hw\libs\glut32.dll .\Exe\
copy .\Source\3.hw\libs\click.wav .\Exe\
echo ============================================================
echo Compile finished.
echo ============================================================
echo Cleaning project ...
del ".\Release\*.*" /f /q
del ".\Exe\*.tds" /f /q
echo ============================================================
echo Starting simulation ...
echo ============================================================
pause
echo ============================================================
if exist .\Exe\%EXENAME%.exe (
    echo Running simulation ...
    echo ============================================================
    .\Exe\%EXENAME%.exe
) else (
    echo Exe file not found.
)
echo ============================================================
pause
