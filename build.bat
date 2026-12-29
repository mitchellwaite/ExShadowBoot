@echo off
rem Builds build\ExShadowBoot.xex with the Xbox 360 SDK's command line tools.
rem Uses the same settings as the Visual Studio 2010 Release configuration.
setlocal

if not defined XEDK (
	echo build: XEDK isn't set, install the Xbox 360 SDK 1>&2
	exit /b 1
)

set "PATH=%XEDK%\bin\win32;%SystemRoot%\system32"
set "INCLUDE=%XEDK%\include\xbox;%XEDK%\include\xbox\sys"
set "LIB=%XEDK%\lib\xbox"
cd /d "%~dp0"
if not exist build mkdir build

rem Compile
cl /nologo /c /Zi /W3 /Ox /Os /GF /Gy /GS- /GR- /fp:fast /MT /D NDEBUG /D _XBOX /Fobuild\ /Fdbuild\vc100.pdb ^
	ExShadowBoot\ExShadowBoot.cpp ExShadowBoot\Freeboot.cpp || exit /b 1

rem Link to a PE file
link /nologo /INCREMENTAL:NO /DEBUG /RELEASE /OPT:REF /OPT:ICF /STACK:262144,262144 /XEX:NO ^
	/PDB:build\ExShadowBoot.pdb /OUT:build\ExShadowBoot.exe build\ExShadowBoot.obj build\Freeboot.obj ^
	xapilib.lib xboxkrnl.lib || exit /b 1

rem Convert the PE file to a XEX
imagexex /nologo /IN:build\ExShadowBoot.exe /OUT:build\ExShadowBoot.xex || exit /b 1

echo build: build\ExShadowBoot.xex
