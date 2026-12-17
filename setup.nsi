Unicode true
Name "Studentai v3.0"
OutFile "setup.exe"
InstallDir "$PROGRAMFILES64\VU\Ula-Cerniauskaite"
RequestExecutionLevel admin

Page directory
Page instfiles

; Nuorodos (.lnk) faile 0x15 baite ijungiamas bitas 0x20 = "Run as administrator"
!macro NuorodaKaipAdmin LNK
    FileOpen $0 "${LNK}" a
    FileSeek $0 0x15 SET
    FileReadByte $0 $1
    IntOp $1 $1 | 0x20
    FileSeek $0 0x15 SET
    FileWriteByte $0 $1
    FileClose $0
!macroend

Section "Programa"
    SetShellVarContext all
    SetOutPath "$INSTDIR"
    File "build\Dirbu.exe"
    File "sc\kursiokai.txt"

    CreateDirectory "$SMPROGRAMS\VU\Ula-Cerniauskaite"
    CreateShortcut "$SMPROGRAMS\VU\Ula-Cerniauskaite\Ula-Cerniauskaite.lnk" "$INSTDIR\Dirbu.exe"
    CreateShortcut "$DESKTOP\Ula-Cerniauskaite.lnk" "$INSTDIR\Dirbu.exe"

    !insertmacro NuorodaKaipAdmin "$SMPROGRAMS\VU\Ula-Cerniauskaite\Ula-Cerniauskaite.lnk"
    !insertmacro NuorodaKaipAdmin "$DESKTOP\Ula-Cerniauskaite.lnk"

    WriteUninstaller "$INSTDIR\Uninstall.exe"
    CreateShortcut "$SMPROGRAMS\VU\Ula-Cerniauskaite\Pasalinti.lnk" "$INSTDIR\Uninstall.exe"

    SetRegView 64
    WriteRegStr HKLM "Software\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Layers" "$INSTDIR\Dirbu.exe" "~ RUNASADMIN"
SectionEnd

Section "Uninstall"
    SetShellVarContext all
    SetRegView 64
    DeleteRegValue HKLM "Software\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Layers" "$INSTDIR\Dirbu.exe"
    Delete "$DESKTOP\Ula-Cerniauskaite.lnk"
    RMDir /r "$SMPROGRAMS\VU\Ula-Cerniauskaite"
    RMDir "$SMPROGRAMS\VU"
    RMDir /r "$INSTDIR"
    RMDir "$PROGRAMFILES64\VU"
SectionEnd
