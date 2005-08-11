@echo off
rem $Id: COMPRESS.BAT,v 1.2.2.2 2005/05/09 21:38:21 hm Exp $

if "x%1%x" == "x/fix" goto fi

StripReloc ..\Vclub2.exe
upx --best --compress-icons=0 ..\Vclub2.exe
goto end

:fi
StripReloc ..\..\Vclub2.exe
upx --best --compress-icons=0 ..\..\Vclub2.exe

:end