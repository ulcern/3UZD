Unicode true
Name "Studentai v3.0"
OutFile "setup.exe"
InstallDir "$PROGRAMFILES64\VU\Ula-Cerniauskaite"
RequestExecutionLevel admin

Page directory
Page instfiles

Section "Programa"
    SetOutPath "$INSTDIR"
    File "build\Dirbu.exe"
    File "sc\kursiokai.txt"
SectionEnd
