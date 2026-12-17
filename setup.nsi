Unicode true
Name "Studentai v3.0"
OutFile "setup.exe"
InstallDir "$PROGRAMFILES64\VU\Ula-Cerniauskaite"
RequestExecutionLevel admin

Page directory
Page instfiles

Section "Programa"
    SetShellVarContext all
    SetOutPath "$INSTDIR"
    File "build\Dirbu.exe"
    File "sc\kursiokai.txt"

    CreateDirectory "$SMPROGRAMS\VU\Ula-Cerniauskaite"
    CreateShortcut "$SMPROGRAMS\VU\Ula-Cerniauskaite\Studentai v3.0.lnk" "$INSTDIR\Dirbu.exe"
    CreateShortcut "$DESKTOP\Studentai v3.0.lnk" "$INSTDIR\Dirbu.exe"

    WriteUninstaller "$INSTDIR\Uninstall.exe"
    CreateShortcut "$SMPROGRAMS\VU\Ula-Cerniauskaite\Pasalinti.lnk" "$INSTDIR\Uninstall.exe"
SectionEnd

Section "Uninstall"
    SetShellVarContext all
    Delete "$DESKTOP\Studentai v3.0.lnk"
    RMDir /r "$SMPROGRAMS\VU\Ula-Cerniauskaite"
    RMDir "$SMPROGRAMS\VU"
    RMDir /r "$INSTDIR"
    RMDir "$PROGRAMFILES64\VU"
SectionEnd
