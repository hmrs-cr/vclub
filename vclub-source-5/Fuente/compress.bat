@echo off
rem $Id: compress.bat,v 1.1 2005/08/11 19:47:50 ranametal Exp $

if "x%1%x" == "x/fix" goto fi

StripReloc ..\Vclub2.exe
upx --best --compress-icons=0 ..\Vclub2.exe
goto end

:fi
StripReloc ..\..\Vclub2.exe
upx --best --compress-icons=0 ..\..\Vclub2.exe

:end