@echo off
setlocal enabledelayedexpansion

REM Input and output folder
set "inputFolder=FOTO_DENGAN_NIS_89"
set "outputFolder=foto_siswa"

for /r "%inputFolder%" %%f in (*.*) do (
    REM Get relative path from input folder
    set "relPath=%%~dpF"
    set "relPath=!relPath:%inputFolder%=!"
    REM Remove leading backslash if present
    if "!relPath:~0,1!"=="\" set "relPath=!relPath:~1!"

    REM Create subfolder in output folder if needed
    if not exist "%outputFolder%\!relPath!" (
        mkdir "%outputFolder%\!relPath!"
    )

    echo Processing: %%~nxf
    magick "%%f" -resize 300 -quality 50 "%outputFolder%\!relPath!\%%~nxf"
)

echo Finished processing all images.
pause
