@echo off
echo HDR Image Extract: extract_gainmap_dragndrop.bat
echo.
echo Author: William Surya Permana
echo GitHub: https://www.github.com/williamsp/HDR-Image-Extract
echo ----------------------------------------------------------
echo.

exiftool.exe -MPImage2 -b -w _gainmap.jpg "%~1"
pause